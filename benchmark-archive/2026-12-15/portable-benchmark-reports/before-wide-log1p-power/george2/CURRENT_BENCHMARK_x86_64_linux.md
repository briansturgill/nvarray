# nvarray full benchmark (x86_64, linux)

**2026-12-15 12:20 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1904/1997**
Median nvarray vs NumPy: **2.48× faster** · Average nvarray vs NumPy: **4.41× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 765.3 | 2,874.9 | 3.76× slower |
| rint **NumPy wins** | 1,024 elements | 649.3 | 1,960.4 | 3.02× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 758.8 | 2,242.6 | 2.96× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 765.1 | 2,225.4 | 2.91× slower |
| floor **NumPy wins** | 1,024 elements | 603.9 | 1,662.9 | 2.75× slower |
| ceil **NumPy wins** | 1,024 elements | 601.9 | 1,645.5 | 2.73× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 766.3 | 2,040.6 | 2.66× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,370.2 | 3,306.4 | 2.41× slower |
| right shift **NumPy wins** | 1,024 elements | 731.4 | 1,724.2 | 2.36× slower |
| trunc **NumPy wins** | 1,024 elements | 657.0 | 1,442.0 | 2.19× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 839.1 | 1,714.5 | 2.04× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,224.3 | 12,429.2 | 2.00× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,863.4 | 12,623.5 | 1.61× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,841.6 | 5,955.6 | 1.55× slower |
| true divide **NumPy wins** | 1,024 elements | 937.6 | 1,442.7 | 1.54× slower |
| round **NumPy wins** | 1,024 elements | 1,231.9 | 1,885.1 | 1.53× slower |
| divide **NumPy wins** | 1,024 elements | 952.7 | 1,443.8 | 1.52× slower |
| around **NumPy wins** | 1,024 elements | 1,382.7 | 1,952.9 | 1.41× slower |
| count nonzero **NumPy wins** | 1,024 elements | 788.0 | 1,103.5 | 1.40× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 836.2 | 1,170.1 | 1.40× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 831.7 | 1,153.1 | 1.39× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,225.3 | 12,420.8 | 1.35× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,071.5 | 2,763.5 | 1.33× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,215.7 | 8,088.8 | 1.30× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,613.1 | 4,657.2 | 1.29× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,605.7 | 4,631.5 | 1.28× slower |
| arctan **NumPy wins** | 1,024 elements | 6,254.1 | 7,835.9 | 1.25× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,762.0 | 2,195.0 | 1.25× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,133.9 | 14,917.6 | 1.23× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,132.5 | 7,481.0 | 1.22× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,164.0 | 7,519.0 | 1.22× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,934.0 | 10,725.7 | 1.20× slower |
| left shift **NumPy wins** | 1,024 elements | 666.5 | 799.7 | 1.20× slower |
| isfinite **NumPy wins** | 1,024 elements | 601.7 | 720.5 | 1.20× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,497.5 | 1,786.8 | 1.19× slower |
| vecdot **NumPy wins** | 1,024 elements | 809.5 | 956.7 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,413.5 | 21,689.0 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,433.0 | 21,701.5 | 1.18× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,022.0 | 2,379.2 | 1.18× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,689.5 | 19,513.5 | 1.17× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,658.7 | 15,964.9 | 1.17× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 823.4 | 958.5 | 1.16× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 834.0 | 962.8 | 1.15× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,403.4 | 1,610.8 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,011.5 | 19,523.0 | 1.15× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,860.5 | 20,432.0 | 1.14× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,671.5 | 25,845.5 | 1.14× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,854.2 | 71,027.2 | 1.13× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,912.0 | 18,965.0 | 1.12× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,178.5 | 20,383.0 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,947.5 | 18,992.5 | 1.12× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 842.9 | 935.3 | 1.11× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,996.0 | 21,021.0 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,697.5 | 19,560.5 | 1.11× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 672.9 | 740.5 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,634.0 | 21,577.5 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,824.0 | 19,540.5 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,672.5 | 21,519.5 | 1.09× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 610.8 | 664.1 | 1.09× slower |
| unique **NumPy wins** | 1,024 elements | 10,372.4 | 11,260.7 | 1.09× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,363.5 | 21,002.0 | 1.08× slower |
| Array method: tolist.rows.int **NumPy wins** | 3 × 3 int64 | 139.0 | 150.1 | 1.08× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 26,624.3 | 28,741.8 | 1.08× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 741.3 | 790.5 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.0 | 88.3 | 1.06× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,626.0 | 68,667.1 | 1.06× slower |
| logical not **NumPy wins** | 1,024 elements | 1,065.5 | 1,131.1 | 1.06× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 944.5 | 1,001.5 | 1.06× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 926.0 | 980.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 82.9 | 87.6 | 1.06× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,509.5 | 19,516.0 | 1.05× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,563.8 | 10,075.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 83.1 | 87.3 | 1.05× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 597.6 | 627.5 | 1.05× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 598.3 | 627.3 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,831.7 | 15,543.1 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.8 | 87.7 | 1.05× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,440.8 | 2,553.9 | 1.05× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,741.5 | 19,577.5 | 1.04× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 644.4 | 672.6 | 1.04× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,226.0 | 19,020.5 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,259.5 | 19,049.5 | 1.04× slower |
| 2D all reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,681.5 | 2,790.0 | 1.04× slower |
| mod **NumPy wins** | 1,024 elements | 8,044.6 | 8,347.9 | 1.04× slower |
| pow **NumPy wins** | 1,024 elements | 16,915.9 | 17,523.2 | 1.04× slower |
| power **NumPy wins** | 1,024 elements | 16,926.7 | 17,531.3 | 1.04× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 649.3 | 665.3 | 1.02× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 653.0 | 665.0 | 1.02× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 656.4 | 666.7 | 1.02× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 651.0 | 660.5 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 656.4 | 664.6 | 1.01× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,374.5 | 68,809.0 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 47.0 | 47.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 47.3 | 47.2 | 1.00× faster |
| remainder | 1,024 elements | 8,387.5 | 8,356.6 | 1.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 68,833.7 | 68,442.9 | 1.01× faster |
| integer operator.not equal | 1,024 elements, int64 | 666.8 | 658.8 | 1.01× faster |
| integer operator.less | 1,024 elements, int64 | 677.7 | 659.1 | 1.03× faster |
| integer operator.greater | 1,024 elements, int64 | 678.7 | 658.2 | 1.03× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,537.0 | 1,489.1 | 1.03× faster |
| integer operator.absolute | 1,024 elements, int64 | 642.9 | 621.2 | 1.03× faster |
| log | 1,024 elements | 6,098.9 | 5,874.2 | 1.04× faster |
| integer operator.greater equal | 1,024 elements, int64 | 683.8 | 658.3 | 1.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,971.0 | 4,784.0 | 1.04× faster |
| integer operator.less equal | 1,024 elements, int64 | 686.0 | 659.7 | 1.04× faster |
| Output reuse: log | 512 × 3, float64 | 8,840.5 | 8,487.1 | 1.04× faster |
| Output reuse: signbit | 512 × 3, float64 | 622.8 | 597.5 | 1.04× faster |
| floor divide | 1,024 elements | 8,955.8 | 8,569.6 | 1.05× faster |
| Output reuse: isnan | 512 × 3, float64 | 637.7 | 608.2 | 1.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,998.0 | 4,745.0 | 1.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,680.0 | 3,477.0 | 1.06× faster |
| isinf | 1,024 elements | 585.1 | 552.4 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,808.2 | 59,255.9 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,408.9 | 66,359.0 | 1.06× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,242.7 | 2,106.4 | 1.06× faster |
| power | 3 elements | 410.1 | 383.7 | 1.07× faster |
| Output reuse: greater equal | 512 × 3, float64 | 824.7 | 770.1 | 1.07× faster |
| pow | 3 elements | 410.7 | 382.4 | 1.07× faster |
| Output reuse: square | 512 × 3, float64 | 754.7 | 700.4 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,911.5 | 12,892.3 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,696.6 | 2,485.2 | 1.09× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,535.0 | 3,251.5 | 1.09× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 886.5 | 815.0 | 1.09× faster |
| integer remainder | 1,024 elements, int64 | 8,349.8 | 7,637.2 | 1.09× faster |
| in-place mod | 1,024 elements | 9,067.0 | 8,289.0 | 1.09× faster |
| Array method: tolist | 3 elements | 125.1 | 114.2 | 1.10× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,294.4 | 2,088.0 | 1.10× faster |
| Array method: transpose | 1,024 elements | 232.7 | 211.7 | 1.10× faster |
| Output reuse: arctan | 8 × 3, float64 | 522.9 | 474.9 | 1.10× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,396.3 | 7,625.2 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 286.9 | 259.9 | 1.10× faster |
| integer mod | 1,024 elements, int64 | 8,463.0 | 7,637.6 | 1.11× faster |
| Array method: transpose | 3 elements | 233.0 | 209.9 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 877.5 | 784.5 | 1.12× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,540.5 | 16,552.2 | 1.12× faster |
| Output reuse: log | 8 × 3, float64 | 502.3 | 448.3 | 1.12× faster |
| normalize | 1,024 elements | 2,720.6 | 2,422.7 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 135.7 | 120.5 | 1.13× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.5 | 977.0 | 1.13× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 945.5 | 839.0 | 1.13× faster |
| bincount | 1,024 elements | 1,280.7 | 1,136.0 | 1.13× faster |
| Output reuse: arcsin | 8 × 3, float64 | 530.7 | 468.6 | 1.13× faster |
| Array method: tobytes | 1,024 elements | 214.6 | 189.2 | 1.13× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,623.0 | 3,190.0 | 1.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,753.5 | 1,543.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 139.4 | 122.2 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.4 | 119.4 | 1.14× faster |
| logical and | 1,024 elements | 1,595.1 | 1,388.8 | 1.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,167.5 | 7,110.0 | 1.15× faster |
| arctan2 | 1,024 elements | 16,611.9 | 14,452.7 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 139.5 | 121.2 | 1.15× faster |
| log1p | 1,024 elements | 8,373.7 | 7,272.9 | 1.15× faster |
| remainder | 3 elements | 389.1 | 337.8 | 1.15× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,143.0 | 2,724.5 | 1.15× faster |
| mod | 3 elements | 389.1 | 336.6 | 1.16× faster |
| linalg.norm | 1,024 elements | 1,229.8 | 1,062.8 | 1.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,750.5 | 3,241.0 | 1.16× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,118.1 | 17,265.6 | 1.17× faster |
| signbit | 1,024 elements | 532.9 | 457.3 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,589.0 | 3,066.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.9 | 150.0 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,583.3 | 1,347.6 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,656.0 | 3,104.0 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,367.2 | 1,159.6 | 1.18× faster |
| divmod | 1,024 elements | 10,165.9 | 8,588.5 | 1.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,670.5 | 4,784.5 | 1.19× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,006.5 | 848.5 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,168.0 | 6,868.5 | 1.19× faster |
| Output reuse: trunc | 8 × 3, float64 | 388.6 | 326.6 | 1.19× faster |
| trunc | 3 elements | 372.8 | 312.8 | 1.19× faster |
| interp | 1,024 elements | 7,286.0 | 6,096.3 | 1.20× faster |
| Output reuse: log1p | 8 × 3, float64 | 571.0 | 476.6 | 1.20× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,881.5 | 14,090.0 | 1.20× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,359.5 | 3,638.5 | 1.20× faster |
| operator.divmod | 1,024 elements | 10,075.8 | 8,404.4 | 1.20× faster |
| less equal | 1,024 elements | 541.1 | 451.1 | 1.20× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,147.4 | 1,788.3 | 1.20× faster |
| square | 1,024 elements | 667.6 | 554.5 | 1.20× faster |
| Output reuse: exp | 8 × 3, float64 | 498.5 | 412.9 | 1.21× faster |
| exp | 1,024 elements | 5,993.0 | 4,962.1 | 1.21× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 492.2 | 407.1 | 1.21× faster |
| fmax | 1,024 elements | 784.5 | 648.6 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,134.4 | 8,375.6 | 1.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,723.0 | 4,716.5 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.0 | 88.0 | 1.22× faster |
| less | 1,024 elements | 547.4 | 449.6 | 1.22× faster |
| logical xor | 1,024 elements | 1,591.7 | 1,305.7 | 1.22× faster |
| isnan | 1,024 elements | 562.0 | 460.1 | 1.22× faster |
| square | 3 elements | 372.1 | 303.9 | 1.22× faster |
| arccos | 1,024 elements | 6,345.9 | 5,166.3 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,662.0 | 2,979.5 | 1.23× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,842.6 | 10,445.0 | 1.23× faster |
| log2 | 1,024 elements | 7,430.9 | 6,042.3 | 1.23× faster |
| not equal | 1,024 elements | 557.0 | 452.3 | 1.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,580.5 | 2,905.0 | 1.23× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 660.2 | 535.6 | 1.23× faster |
| floor divide | 3 elements | 391.4 | 317.1 | 1.23× faster |
| greater | 1,024 elements | 560.9 | 454.1 | 1.24× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,363.0 | 14,056.0 | 1.24× faster |
| Output reuse: log2 | 8 × 3, float64 | 541.2 | 437.0 | 1.24× faster |
| Output reuse: degrees | 8 × 3, float64 | 424.7 | 341.8 | 1.24× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 975.0 | 782.0 | 1.25× faster |
| Arguments: bincount weights | 512 elements | 1,009.1 | 809.3 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,629.0 | 2,899.0 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,117.1 | 2,489.8 | 1.25× faster |
| Output reuse: sign | 512 × 3, float64 | 1,626.0 | 1,296.3 | 1.25× faster |
| maximum | 1,024 elements | 729.1 | 581.0 | 1.25× faster |
| Array method: astype | 1,024 elements | 813.5 | 646.9 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,165.0 | 3,292.0 | 1.27× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,060.8 | 835.9 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,507.0 | 9,845.2 | 1.27× faster |
| equal | 1,024 elements | 570.6 | 448.9 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,566.7 | 9,865.8 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,216.6 | 45,657.5 | 1.28× faster |
| Arguments: astype dtype | 8 × 3, float64 | 348.0 | 272.8 | 1.28× faster |
| take | 1,024 elements | 2,323.3 | 1,816.6 | 1.28× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,784.3 | 8,423.0 | 1.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,484.5 | 3,493.0 | 1.28× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,296.0 | 1,007.5 | 1.29× faster |
| multiply | 1,024 elements | 726.8 | 564.6 | 1.29× faster |
| minimum | 1,024 elements | 739.3 | 573.6 | 1.29× faster |
| greater equal | 1,024 elements | 591.7 | 458.3 | 1.29× faster |
| Output reuse: exp | 512 × 3, float64 | 8,663.9 | 6,710.6 | 1.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,359.5 | 2,601.0 | 1.29× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,215.1 | 938.0 | 1.30× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 66,056.1 | 50,942.3 | 1.30× faster |
| fmin.different | 1,024 elements | 746.0 | 575.0 | 1.30× faster |
| fmin | 1,024 elements | 803.5 | 618.6 | 1.30× faster |
| bitwise and | 1,024 elements | 702.9 | 540.9 | 1.30× faster |
| Array method: reshape | 1,024 elements | 206.4 | 157.8 | 1.31× faster |
| Output reuse: log10 | 8 × 3, float64 | 612.4 | 468.1 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,608.3 | 9,589.0 | 1.31× faster |
| Output reuse: expm1 | 8 × 3, float64 | 546.4 | 415.4 | 1.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,753.5 | 2,846.0 | 1.32× faster |
| integer true divide | 1,024 elements, int64 | 2,368.5 | 1,795.1 | 1.32× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,424.0 | 2,593.0 | 1.32× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,326.9 | 1,004.4 | 1.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,520.5 | 2,657.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,208.5 | 6,193.0 | 1.33× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,618.0 | 13,269.7 | 1.33× faster |
| Output reuse: power | 8 × 3, float64 | 1,030.2 | 774.0 | 1.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,904.5 | 2,926.5 | 1.33× faster |
| integer divide | 1,024 elements, int64 | 2,397.2 | 1,794.0 | 1.34× faster |
| Output reuse: square | 8 × 3, float64 | 421.8 | 314.8 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.5 | 117.4 | 1.34× faster |
| sqrt | 1,024 elements | 1,150.1 | 857.1 | 1.34× faster |
| Output reuse: isfinite | 512 × 3, float64 | 689.7 | 513.6 | 1.34× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,259.0 | 933.5 | 1.35× faster |
| random.randint | 1,024 elements | 11,704.0 | 8,669.1 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.8 | 115.9 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,114.0 | 5,993.5 | 1.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,464.5 | 15,098.5 | 1.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,911.0 | 2,882.5 | 1.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,166.0 | 15,599.0 | 1.36× faster |
| Output reuse: divide | 512 × 3, float64 | 1,471.0 | 1,080.3 | 1.36× faster |
| integer maximum | 1,024 elements, int64 | 723.2 | 530.2 | 1.36× faster |
| add | 1,024 elements | 778.5 | 570.3 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,433.5 | 15,648.5 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,538.5 | 15,724.0 | 1.37× faster |
| squeeze | 1 × 3 | 278.4 | 203.0 | 1.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,443.0 | 1,781.1 | 1.37× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,349.0 | 983.0 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,757.0 | 2,723.5 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,416.5 | 3,199.0 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,170.5 | 15,332.0 | 1.38× faster |
| Arguments: take clip | 8 × 3, float64 | 965.5 | 697.7 | 1.38× faster |
| integer minimum | 1,024 elements, int64 | 742.8 | 533.3 | 1.39× faster |
| hypot | 1,024 elements | 9,157.7 | 6,571.8 | 1.39× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 19,692.0 | 14,127.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,536.0 | 6,123.0 | 1.39× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,885.6 | 1,351.5 | 1.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,747.5 | 6,267.0 | 1.40× faster |
| sign | 1,024 elements | 1,188.5 | 851.3 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,993.5 | 14,998.5 | 1.40× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,190.5 | 849.1 | 1.40× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,553.5 | 2,520.0 | 1.41× faster |
| Array method: prod | 1,024 elements | 1,704.4 | 1,205.3 | 1.41× faster |
| Array method: ravel | 3 elements | 138.3 | 97.8 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,902.5 | 14,775.0 | 1.41× faster |
| Output reuse: floor divide | 8 × 3, float64 | 839.2 | 590.7 | 1.42× faster |
| Array method: ravel | 1,024 elements | 138.5 | 97.3 | 1.42× faster |
| operator.floordiv | 1,024 elements | 8,272.6 | 5,806.5 | 1.42× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,219.1 | 855.6 | 1.42× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,401.5 | 983.5 | 1.43× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 524.2 | 367.6 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,529.5 | 2,475.0 | 1.43× faster |
| random.seed | seed value | 1,389.9 | 973.7 | 1.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,855.5 | 4,798.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,870.0 | 4,794.5 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,556.0 | 3,178.5 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,348.0 | 940.0 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 8,353.0 | 5,817.5 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,046.0 | 2,121.0 | 1.44× faster |
| float64 | scalar 1,024 | 131.7 | 91.2 | 1.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,774.2 | 3,305.3 | 1.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,605.0 | 2,494.5 | 1.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,899.0 | 11,663.5 | 1.45× faster |
| nonzero | 1,024 elements | 2,928.0 | 2,019.7 | 1.45× faster |
| repeat | 1,024 elements | 2,910.0 | 2,006.4 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,546.0 | 14,165.0 | 1.45× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,150.8 | 3,546.2 | 1.45× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,221.9 | 840.5 | 1.45× faster |
| expm1 | 1,024 elements | 7,477.3 | 5,139.8 | 1.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,748.0 | 12,197.5 | 1.46× faster |
| frombuffer.writable | 3 elements | 242.2 | 166.3 | 1.46× faster |
| subtract | 1,024 elements | 740.0 | 508.1 | 1.46× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,368.0 | 939.0 | 1.46× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,507.0 | 3,085.5 | 1.46× faster |
| float64 | scalar 3 | 132.4 | 90.6 | 1.46× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,020.8 | 698.0 | 1.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,371.0 | 11,859.5 | 1.46× faster |
| frombuffer.writable | 1,024 elements | 243.9 | 166.4 | 1.47× faster |
| fromiter | 1,024 elements | 19,978.7 | 13,627.4 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,584.0 | 3,126.5 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,480.3 | 1,007.9 | 1.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,797.0 | 12,759.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,773.0 | 2,559.0 | 1.47× faster |
| log10 | 1,024 elements | 9,389.7 | 6,366.6 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,746.5 | 3,216.5 | 1.48× faster |
| Array method: reshape | 3 elements | 206.8 | 140.1 | 1.48× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,452.0 | 983.5 | 1.48× faster |
| iterable | 3 elements | 124.5 | 84.2 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,037.5 | 2,054.0 | 1.48× faster |
| Arguments: fromiter count | 512 Python integers | 10,280.5 | 6,929.4 | 1.48× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,426.5 | 961.5 | 1.48× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,403.0 | 945.5 | 1.48× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,237.0 | 832.0 | 1.49× faster |
| iterable | 1,024 elements | 124.8 | 83.8 | 1.49× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,459.5 | 980.0 | 1.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,562.5 | 14,471.0 | 1.49× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,302.0 | 2,214.0 | 1.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,045.5 | 12,087.5 | 1.49× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,080.0 | 5,412.0 | 1.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,083.0 | 11,440.0 | 1.49× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,684.5 | 2,466.4 | 1.49× faster |
| integer multiply | 1,024 elements, int64 | 796.7 | 531.9 | 1.50× faster |
| Output reuse: remainder | 8 × 3, float64 | 817.3 | 545.4 | 1.50× faster |
| interp.periodic | 1,024 elements | 38,374.3 | 25,590.9 | 1.50× faster |
| atleast 1d | 1,024 elements | 243.7 | 162.5 | 1.50× faster |
| atleast 1d | 3 elements | 244.0 | 162.5 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,147.5 | 764.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,746.0 | 2,492.5 | 1.50× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,570.6 | 7,676.6 | 1.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,564.0 | 12,292.0 | 1.51× faster |
| Arguments: take wrap | 8 × 3, float64 | 988.1 | 654.0 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,747.5 | 3,140.5 | 1.51× faster |
| Output reuse: sinh | 8 × 3, float64 | 703.6 | 465.4 | 1.51× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,462.0 | 966.5 | 1.51× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,593.0 | 16,891.5 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,543.1 | 2,331.6 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,850.5 | 2,532.5 | 1.52× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,168.0 | 765.5 | 1.53× faster |
| frombuffer | 1,024 elements | 251.5 | 164.0 | 1.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.5 | 929.5 | 1.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,497.5 | 975.5 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,892.0 | 2,533.0 | 1.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,850.9 | 16,812.0 | 1.54× faster |
| sqrt out | 512 elements | 815.7 | 530.3 | 1.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,149.9 | 747.3 | 1.54× faster |
| concatenate | 1,024 elements | 1,080.7 | 702.2 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,472.0 | 2,903.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,392.0 | 5,440.0 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,397.5 | 11,886.5 | 1.55× faster |
| frombuffer | 3 elements | 253.8 | 163.7 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 465.7 | 300.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,437.0 | 922.0 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 463.6 | 297.4 | 1.56× faster |
| zeros | 1,024 elements | 286.3 | 183.6 | 1.56× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,003.6 | 643.5 | 1.56× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 826.6 | 529.9 | 1.56× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,665.1 | 8,752.4 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,440.5 | 2,840.5 | 1.56× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,670.8 | 17,033.6 | 1.57× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,140.2 | 1,997.5 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,484.0 | 943.5 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,167.5 | 742.0 | 1.57× faster |
| Output reuse: negative | 512 × 3, float64 | 702.9 | 446.7 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,338.5 | 849.5 | 1.58× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,249.6 | 3,330.8 | 1.58× faster |
| flip | 3 elements | 411.6 | 259.4 | 1.59× faster |
| flip | 1,024 elements | 412.6 | 259.7 | 1.59× faster |
| Output reuse: logical not | 8 × 3, float64 | 403.7 | 253.9 | 1.59× faster |
| arange | 1,024 elements | 659.9 | 414.8 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 786.3 | 493.3 | 1.59× faster |
| integer operator.multiply | 1,024 elements, int64 | 836.2 | 523.6 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,195.0 | 745.0 | 1.60× faster |
| Arguments: fromiter count | 8 Python integers | 691.1 | 430.0 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 388.8 | 241.2 | 1.61× faster |
| zeros | 3 elements | 169.6 | 105.1 | 1.61× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,347.5 | 833.5 | 1.62× faster |
| Output reuse: invert | 512 × 3, int64 | 720.7 | 444.6 | 1.62× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,596.0 | 982.0 | 1.63× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,467.0 | 902.0 | 1.63× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,615.5 | 992.5 | 1.63× faster |
| Arguments: take clip | 512 × 3, float64 | 2,393.0 | 1,469.7 | 1.63× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,274.0 | 781.5 | 1.63× faster |
| nvarray | 3 elements | 169.6 | 104.0 | 1.63× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,841.0 | 15,827.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,924.5 | 4,832.5 | 1.64× faster |
| empty | 3 elements | 167.6 | 102.1 | 1.64× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,178.5 | 717.5 | 1.64× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,192.5 | 725.5 | 1.64× faster |
| integer subtract | 1,024 elements, int64 | 710.3 | 432.0 | 1.64× faster |
| flatnonzero | 1,024 elements | 3,487.4 | 2,120.3 | 1.64× faster |
| concatenate | 3 elements | 646.9 | 393.2 | 1.65× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,225.0 | 741.0 | 1.65× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,764.0 | 2,275.5 | 1.65× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,070.0 | 646.5 | 1.66× faster |
| integer add | 1,024 elements, int64 | 715.5 | 432.0 | 1.66× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,111.3 | 668.2 | 1.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,788.5 | 4,683.0 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,271.0 | 764.0 | 1.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,129.0 | 16,290.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,216.0 | 730.0 | 1.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,611.5 | 14,758.5 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 2,709.3 | 1,624.2 | 1.67× faster |
| copysign | 3 elements | 394.7 | 236.3 | 1.67× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 781.3 | 466.9 | 1.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 23,739.0 | 14,181.5 | 1.67× faster |
| logical or | 1,024 elements | 1,593.4 | 951.7 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,233.5 | 736.5 | 1.67× faster |
| integer negative | 1,024 elements, int64 | 542.8 | 323.7 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 23,671.5 | 14,110.5 | 1.68× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,173.8 | 1,295.7 | 1.68× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,273.5 | 758.5 | 1.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,417.5 | 14,509.5 | 1.68× faster |
| ndim | 3 elements | 180.0 | 106.6 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,007.0 | 3,554.0 | 1.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,540.5 | 13,331.0 | 1.69× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,204.5 | 712.0 | 1.69× faster |
| ndim | 1,024 elements | 180.4 | 106.6 | 1.69× faster |
| diagonal | 32 × 32 | 621.4 | 367.1 | 1.69× faster |
| Output reuse: add | 512 × 3, float64 | 1,012.8 | 597.4 | 1.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 21,711.0 | 12,805.5 | 1.70× faster |
| diagonal | 1 × 3 | 627.7 | 369.9 | 1.70× faster |
| Arguments: tobytes order | 512 × 3, float64 | 913.3 | 537.9 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,260.5 | 3,685.0 | 1.70× faster |
| fromiter | 3 elements | 533.8 | 313.2 | 1.70× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,011.0 | 15,254.0 | 1.71× faster |
| where(condition): 1d | 8 elements | 373.7 | 218.6 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 412.0 | 241.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,789.0 | 2,799.0 | 1.71× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,138.4 | 664.8 | 1.71× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,020.3 | 595.5 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,220.5 | 712.0 | 1.71× faster |
| array | 3 elements | 319.0 | 185.9 | 1.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,204.0 | 701.5 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.0 | 644.0 | 1.72× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,363.5 | 791.5 | 1.72× faster |
| indices | 32 × 32 | 3,252.2 | 1,886.5 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,155.0 | 1,826.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,772.0 | 2,758.0 | 1.73× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,275.5 | 735.5 | 1.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,804.5 | 2,193.5 | 1.73× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,042.5 | 601.0 | 1.73× faster |
| copysign | 1,024 elements | 1,290.4 | 743.9 | 1.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,432.5 | 15,807.0 | 1.74× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,602.5 | 922.5 | 1.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,073.0 | 2,344.5 | 1.74× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,764.5 | 2,739.5 | 1.74× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,270.5 | 730.5 | 1.74× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,273.5 | 732.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,771.0 | 1,591.0 | 1.74× faster |
| Output reuse: clip | 512 × 3, float64 | 2,508.4 | 1,439.4 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,952.5 | 2,840.5 | 1.74× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,777.5 | 2,166.5 | 1.74× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,273.0 | 730.0 | 1.74× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,007.5 | 2,297.0 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,568.5 | 896.5 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,283.0 | 733.0 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,436.0 | 10,516.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,256.5 | 716.0 | 1.75× faster |
| in-place floor divide | 1,024 elements | 2,024.5 | 1,153.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,459.0 | 2,539.5 | 1.76× faster |
| integer operator.negative | 1,024 elements, int64 | 556.8 | 317.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,459.0 | 2,538.5 | 1.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,141.0 | 13,144.5 | 1.76× faster |
| empty like | 3 elements | 278.7 | 158.3 | 1.76× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,244.0 | 706.0 | 1.76× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,296.5 | 735.5 | 1.76× faster |
| add | 3 elements | 370.1 | 209.7 | 1.76× faster |
| Output reuse: stack | 512 × 3, float64 | 7,001.4 | 3,964.7 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 20,312.0 | 11,489.5 | 1.77× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,261.5 | 713.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,556.5 | 2,576.0 | 1.77× faster |
| Output reuse: take | 8 × 3, float64 | 1,550.2 | 875.9 | 1.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,070.0 | 2,295.0 | 1.77× faster |
| multiply | 3 elements | 368.9 | 207.5 | 1.78× faster |
| size | 1,024 elements | 218.9 | 123.1 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,579.0 | 2,575.0 | 1.78× faster |
| Array method: all | 1,024 elements | 1,218.4 | 685.1 | 1.78× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,073.0 | 2,290.0 | 1.78× faster |
| size | 3 elements | 218.6 | 122.8 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,664.0 | 10,480.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,208.5 | 4,604.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,448.0 | 2,493.5 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,650.5 | 9,892.0 | 1.78× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,060.5 | 593.5 | 1.79× faster |
| fmin | 3 elements | 426.3 | 238.5 | 1.79× faster |
| var | 1,024 elements | 11,106.9 | 6,209.7 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,106.5 | 2,293.0 | 1.79× faster |
| subtract | 3 elements | 369.1 | 205.5 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,127.5 | 3,407.0 | 1.80× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 400.5 | 222.5 | 1.80× faster |
| integer operator.subtract | 1,024 elements, int64 | 764.1 | 424.3 | 1.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,079.0 | 2,265.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,980.5 | 2,209.5 | 1.80× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,954.5 | 2,749.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,063.5 | 589.5 | 1.80× faster |
| integer operator.add | 1,024 elements, int64 | 760.8 | 421.5 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 528.6 | 292.8 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,438.0 | 4,664.0 | 1.81× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 453.2 | 250.5 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 434.0 | 239.8 | 1.81× faster |
| fabs | 3 elements | 358.6 | 197.9 | 1.81× faster |
| Arguments: bincount weights | 8 elements | 500.5 | 276.2 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,583.5 | 872.5 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,599.5 | 881.0 | 1.82× faster |
| Array method: max | 1,024 elements | 739.2 | 407.1 | 1.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,112.0 | 12,727.5 | 1.82× faster |
| negative | 1,024 elements | 539.5 | 296.9 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,752.0 | 2,064.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,975.0 | 2,733.0 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,047.5 | 9,912.5 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,202.5 | 2,306.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,944.5 | 2,713.0 | 1.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,151.2 | 631.6 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,053.5 | 2,223.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,218.0 | 1,764.5 | 1.82× faster |
| in-place power | 1,024 elements | 853.0 | 467.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,831.5 | 11,951.5 | 1.83× faster |
| log10 | 3 elements | 383.5 | 209.9 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,263.0 | 691.0 | 1.83× faster |
| bincount | 3 elements | 354.9 | 194.1 | 1.83× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,162.1 | 1,728.4 | 1.83× faster |
| Array method: min | 1,024 elements | 733.3 | 400.4 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,211.5 | 11,568.5 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 709.0 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,124.0 | 2,247.5 | 1.83× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,894.5 | 2,119.0 | 1.84× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,035.0 | 563.0 | 1.84× faster |
| atleast 2d | 3 elements | 465.3 | 252.8 | 1.84× faster |
| var | 3 elements | 9,153.1 | 4,967.1 | 1.84× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 436.0 | 236.5 | 1.84× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,246.0 | 675.5 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,824.5 | 1,531.0 | 1.84× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,065.5 | 577.5 | 1.85× faster |
| bitwise invert | 1,024 elements | 552.1 | 299.2 | 1.85× faster |
| atleast 2d | 1,024 elements | 465.8 | 252.4 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,185.0 | 2,267.0 | 1.85× faster |
| bitwise not | 1,024 elements | 552.2 | 299.1 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 423.0 | 229.0 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 414.0 | 224.0 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,225.5 | 1,203.0 | 1.85× faster |
| empty | 1,024 elements | 213.7 | 115.4 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,596.0 | 860.5 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,090.0 | 11,910.0 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,423.9 | 767.2 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,707.0 | 2,535.5 | 1.86× faster |
| Output reuse: radians | 8 × 3, float64 | 401.3 | 216.1 | 1.86× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.0 | 204.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,754.0 | 2,020.5 | 1.86× faster |
| invert | 1,024 elements | 554.3 | 298.3 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,264.0 | 680.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 456.3 | 245.1 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,595.5 | 2,461.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,963.5 | 2,122.0 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,413.6 | 756.7 | 1.87× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,075.5 | 11,816.5 | 1.87× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 665.1 | 355.6 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,432.5 | 3,438.5 | 1.87× faster |
| Array method: copy | 3 elements | 241.8 | 129.1 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,839.0 | 2,583.5 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,240.0 | 2,257.5 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,221.5 | 2,778.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,427.0 | 2,353.5 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,800.5 | 4,676.5 | 1.88× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,395.8 | 14,013.8 | 1.88× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,015.0 | 2,659.5 | 1.89× faster |
| log1p | 3 elements | 379.6 | 200.9 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,702.5 | 2,488.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,929.5 | 4,722.5 | 1.89× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,007.3 | 1,061.3 | 1.89× faster |
| bitwise xor | 1,024 elements | 684.0 | 361.2 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,053.0 | 556.0 | 1.89× faster |
| operator.xor | 1,024 elements | 672.0 | 354.6 | 1.90× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,132.6 | 597.0 | 1.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,295.0 | 682.5 | 1.90× faster |
| arcsin | 3 elements | 373.6 | 196.5 | 1.90× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,116.0 | 2,690.5 | 1.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,372.0 | 2,296.5 | 1.90× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,972.0 | 2,611.5 | 1.90× faster |
| sinh | 1,024 elements | 13,920.2 | 7,310.4 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,323.5 | 2,795.0 | 1.90× faster |
| fmax | 3 elements | 452.3 | 237.4 | 1.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,866.0 | 2,553.5 | 1.91× faster |
| bitwise or | 1,024 elements | 691.7 | 362.8 | 1.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,211.0 | 1,683.0 | 1.91× faster |
| squeeze | 1 × 16 × 64 | 283.5 | 148.5 | 1.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,016.0 | 2,622.5 | 1.91× faster |
| Array method: flatten | 3 elements | 247.9 | 129.6 | 1.91× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,833.5 | 957.5 | 1.91× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,031.0 | 538.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,290.0 | 2,237.5 | 1.92× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,607.5 | 2,922.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,393.0 | 2,808.5 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,379.5 | 2,279.5 | 1.92× faster |
| arctan | 3 elements | 375.2 | 195.2 | 1.92× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,571.0 | 11,214.5 | 1.92× faster |
| log | 3 elements | 377.2 | 196.1 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,339.0 | 1,734.5 | 1.93× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,881.5 | 3,054.5 | 1.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,566.5 | 813.5 | 1.93× faster |
| exp | 3 elements | 373.0 | 193.7 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,215.5 | 1,667.5 | 1.93× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,064.5 | 552.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,094.5 | 2,122.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,207.5 | 1,662.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,241.0 | 1,679.0 | 1.93× faster |
| log2 | 3 elements | 375.6 | 194.3 | 1.93× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,262.0 | 652.5 | 1.93× faster |
| column stack | 1,024 elements | 2,778.9 | 1,436.5 | 1.93× faster |
| logical xor | 3 elements | 369.9 | 191.2 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,865.5 | 2,514.0 | 1.94× faster |
| Output reuse: rint | 8 × 3, float64 | 392.2 | 202.6 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,431.5 | 1,772.5 | 1.94× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,892.5 | 3,041.5 | 1.94× faster |
| rint | 3 elements | 358.3 | 184.7 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,049.0 | 3,633.0 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,337.0 | 688.5 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,675.5 | 2,921.5 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,287.0 | 662.0 | 1.94× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,778.0 | 2,455.1 | 1.95× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,193.0 | 613.0 | 1.95× faster |
| expm1 | 3 elements | 399.2 | 204.6 | 1.95× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,071.5 | 549.0 | 1.95× faster |
| fmin.different | 3 elements | 387.7 | 198.6 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,555.5 | 796.0 | 1.95× faster |
| abs | 1,024 elements | 574.0 | 293.7 | 1.95× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,151.0 | 588.5 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,458.5 | 2,278.5 | 1.96× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,069.5 | 546.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,144.5 | 1,604.0 | 1.96× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,318.5 | 671.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,871.5 | 11,126.0 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,459.5 | 2,266.5 | 1.97× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,292.0 | 656.0 | 1.97× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,414.0 | 2,241.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,039.0 | 2,556.5 | 1.97× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,101.0 | 558.5 | 1.97× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.5 | 550.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,862.0 | 11,081.0 | 1.97× faster |
| array split | 1,024 elements | 5,598.3 | 2,836.0 | 1.97× faster |
| nvarray | 1,024 elements | 328.8 | 166.5 | 1.97× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,750.5 | 20,630.5 | 1.98× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,169.0 | 2,110.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,333.0 | 3,710.0 | 1.98× faster |
| 3D vector addition | pre-existing rows | 399.2 | 201.9 | 1.98× faster |
| logical or | 3 elements | 373.8 | 188.8 | 1.98× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 445.5 | 225.0 | 1.98× faster |
| Output reuse: floor | 8 × 3, float64 | 386.5 | 194.9 | 1.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,102.5 | 1,564.0 | 1.98× faster |
| 3D vector subtraction | pre-existing rows | 396.8 | 200.0 | 1.98× faster |
| 2D vector addition | pre-existing rows | 399.2 | 201.2 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.6 | 201.3 | 1.99× faster |
| degrees | 3 elements | 326.7 | 164.4 | 1.99× faster |
| 2D vector subtraction | pre-existing rows | 396.5 | 199.5 | 1.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,544.5 | 2,285.0 | 1.99× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.0 | 538.0 | 1.99× faster |
| Output reuse: divide | 8 × 3, float64 | 654.1 | 328.8 | 1.99× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,066.0 | 2,546.0 | 1.99× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.2 | 200.6 | 1.99× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,366.3 | 2,696.1 | 1.99× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,401.0 | 2,211.0 | 1.99× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,883.5 | 2,452.5 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,925.5 | 966.0 | 1.99× faster |
| divide | 3 elements | 357.2 | 179.2 | 1.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,809.0 | 1,409.0 | 1.99× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,988.0 | 996.5 | 1.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,144.5 | 2,577.5 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,169.0 | 1,585.5 | 2.00× faster |
| true divide | 3 elements | 357.7 | 178.8 | 2.00× faster |
| rad2deg | 3 elements | 328.4 | 164.1 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.0 | 536.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,448.9 | 723.7 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,675.0 | 2,331.0 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,447.0 | 10,658.0 | 2.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,153.5 | 20,432.5 | 2.01× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,399.5 | 2,184.0 | 2.01× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,397.0 | 2,676.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,528.0 | 10,671.0 | 2.02× faster |
| Output reuse: add | 8 × 3, float64 | 647.4 | 320.9 | 2.02× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,237.5 | 1,107.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,835.5 | 1,402.5 | 2.02× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.0 | 551.0 | 2.02× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,628.2 | 5,741.0 | 2.03× faster |
| Output reuse: ceil | 8 × 3, float64 | 393.4 | 194.0 | 2.03× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,057.6 | 521.3 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,536.5 | 2,235.0 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,114.5 | 1,534.0 | 2.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,058.5 | 10,366.7 | 2.03× faster |
| absolute | 1,024 elements | 598.5 | 294.6 | 2.03× faster |
| bitwise and | 3 elements | 367.6 | 180.9 | 2.03× faster |
| cumprod | 1,024 elements | 5,159.4 | 2,534.8 | 2.04× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,188.0 | 1,566.0 | 2.04× faster |
| Output reuse: subtract | 8 × 3, float64 | 648.4 | 318.5 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,428.5 | 1,684.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,688.0 | 829.0 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,904.0 | 935.0 | 2.04× faster |
| prod | 1,024 elements | 2,324.8 | 1,141.5 | 2.04× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,014.2 | 1,969.8 | 2.04× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,075.0 | 527.5 | 2.04× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,186.0 | 1,561.5 | 2.04× faster |
| radians | 3 elements | 328.4 | 160.8 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.5 | 1,518.0 | 2.04× faster |
| deg2rad | 3 elements | 328.7 | 160.6 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,470.5 | 2,180.0 | 2.05× faster |
| Output reuse: multiply | 8 × 3, float64 | 645.4 | 314.5 | 2.05× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 743.5 | 362.2 | 2.05× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 751.8 | 366.0 | 2.05× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,875.5 | 1,397.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,658.5 | 805.0 | 2.06× faster |
| integer operator.invert | 1,024 elements, int64 | 601.2 | 291.7 | 2.06× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,071.0 | 519.5 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,144.0 | 1,524.5 | 2.06× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 752.6 | 364.4 | 2.07× faster |
| arcsinh | 3 elements | 403.0 | 195.1 | 2.07× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,166.0 | 564.0 | 2.07× faster |
| arctan2 | 3 elements | 400.8 | 193.8 | 2.07× faster |
| sinh | 3 elements | 415.5 | 200.8 | 2.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 794.7 | 383.7 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,753.5 | 2,294.0 | 2.07× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,076.0 | 518.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,783.5 | 2,786.5 | 2.08× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,083.0 | 521.5 | 2.08× faster |
| split | 1,024 elements | 6,205.0 | 2,984.2 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,053.5 | 506.0 | 2.08× faster |
| where(condition): 2d | 8 × 2 | 661.6 | 317.7 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,453.7 | 5,978.9 | 2.08× faster |
| signbit | 3 elements | 362.7 | 174.1 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,985.0 | 1,912.5 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,180.5 | 566.5 | 2.08× faster |
| integer divmod | 3 elements, int64 | 929.4 | 445.6 | 2.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,866.5 | 2,810.5 | 2.09× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,059.9 | 1,944.3 | 2.09× faster |
| Arguments: interp period | 512 elements | 16,556.8 | 7,918.7 | 2.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,301.5 | 621.5 | 2.09× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,033.5 | 493.5 | 2.09× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,403.4 | 670.0 | 2.09× faster |
| Array method: copy | 1,024 elements | 395.1 | 188.4 | 2.10× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,078.5 | 514.0 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,328.0 | 632.0 | 2.10× faster |
| arange | 3 elements | 355.4 | 169.1 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,187.0 | 564.5 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,973.5 | 8,506.5 | 2.11× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 950.0 | 449.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,060.0 | 1,445.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,508.0 | 2,126.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,454.0 | 2,099.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,079.0 | 508.0 | 2.12× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,697.6 | 2,678.5 | 2.13× faster |
| Array method: astype | 3 elements | 309.1 | 145.3 | 2.13× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,202.0 | 565.0 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,724.5 | 1,750.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,505.0 | 2,115.5 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,518.0 | 2,120.0 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 385.1 | 180.7 | 2.13× faster |
| operator.divmod | 3 elements | 997.5 | 468.0 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 563.0 | 2.13× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,410.9 | 661.9 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,429.0 | 1,608.5 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,832.0 | 1,327.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,776.5 | 2,233.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,068.0 | 1,434.0 | 2.14× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,104.6 | 1,449.7 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,179.0 | 550.5 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,942.0 | 2,306.5 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,609.5 | 1,683.5 | 2.14× faster |
| Array method: flatten | 1,024 elements | 416.2 | 194.1 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,064.5 | 496.0 | 2.15× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,083.5 | 504.5 | 2.15× faster |
| integer remainder | 3 elements, int64 | 385.1 | 179.3 | 2.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,337.0 | 622.0 | 2.15× faster |
| diff | 1,024 elements | 2,218.3 | 1,031.9 | 2.15× faster |
| empty like | 1,024 elements | 339.6 | 157.9 | 2.15× faster |
| integer mod | 3 elements, int64 | 385.6 | 179.2 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,759.5 | 3,141.0 | 2.15× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,187.0 | 551.5 | 2.15× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,282.5 | 595.5 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,936.5 | 1,362.0 | 2.16× faster |
| copy | 3 elements | 425.1 | 196.9 | 2.16× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,262.5 | 584.0 | 2.16× faster |
| isnan | 3 elements | 377.2 | 174.1 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,208.5 | 557.5 | 2.17× faster |
| argmax | 1,024 elements | 1,137.6 | 524.1 | 2.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,294.5 | 5,662.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,793.0 | 3,128.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,182.5 | 544.5 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,979.5 | 1,367.0 | 2.18× faster |
| isinf | 3 elements | 377.3 | 173.1 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,389.0 | 7,976.5 | 2.18× faster |
| tan | 3 elements | 342.9 | 157.0 | 2.18× faster |
| integer power | 3 elements, int64 | 365.4 | 167.3 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,180.0 | 8,322.5 | 2.18× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,059.5 | 485.0 | 2.18× faster |
| right shift | 3 elements | 363.3 | 166.1 | 2.19× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,192.0 | 544.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,771.0 | 1,720.5 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,193.5 | 544.0 | 2.19× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,070.0 | 943.5 | 2.19× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.0 | 494.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,676.5 | 1,673.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,182.5 | 537.5 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,263.0 | 574.0 | 2.20× faster |
| cos | 3 elements | 342.3 | 155.5 | 2.20× faster |
| bitwise xor | 3 elements | 364.4 | 165.5 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,228.0 | 557.5 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,229.5 | 558.0 | 2.20× faster |
| Output reuse: sqrt | 8 × 3, float64 | 376.3 | 170.7 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 317.5 | 2.20× faster |
| isfinite | 3 elements | 378.9 | 171.8 | 2.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,106.2 | 1,407.0 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 717.5 | 325.0 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 891.0 | 403.5 | 2.21× faster |
| integer less | 3 elements, int64 | 365.9 | 165.3 | 2.21× faster |
| integer pow | 3 elements, int64 | 366.0 | 165.3 | 2.21× faster |
| Output reuse: sign | 8 × 3, float64 | 411.0 | 185.6 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,871.5 | 2,198.5 | 2.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,769.5 | 2,151.0 | 2.22× faster |
| integer not equal | 3 elements, int64 | 367.4 | 165.6 | 2.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 993.5 | 447.5 | 2.22× faster |
| sin out | 8 elements | 428.1 | 192.8 | 2.22× faster |
| unique: return counts | 512 elements | 12,156.1 | 5,473.7 | 2.22× faster |
| Output reuse: isfinite | 8 × 3, float64 | 405.6 | 182.6 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,868.0 | 3,091.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 873.0 | 392.5 | 2.22× faster |
| Output reuse: abs | 8 × 3, float64 | 388.0 | 174.4 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,156.5 | 519.5 | 2.23× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,208.5 | 992.0 | 2.23× faster |
| sin | 3 elements | 341.8 | 153.3 | 2.23× faster |
| integer greater equal | 3 elements, int64 | 367.5 | 164.7 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,680.5 | 753.0 | 2.23× faster |
| integer equal | 3 elements, int64 | 367.0 | 164.4 | 2.23× faster |
| left shift | 3 elements | 368.9 | 165.2 | 2.23× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.5 | 545.5 | 2.23× faster |
| array equal | 1,024 elements | 1,637.1 | 732.8 | 2.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,174.5 | 1,420.5 | 2.23× faster |
| bitwise or | 3 elements | 368.1 | 164.5 | 2.24× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,284.0 | 573.5 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 870.5 | 388.5 | 2.24× faster |
| arcsinh | 1,024 elements | 17,042.8 | 7,604.9 | 2.24× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,253.0 | 559.0 | 2.24× faster |
| hypot | 3 elements | 375.2 | 167.3 | 2.24× faster |
| integer greater | 3 elements, int64 | 368.7 | 164.4 | 2.24× faster |
| array split | 3 elements | 4,966.5 | 2,214.4 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,741.5 | 7,907.5 | 2.24× faster |
| floor | 3 elements | 338.9 | 151.0 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 873.5 | 389.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 884.5 | 393.5 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,746.0 | 2,109.0 | 2.25× faster |
| Output reuse: invert | 8 × 3, int64 | 375.4 | 166.8 | 2.25× faster |
| integer less equal | 3 elements, int64 | 374.3 | 166.1 | 2.25× faster |
| arccos | 3 elements | 336.8 | 149.4 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,922.5 | 2,183.5 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.5 | 537.0 | 2.26× faster |
| Output reuse: tan | 8 × 3, float64 | 548.1 | 242.8 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 884.0 | 391.5 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 877.5 | 388.5 | 2.26× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 826.3 | 365.7 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,351.5 | 598.0 | 2.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,752.0 | 774.5 | 2.26× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,304.5 | 576.5 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 723.0 | 319.5 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,253.0 | 1,437.5 | 2.26× faster |
| Output reuse: isinf | 8 × 3, float64 | 399.1 | 176.3 | 2.26× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,959.5 | 2,190.8 | 2.26× faster |
| ceil | 3 elements | 338.9 | 149.6 | 2.27× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,880.0 | 2,154.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,202.5 | 1,413.5 | 2.27× faster |
| not equal | 3 elements | 376.6 | 166.1 | 2.27× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,320.0 | 582.0 | 2.27× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,080.0 | 476.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,470.0 | 11,225.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,954.0 | 2,183.0 | 2.27× faster |
| Output reuse: isnan | 8 × 3, float64 | 398.5 | 175.6 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 892.0 | 393.0 | 2.27× faster |
| Output reuse: positive | 8 × 3, float64 | 387.9 | 170.9 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 886.5 | 390.0 | 2.27× faster |
| less equal | 3 elements | 377.7 | 166.0 | 2.28× faster |
| sqrt out | 8 elements | 376.2 | 165.3 | 2.28× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,274.5 | 559.5 | 2.28× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,288.5 | 565.0 | 2.28× faster |
| isscalar | 1,024 elements | 671.7 | 294.2 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 898.0 | 393.0 | 2.28× faster |
| less | 3 elements | 379.1 | 165.9 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,734.0 | 1,630.5 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,264.5 | 552.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,283.5 | 10,595.0 | 2.29× faster |
| equal | 3 elements | 378.9 | 165.2 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,272.0 | 552.5 | 2.30× faster |
| greater equal | 3 elements | 379.0 | 164.6 | 2.30× faster |
| greater | 3 elements | 379.3 | 164.6 | 2.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,245.0 | 539.5 | 2.31× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,153.5 | 7,420.5 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,247.0 | 539.0 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,901.5 | 2,118.0 | 2.31× faster |
| array equiv | 1,024 elements | 1,972.5 | 851.6 | 2.32× faster |
| Output reuse: right shift | 8 × 3, int64 | 739.6 | 319.3 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 856.5 | 369.5 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,314.0 | 2,291.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,852.0 | 10,705.5 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 901.0 | 387.5 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,342.0 | 577.0 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 386.2 | 165.8 | 2.33× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,148.2 | 922.0 | 2.33× faster |
| Output reuse: cos | 8 × 3, float64 | 525.3 | 224.8 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,283.0 | 2,259.5 | 2.34× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,286.5 | 550.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,535.5 | 10,915.0 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,271.0 | 2,249.0 | 2.34× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,985.0 | 2,125.0 | 2.35× faster |
| where | 1,024 elements | 1,693.1 | 721.5 | 2.35× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,595.5 | 7,495.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,739.0 | 2,017.0 | 2.35× faster |
| logical and | 3 elements | 373.2 | 158.8 | 2.35× faster |
| isneginf | 1,024 elements | 1,797.4 | 763.8 | 2.35× faster |
| 2D vector component-wise division | pre-existing rows | 386.0 | 163.8 | 2.36× faster |
| integer power | 1,024 elements, int64 | 2,357.1 | 999.8 | 2.36× faster |
| Output reuse: signbit | 8 × 3, float64 | 407.7 | 172.9 | 2.36× faster |
| integer pow | 1,024 elements, int64 | 2,357.2 | 999.6 | 2.36× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,415.0 | 598.5 | 2.36× faster |
| maximum | 3 elements | 380.7 | 160.8 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 733.0 | 309.5 | 2.37× faster |
| Output reuse: left shift | 8 × 3, int64 | 740.7 | 312.2 | 2.37× faster |
| minimum | 3 elements | 380.8 | 160.5 | 2.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,257.5 | 530.0 | 2.37× faster |
| integer operator.remainder | 3 elements, int64 | 407.5 | 171.5 | 2.38× faster |
| integer multiply | 3 elements, int64 | 363.6 | 152.9 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,335.5 | 2,243.5 | 2.38× faster |
| searchsorted | 1,024 elements | 14,600.6 | 6,135.3 | 2.38× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,945.5 | 10,476.5 | 2.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 649.0 | 272.5 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,844.0 | 1,194.0 | 2.38× faster |
| Output reuse: negative | 8 × 3, float64 | 408.8 | 171.6 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,659.5 | 1,116.0 | 2.38× faster |
| Output reuse: tan | 512 × 3, float64 | 11,014.2 | 4,604.7 | 2.39× faster |
| Output reuse: fabs | 8 × 3, float64 | 404.3 | 169.0 | 2.39× faster |
| Output reuse: sin | 8 × 3, float64 | 542.4 | 226.6 | 2.39× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,497.5 | 11,046.4 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,765.0 | 1,152.5 | 2.40× faster |
| integer operator.power | 1,024 elements, int64 | 2,379.0 | 991.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,631.0 | 1,512.5 | 2.40× faster |
| split | 3 elements | 5,618.4 | 2,339.2 | 2.40× faster |
| integer subtract | 3 elements, int64 | 362.6 | 150.9 | 2.40× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,193.5 | 10,478.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,882.0 | 3,277.0 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,184.5 | 491.5 | 2.41× faster |
| nonzero | 3 elements | 504.5 | 209.2 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,277.5 | 529.5 | 2.41× faster |
| integer add | 3 elements, int64 | 367.0 | 152.1 | 2.41× faster |
| result type | 3 elements | 183.4 | 76.0 | 2.41× faster |
| squared distance | 1,024 elements | 1,693.7 | 701.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,731.5 | 9,817.5 | 2.42× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,579.7 | 1,063.3 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,828.0 | 1,164.5 | 2.43× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 554.5 | 228.3 | 2.43× faster |
| integer operator.power | 3 elements, int64 | 386.2 | 158.9 | 2.43× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 705.5 | 289.5 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,865.5 | 1,175.5 | 2.44× faster |
| Output reuse: round | 8 × 3, float64 | 963.5 | 394.8 | 2.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,706.0 | 1,518.5 | 2.44× faster |
| shape | 3 elements | 205.7 | 84.2 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,491.0 | 9,205.5 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,422.5 | 2,219.0 | 2.44× faster |
| linspace: dtype=int64 | 512 samples | 6,813.3 | 2,785.8 | 2.45× faster |
| shape | 1,024 elements | 204.9 | 83.7 | 2.45× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,413.8 | 985.8 | 2.45× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 676.5 | 276.0 | 2.45× faster |
| integer operator.less equal | 3 elements, int64 | 395.0 | 161.1 | 2.45× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,812.2 | 738.7 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,830.0 | 9,700.5 | 2.46× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,838.0 | 1,561.0 | 2.46× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 891.8 | 362.6 | 2.46× faster |
| integer operator.not equal | 3 elements, int64 | 395.5 | 160.7 | 2.46× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,079.4 | 844.9 | 2.46× faster |
| Array protocol: pickle | 3 int64 elements | 4,402.4 | 1,788.5 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,836.0 | 1,152.0 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,280.5 | 519.5 | 2.46× faster |
| integer operator.less | 3 elements, int64 | 395.7 | 160.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,166.5 | 473.0 | 2.47× faster |
| integer operator.equal | 3 elements, int64 | 395.6 | 160.4 | 2.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,686.5 | 1,494.0 | 2.47× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 675.0 | 273.5 | 2.47× faster |
| integer operator.greater | 3 elements, int64 | 395.4 | 160.2 | 2.47× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,251.0 | 11,418.0 | 2.47× faster |
| integer operator.greater equal | 3 elements, int64 | 395.2 | 159.7 | 2.47× faster |
| divmod | 3 elements | 946.1 | 382.3 | 2.47× faster |
| operator.right shift | 3 elements | 392.5 | 158.4 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,959.5 | 3,209.5 | 2.48× faster |
| isscalar | 3 elements | 674.3 | 271.6 | 2.48× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,334.5 | 537.5 | 2.48× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,757.5 | 1,513.0 | 2.48× faster |
| operator.floordiv | 3 elements | 431.5 | 173.7 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,253.0 | 504.0 | 2.49× faster |
| interp.unordered | 3 elements | 774.3 | 311.3 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 738.5 | 296.5 | 2.49× faster |
| Output reuse: take | 512 × 3, float64 | 3,557.1 | 1,427.4 | 2.49× faster |
| invert | 3 elements | 330.2 | 132.4 | 2.49× faster |
| integer operator.bitwise or | 3 elements, int64 | 397.2 | 159.2 | 2.49× faster |
| operator.xor | 3 elements | 396.1 | 158.7 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,217.0 | 9,302.0 | 2.50× faster |
| Output reuse: hypot | 8 × 3, float64 | 822.4 | 329.3 | 2.50× faster |
| reshape | 1,024 elements | 621.8 | 248.9 | 2.50× faster |
| result type | 1,024 elements | 189.6 | 75.8 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,256.0 | 502.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,485.5 | 1,790.5 | 2.51× faster |
| transpose | 1 × 3 | 378.8 | 151.1 | 2.51× faster |
| interp | 3 elements | 772.4 | 307.9 | 2.51× faster |
| integer operator.bitwise and | 3 elements, int64 | 398.7 | 158.8 | 2.51× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,339.5 | 533.5 | 2.51× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,269.0 | 1,698.5 | 2.51× faster |
| integer positive | 3 elements, int64 | 333.2 | 132.5 | 2.51× faster |
| transpose | 16 × 64 | 381.4 | 151.4 | 2.52× faster |
| bitwise invert | 3 elements | 330.3 | 131.1 | 2.52× faster |
| bitwise not | 3 elements | 330.5 | 131.1 | 2.52× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,343.5 | 532.5 | 2.52× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,344.2 | 532.3 | 2.53× faster |
| unravel index | 3 elements | 787.9 | 311.7 | 2.53× faster |
| operator.left shift | 3 elements | 399.8 | 158.1 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 657.0 | 259.5 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,280.5 | 2,085.5 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,272.5 | 1,686.0 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,270.0 | 501.0 | 2.53× faster |
| positive | 3 elements | 334.7 | 132.0 | 2.54× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,237.5 | 488.0 | 2.54× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,271.5 | 1,681.0 | 2.54× faster |
| integer negative | 3 elements, int64 | 338.1 | 132.5 | 2.55× faster |
| logical not | 3 elements | 336.2 | 131.7 | 2.55× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,075.5 | 1,204.0 | 2.55× faster |
| sign | 3 elements | 341.6 | 133.6 | 2.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,229.0 | 2,044.5 | 2.56× faster |
| Arguments: tobytes order | 8 × 3, float64 | 379.2 | 148.2 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 670.0 | 261.0 | 2.57× faster |
| vstack | 1,024 elements | 2,488.3 | 968.8 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,473.0 | 1,741.5 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,289.0 | 501.5 | 2.57× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 799.5 | 310.5 | 2.57× faster |
| integer abs | 3 elements, int64 | 330.7 | 128.3 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,338.5 | 2,070.0 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,297.5 | 1,665.5 | 2.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,892.0 | 7,699.5 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,313.5 | 1,668.5 | 2.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,345.5 | 1,680.5 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,489.5 | 1,736.0 | 2.59× faster |
| integer absolute | 3 elements, int64 | 331.6 | 128.2 | 2.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,383.0 | 534.5 | 2.59× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 783.0 | 302.5 | 2.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,358.5 | 523.5 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,337.5 | 514.5 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,339.0 | 514.5 | 2.60× faster |
| integer maximum | 3 elements, int64 | 375.1 | 144.1 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,354.0 | 520.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,024.0 | 1,160.0 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,619.5 | 1,386.5 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,596.0 | 2,143.5 | 2.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,397.5 | 535.0 | 2.61× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 758.0 | 290.0 | 2.61× faster |
| frombuffer.offset | 3 elements | 472.5 | 180.6 | 2.62× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,493.5 | 10,121.8 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,230.5 | 469.5 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,089.5 | 1,178.5 | 2.62× faster |
| integer minimum | 3 elements, int64 | 376.2 | 143.4 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,600.5 | 2,133.5 | 2.63× faster |
| Output reuse: vecdot | 8 × 3, float64 | 981.1 | 373.7 | 2.63× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,585.0 | 10,119.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,560.5 | 2.63× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,390.5 | 529.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,450.0 | 2,071.5 | 2.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,296.0 | 491.5 | 2.64× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 49,957.5 | 18,943.5 | 2.64× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,358.5 | 515.0 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,587.5 | 2,116.0 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,641.5 | 1,378.5 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,248.5 | 472.5 | 2.64× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,418.0 | 535.5 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,731.0 | 1,408.0 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,404.5 | 1,660.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,222.5 | 1,213.5 | 2.66× faster |
| round.decimals | 3 elements | 2,305.5 | 868.0 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,145.5 | 1,184.0 | 2.66× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,579.5 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,684.5 | 1,384.0 | 2.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,639.0 | 1,366.5 | 2.66× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,466.0 | 18,919.0 | 2.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,648.0 | 2,116.5 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,362.5 | 510.5 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,338.0 | 1,625.0 | 2.67× faster |
| copy | 1,024 elements | 707.5 | 264.9 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,682.0 | 1,378.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,711.5 | 2,136.0 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,347.5 | 1,624.0 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,468.5 | 1,668.0 | 2.68× faster |
| integer operator.multiply | 3 elements, int64 | 394.7 | 147.3 | 2.68× faster |
| in-place right shift | 1,024 elements | 1,344.0 | 501.0 | 2.68× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,346.5 | 1,620.0 | 2.68× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,421.0 | 1,647.5 | 2.68× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,181.0 | 1,557.5 | 2.68× faster |
| integer operator.subtract | 3 elements, int64 | 392.9 | 146.3 | 2.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,408.0 | 524.0 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,306.5 | 486.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,235.5 | 2,315.0 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,680.5 | 1,365.5 | 2.70× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,435.5 | 532.5 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,264.5 | 1,209.0 | 2.70× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 681.0 | 252.0 | 2.70× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,035.5 | 1,123.0 | 2.70× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,372.5 | 507.5 | 2.70× faster |
| around.decimals | 3 elements | 2,306.8 | 852.2 | 2.71× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 706.0 | 260.5 | 2.71× faster |
| random.rand | 3 elements | 541.6 | 199.7 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,780.5 | 2,130.0 | 2.71× faster |
| sqrt | 3 elements | 327.2 | 120.4 | 2.72× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,359.0 | 2,332.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,351.5 | 1,593.0 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,805.5 | 1,393.0 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,275.5 | 466.5 | 2.73× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,398.0 | 511.0 | 2.74× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,445.0 | 526.5 | 2.74× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,165.4 | 1,152.6 | 2.75× faster |
| integer divide | 3 elements, int64 | 813.1 | 296.0 | 2.75× faster |
| integer true divide | 3 elements, int64 | 812.6 | 295.8 | 2.75× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 411.3 | 149.6 | 2.75× faster |
| 2D vector absolute value | pre-existing rows | 342.8 | 124.6 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,391.5 | 2,322.5 | 2.75× faster |
| integer operator.add | 3 elements, int64 | 398.9 | 144.9 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,336.0 | 2,301.5 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,382.5 | 501.5 | 2.76× faster |
| matmul | 1,024 elements | 934.2 | 338.3 | 2.76× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,590.0 | 7,084.0 | 2.77× faster |
| fliplr | 3 elements | 343.1 | 124.0 | 2.77× faster |
| count nonzero | 3 elements | 273.1 | 98.6 | 2.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,329.5 | 1,561.0 | 2.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,309.0 | 1,552.5 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,324.0 | 476.5 | 2.78× faster |
| 3D vector absolute value | pre-existing rows | 343.1 | 123.3 | 2.78× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,395.0 | 501.0 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,347.0 | 483.5 | 2.79× faster |
| frombuffer.offset | 1,024 elements | 495.3 | 177.6 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,286.0 | 1,177.0 | 2.79× faster |
| absolute | 3 elements | 342.8 | 122.7 | 2.79× faster |
| tan | 1,024 elements | 8,135.5 | 2,911.6 | 2.79× faster |
| abs | 3 elements | 343.8 | 122.9 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,329.0 | 475.0 | 2.80× faster |
| fliplr | 1,024 elements | 347.4 | 124.1 | 2.80× faster |
| integer operator.invert | 3 elements, int64 | 349.9 | 124.7 | 2.81× faster |
| reshape | 3 elements | 649.9 | 231.3 | 2.81× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,756.5 | 1,336.0 | 2.81× faster |
| integer operator.positive | 3 elements, int64 | 353.1 | 125.5 | 2.81× faster |
| 2D vector unary plus | pre-existing rows | 353.8 | 125.5 | 2.82× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,305.5 | 462.5 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,249.0 | 1,150.5 | 2.82× faster |
| 3D vector unary plus | pre-existing rows | 354.4 | 125.4 | 2.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,479.5 | 523.2 | 2.83× faster |
| negative | 3 elements | 344.0 | 121.6 | 2.83× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 247.0 | 2.83× faster |
| sin out | 512 elements | 4,049.2 | 1,428.7 | 2.83× faster |
| dot | 1,024 elements | 674.2 | 237.5 | 2.84× faster |
| diag | 3 elements | 1,008.5 | 354.8 | 2.84× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,067.8 | 3,186.6 | 2.85× faster |
| Arguments: index range | 512 × 3, float64 | 26,882.2 | 9,427.5 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,162.5 | 2,161.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,341.5 | 2,223.0 | 2.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,703.0 | 2,698.5 | 2.85× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,190.1 | 416.8 | 2.86× faster |
| integer operator.negative | 3 elements, int64 | 358.3 | 125.1 | 2.86× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,464.0 | 7,481.0 | 2.87× faster |
| Output reuse: sin | 512 × 3, float64 | 10,334.2 | 3,600.7 | 2.87× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,323.3 | 4,290.2 | 2.87× faster |
| vstack | 3 elements | 1,920.7 | 667.8 | 2.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,746.0 | 2,683.5 | 2.89× faster |
| broadcast arrays | 3 elements | 1,062.7 | 367.5 | 2.89× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 20,963.5 | 7,247.0 | 2.89× faster |
| integer operator.absolute | 3 elements, int64 | 351.2 | 121.4 | 2.89× faster |
| operator.matmul | 1,024 elements | 870.6 | 300.5 | 2.90× faster |
| Output reuse: cos | 512 × 3, float64 | 10,683.2 | 3,683.7 | 2.90× faster |
| broadcast arrays | 1,024 elements | 1,061.9 | 365.5 | 2.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,958.0 | 4,457.5 | 2.91× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 20,987.5 | 7,216.0 | 2.91× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,005.8 | 345.4 | 2.91× faster |
| isposinf | 1,024 elements | 2,233.0 | 765.5 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,546.0 | 1,213.5 | 2.92× faster |
| inner | 1,024 elements | 830.3 | 283.8 | 2.93× faster |
| integer positive | 1,024 elements, int64 | 577.6 | 197.4 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,333.0 | 455.5 | 2.93× faster |
| column stack | 3 elements | 1,727.7 | 590.0 | 2.93× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,617.5 | 5,333.0 | 2.93× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,858.5 | 5,067.5 | 2.93× faster |
| flatnonzero | 3 elements | 895.6 | 304.5 | 2.94× faster |
| sort | 3 elements, non-monotonic | 824.1 | 280.0 | 2.94× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,448.0 | 490.9 | 2.95× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,378.5 | 467.0 | 2.95× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,461.5 | 7,267.0 | 2.95× faster |
| linspace: endpoint=False | 512 samples | 4,546.3 | 1,539.3 | 2.95× faster |
| array equiv | 3 elements | 1,549.5 | 524.0 | 2.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,334.5 | 451.0 | 2.96× faster |
| in-place mod | 3 elements | 983.0 | 332.0 | 2.96× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,398.5 | 472.0 | 2.96× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,158.4 | 728.3 | 2.96× faster |
| in-place bitwise xor | 1,024 elements | 1,181.5 | 398.5 | 2.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,318.5 | 444.5 | 2.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,982.5 | 2,690.0 | 2.97× faster |
| array equal | 3 elements | 1,250.0 | 420.8 | 2.97× faster |
| in-place floor divide | 3 elements | 999.5 | 336.0 | 2.97× faster |
| Array protocol: iter | 1,024 int64 elements | 29,414.3 | 9,884.1 | 2.98× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,373.0 | 461.0 | 2.98× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,919.4 | 643.1 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,451.5 | 1,488.0 | 2.99× faster |
| integer operator.true divide | 3 elements, int64 | 846.7 | 283.0 | 2.99× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 594.9 | 198.8 | 2.99× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,005.0 | 4,321.0 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,342.0 | 445.0 | 3.02× faster |
| linspace: dtype=bool | 512 samples | 6,054.1 | 2,007.3 | 3.02× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,294.0 | 427.5 | 3.03× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,361.6 | 1,769.1 | 3.03× faster |
| Array method: prod | 3 elements | 648.2 | 213.6 | 3.03× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 791.0 | 260.5 | 3.04× faster |
| diag | 32 elements | 1,353.7 | 444.9 | 3.04× faster |
| Output reuse: minimum | 8 × 3, float64 | 668.7 | 219.7 | 3.04× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,278.5 | 419.5 | 3.05× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,945.0 | 4,895.0 | 3.05× faster |
| Output reuse: maximum | 8 × 3, float64 | 670.7 | 219.4 | 3.06× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,882.5 | 1,270.0 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,701.5 | 5,130.0 | 3.06× faster |
| bool | scalar 3 | 255.2 | 83.3 | 3.06× faster |
| in-place bitwise or | 1,024 elements | 1,216.5 | 397.0 | 3.06× faster |
| bool | scalar 1,024 | 255.6 | 83.4 | 3.06× faster |
| stack | 1,024 elements | 2,603.8 | 848.7 | 3.07× faster |
| squared length | 1,024 elements | 709.1 | 230.5 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,312.5 | 426.5 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,160.2 | 700.0 | 3.09× faster |
| Output reuse: clip | 8 × 3, float64 | 1,853.6 | 600.2 | 3.09× faster |
| argmin | 1,024 elements | 1,138.0 | 368.0 | 3.09× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 664.5 | 214.8 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,274.5 | 3,966.5 | 3.09× faster |
| ptp | 1,024 elements | 2,439.2 | 786.9 | 3.10× faster |
| sin | 1,024 elements | 6,795.8 | 2,189.3 | 3.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,888.5 | 605.7 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,604.5 | 1,476.5 | 3.12× faster |
| Output reuse: fmin | 8 × 3, float64 | 671.0 | 214.9 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,436.0 | 3,657.5 | 3.13× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,799.5 | 1,215.0 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,306.5 | 3,612.0 | 3.13× faster |
| Output reuse: stack | 8 × 3, float64 | 2,204.4 | 703.8 | 3.13× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,910.5 | 1,248.0 | 3.13× faster |
| distance | 1,024 elements | 2,356.4 | 751.2 | 3.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,814.5 | 1,534.0 | 3.14× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,193.7 | 698.5 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,695.0 | 3,710.5 | 3.15× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,116.7 | 987.9 | 3.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,369.5 | 434.0 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,327.5 | 420.0 | 3.16× faster |
| 3D vector negation | pre-existing rows | 365.5 | 115.4 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,167.5 | 3,841.5 | 3.17× faster |
| 2D vector negation | pre-existing rows | 364.9 | 115.1 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,907.0 | 1,547.5 | 3.17× faster |
| Arguments: searchsorted right | 512 elements | 957.2 | 301.7 | 3.17× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,578.6 | 812.7 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,409.0 | 3,594.0 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,384.5 | 3,898.5 | 3.18× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,954.6 | 927.8 | 3.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,876.5 | 1,216.0 | 3.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,599.0 | 1,442.5 | 3.19× faster |
| moveaxis | 1 × 3 | 2,051.9 | 642.6 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,340.0 | 3,858.5 | 3.20× faster |
| linspace: dtype=float64 | 512 samples | 5,487.5 | 1,714.4 | 3.20× faster |
| diff | 3 elements | 1,745.5 | 545.0 | 3.20× faster |
| eye | 2 × 2 | 1,074.6 | 335.0 | 3.21× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,310.9 | 718.3 | 3.22× faster |
| all | 1,024 elements | 2,029.2 | 630.6 | 3.22× faster |
| trace | 32 × 32 | 1,010.6 | 313.2 | 3.23× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,462.8 | 452.4 | 3.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,490.0 | 1,388.5 | 3.23× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,475.5 | 1,383.5 | 3.23× faster |
| Arguments: unique equal nan | 512 elements | 10,710.0 | 3,309.9 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,871.5 | 1,196.0 | 3.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,522.0 | 1,396.0 | 3.24× faster |
| integer operator.positive | 1,024 elements, int64 | 619.1 | 191.1 | 3.24× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,831.5 | 1,180.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,833.0 | 1,180.0 | 3.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 665.6 | 204.7 | 3.25× faster |
| moveaxis | 16 × 64 | 2,085.0 | 639.9 | 3.26× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 684.9 | 209.6 | 3.27× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,896.0 | 580.2 | 3.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,583.5 | 1,402.0 | 3.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,347.0 | 411.5 | 3.27× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 666.8 | 203.6 | 3.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,353.5 | 412.0 | 3.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,561.5 | 1,388.0 | 3.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,880.4 | 876.4 | 3.29× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,080.9 | 2,154.4 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,314.5 | 399.5 | 3.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,544.5 | 1,381.0 | 3.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,718.5 | 3,554.5 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,180.0 | 3,992.0 | 3.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,575.0 | 1,688.0 | 3.30× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,879.6 | 568.7 | 3.31× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 372.5 | 112.7 | 3.31× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,438.0 | 435.0 | 3.31× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,744.5 | 3,550.0 | 3.31× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,472.3 | 444.3 | 3.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,533.5 | 1,669.5 | 3.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,573.5 | 1,680.0 | 3.32× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,475.9 | 444.5 | 3.32× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,859.0 | 1,162.0 | 3.32× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,563.5 | 1,373.5 | 3.32× faster |
| Array method: sum | 1,024 elements | 820.9 | 247.0 | 3.32× faster |
| cumsum | 1,024 elements | 3,889.5 | 1,170.3 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,172.0 | 3,357.5 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,715.5 | 3,219.0 | 3.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,606.0 | 1,681.5 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,433.5 | 1,329.0 | 3.34× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,905.9 | 869.8 | 3.34× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,629.9 | 1,082.2 | 3.35× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,823.6 | 543.5 | 3.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,558.5 | 1,357.5 | 3.36× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,551.4 | 1,057.3 | 3.36× faster |
| Output reuse: not equal | 8 × 3, float64 | 643.7 | 191.6 | 3.36× faster |
| trace | 1 × 3 | 989.3 | 294.4 | 3.36× faster |
| Array protocol: contains | 1,024 int64 elements | 1,916.9 | 569.6 | 3.37× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,237.5 | 367.0 | 3.37× faster |
| Output reuse: copysign | 8 × 3, float64 | 639.4 | 188.9 | 3.38× faster |
| in-place left shift | 1,024 elements | 1,164.5 | 344.0 | 3.39× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,768.5 | 3,474.0 | 3.39× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,639.0 | 3,432.0 | 3.39× faster |
| Output reuse: equal | 8 × 3, float64 | 644.4 | 189.8 | 3.40× faster |
| full like | 1,024 elements | 1,157.7 | 340.8 | 3.40× faster |
| Output reuse: argmin | 8 × 3, float64 | 888.1 | 261.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,983.0 | 3,224.5 | 3.41× faster |
| Output reuse: less | 8 × 3, float64 | 644.0 | 189.0 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,248.5 | 3,292.0 | 3.42× faster |
| Output reuse: argmax | 8 × 3, float64 | 892.0 | 261.0 | 3.42× faster |
| Array method: min | 3 elements | 563.6 | 164.8 | 3.42× faster |
| Output reuse: less equal | 8 × 3, float64 | 649.5 | 189.8 | 3.42× faster |
| Output reuse: positive | 512 × 3, float64 | 1,016.4 | 297.0 | 3.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,454.5 | 1,591.0 | 3.43× faster |
| full | 1,024 elements | 1,017.3 | 296.7 | 3.43× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,463.0 | 426.5 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,376.5 | 3,899.0 | 3.43× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.5 | 349.0 | 3.44× faster |
| rollaxis | 16 × 64 | 619.4 | 179.8 | 3.44× faster |
| take | 3 elements | 864.9 | 250.9 | 3.45× faster |
| Array method: max | 3 elements | 563.8 | 163.5 | 3.45× faster |
| Output reuse: greater | 8 × 3, float64 | 648.1 | 187.8 | 3.45× faster |
| rollaxis | 1 × 3 | 611.2 | 177.1 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,511.0 | 3,913.0 | 3.45× faster |
| where(condition): 2d | 512 × 2 | 5,444.1 | 1,574.3 | 3.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,277.0 | 1,815.0 | 3.46× faster |
| Arguments: index range | 8 × 3, float64 | 2,086.9 | 603.2 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,888.0 | 3,144.5 | 3.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,461.5 | 1,576.5 | 3.46× faster |
| cos | 1,024 elements | 7,592.4 | 2,189.1 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,546.0 | 3,902.5 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 10,965.0 | 3,153.0 | 3.48× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 5,994.7 | 1,717.2 | 3.49× faster |
| Output reuse: greater equal | 8 × 3, float64 | 645.9 | 184.9 | 3.49× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,278.5 | 1,797.0 | 3.49× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,304.0 | 373.0 | 3.50× faster |
| cross | 1,024 × 3 | 22,378.1 | 6,399.8 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,346.5 | 384.5 | 3.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,539.9 | 1,007.7 | 3.51× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,309.0 | 372.0 | 3.52× faster |
| nanmax | 1,024 elements, finite/NaN | 3,014.1 | 853.7 | 3.53× faster |
| eye | 32 × 32 | 1,526.4 | 431.1 | 3.54× faster |
| int64 | scalar 1,024 | 289.5 | 81.7 | 3.54× faster |
| intp | scalar 1,024 | 289.2 | 81.3 | 3.56× faster |
| int64 | scalar 3 | 289.3 | 81.3 | 3.56× faster |
| ix  | 1,024 elements | 1,907.1 | 535.7 | 3.56× faster |
| linspace: retstep=True | 512 samples | 5,105.9 | 1,433.7 | 3.56× faster |
| intp | scalar 3 | 289.7 | 81.1 | 3.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,165.5 | 325.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,201.5 | 335.0 | 3.59× faster |
| stack | 3 elements | 1,793.7 | 500.1 | 3.59× faster |
| ix  | 3 elements | 1,861.5 | 518.8 | 3.59× faster |
| in-place bitwise and | 1,024 elements | 1,171.5 | 326.0 | 3.59× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,442.4 | 678.0 | 3.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,742.0 | 1,033.0 | 3.62× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,199.4 | 882.4 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,448.0 | 1,226.0 | 3.63× faster |
| ravel multi index | 3 elements | 947.0 | 260.2 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,842.0 | 2,975.5 | 3.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,876.0 | 3,530.0 | 3.65× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,628.5 | 994.3 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,661.0 | 2,918.0 | 3.65× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,377.0 | 6,945.4 | 3.65× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,584.5 | 1,253.0 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,612.0 | 1,804.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,484.5 | 1,218.5 | 3.68× faster |
| outer | 1,024 elements | 11,384.0 | 3,093.1 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,754.0 | 3,462.0 | 3.68× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,928.9 | 523.4 | 3.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,842.0 | 3,470.5 | 3.70× faster |
| hstack | 1,024 elements | 1,976.8 | 533.7 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,817.5 | 1,029.0 | 3.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,945.0 | 3,480.5 | 3.72× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,061.0 | 553.5 | 3.72× faster |
| nanmin | 1,024 elements, finite/NaN | 2,995.1 | 800.8 | 3.74× faster |
| argwhere | 1,024 elements | 5,104.7 | 1,363.2 | 3.74× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,941.5 | 1,316.0 | 3.75× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 826.5 | 219.8 | 3.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,531.5 | 1,203.5 | 3.77× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 840.5 | 222.9 | 3.77× faster |
| Array method: any | 3 elements | 1,228.3 | 325.3 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,947.0 | 1,308.5 | 3.78× faster |
| in-place power | 3 elements | 518.5 | 137.0 | 3.78× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 840.8 | 222.0 | 3.79× faster |
| 2D vector addition | indexed row, tuple as left operand | 848.1 | 223.4 | 3.80× faster |
| Arguments: searchsorted right | 8 elements | 922.7 | 241.6 | 3.82× faster |
| Output reuse: sum | 512 × 3, float64 | 8,855.6 | 2,317.0 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 821.9 | 214.0 | 3.84× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 840.4 | 218.7 | 3.84× faster |
| expand dims | 1,024 elements | 1,248.5 | 324.6 | 3.85× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 844.3 | 219.4 | 3.85× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,165.5 | 562.5 | 3.85× faster |
| Array protocol: iter | 3 int64 elements | 575.0 | 149.3 | 3.85× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,601.6 | 414.5 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,061.0 | 1,048.5 | 3.87× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,727.0 | 7,151.5 | 3.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,133.5 | 1,064.5 | 3.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,496.0 | 1,410.5 | 3.90× faster |
| degrees | 1,024 elements | 1,758.7 | 450.6 | 3.90× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,355.5 | 603.5 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,657.5 | 1,447.0 | 3.91× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 873.1 | 223.0 | 3.92× faster |
| expand dims | 3 elements | 1,269.6 | 324.2 | 3.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,179.5 | 556.5 | 3.92× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,220.5 | 7,183.5 | 3.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,499.0 | 635.0 | 3.94× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,251.5 | 571.5 | 3.94× faster |
| 2D vector addition | indexed row, tuple as right operand | 865.1 | 219.5 | 3.94× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 856.7 | 217.0 | 3.95× faster |
| 3D vector addition | indexed row, tuple as left operand | 887.1 | 224.6 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 873.1 | 221.0 | 3.95× faster |
| 3D vector addition | indexed row, tuple as right operand | 870.6 | 219.8 | 3.96× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,618.5 | 407.3 | 3.97× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,131.2 | 535.9 | 3.98× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,251.5 | 1,567.5 | 3.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 898.1 | 224.9 | 3.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,378.5 | 594.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,369.0 | 591.0 | 4.01× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,137.0 | 533.0 | 4.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,078.5 | 1,265.0 | 4.01× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,882.0 | 1,461.5 | 4.02× faster |
| full like | 3 elements | 845.2 | 210.0 | 4.02× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,471.5 | 614.0 | 4.03× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,947.5 | 1,229.0 | 4.03× faster |
| rad2deg | 1,024 elements | 1,762.4 | 436.3 | 4.04× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,616.5 | 400.0 | 4.04× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 866.1 | 214.2 | 4.04× faster |
| clip | 1,024 elements | 2,341.5 | 579.0 | 4.04× faster |
| ones | 1,024 elements | 1,077.1 | 266.3 | 4.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,335.0 | 1,316.0 | 4.05× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,127.5 | 524.0 | 4.06× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,389.5 | 588.5 | 4.06× faster |
| full | 3 elements | 678.9 | 167.2 | 4.06× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,498.5 | 615.0 | 4.06× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,567.6 | 2,347.9 | 4.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,695.5 | 1,395.0 | 4.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,311.5 | 565.5 | 4.09× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,284.0 | 557.5 | 4.10× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,632.0 | 2,348.4 | 4.10× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,147.8 | 279.8 | 4.10× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,278.0 | 555.0 | 4.10× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,334.0 | 568.0 | 4.11× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,381.0 | 579.0 | 4.11× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,218.5 | 539.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,302.5 | 1,287.0 | 4.12× faster |
| identity | 2 × 2 | 1,477.7 | 358.4 | 4.12× faster |
| meshgrid | two 32-element vectors | 12,101.4 | 2,929.8 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,371.5 | 1,299.5 | 4.13× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,061.7 | 3,159.2 | 4.13× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,316.5 | 559.5 | 4.14× faster |
| positive | 1,024 elements | 807.2 | 194.9 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,470.5 | 596.0 | 4.15× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,390.0 | 576.0 | 4.15× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,308.5 | 556.0 | 4.15× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,319.0 | 317.5 | 4.15× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,246.5 | 300.0 | 4.16× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,360.5 | 568.0 | 4.16× faster |
| broadcast shapes | 1,024 elements | 1,137.2 | 273.6 | 4.16× faster |
| amax | 1,024 elements | 1,474.5 | 354.7 | 4.16× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,168.7 | 280.7 | 4.16× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,183.7 | 284.3 | 4.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,378.0 | 571.0 | 4.16× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,740.4 | 2,098.4 | 4.17× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 919.3 | 220.4 | 4.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,424.5 | 581.0 | 4.17× faster |
| broadcast shapes | 3 elements | 1,147.0 | 274.5 | 4.18× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,383.0 | 570.0 | 4.18× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,270.0 | 542.5 | 4.18× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,307.0 | 550.5 | 4.19× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,272.5 | 541.5 | 4.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,922.0 | 696.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,078.0 | 1,206.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,415.0 | 573.5 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,130.5 | 1,213.0 | 4.23× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,454.5 | 580.0 | 4.23× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,857.9 | 438.5 | 4.24× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,282.5 | 538.5 | 4.24× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,013.5 | 1,182.5 | 4.24× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,139.0 | 504.0 | 4.24× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,256.0 | 531.5 | 4.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,114.0 | 497.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,310.5 | 542.0 | 4.26× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,296.0 | 538.5 | 4.26× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,478.5 | 581.0 | 4.27× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,298.5 | 538.0 | 4.27× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,409.0 | 563.0 | 4.28× faster |
| amin | 1,024 elements | 1,491.5 | 348.2 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,054.0 | 479.5 | 4.28× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,421.0 | 564.5 | 4.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,010.5 | 1,400.5 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,493.5 | 581.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,225.0 | 517.0 | 4.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,434.0 | 565.0 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,285.0 | 530.0 | 4.31× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,465.5 | 571.5 | 4.31× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,501.5 | 578.5 | 4.32× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,317.3 | 767.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,545.0 | 1,281.5 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,465.0 | 569.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,154.5 | 497.0 | 4.34× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,424.3 | 1,712.3 | 4.34× faster |
| repeat | 3 elements | 853.5 | 196.7 | 4.34× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,720.4 | 396.1 | 4.34× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,199.5 | 505.5 | 4.35× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,254.0 | 517.5 | 4.36× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,277.5 | 522.5 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,426.0 | 556.0 | 4.36× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,670.5 | 1,069.0 | 4.37× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,459.6 | 1,935.0 | 4.37× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,358.2 | 766.1 | 4.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,216.0 | 505.5 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,307.5 | 524.5 | 4.40× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,829.9 | 415.2 | 4.41× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,255.5 | 511.5 | 4.41× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,735.5 | 620.0 | 4.41× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,397.5 | 543.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,336.5 | 529.0 | 4.42× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,784.4 | 630.4 | 4.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,367.5 | 536.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,191.5 | 1,175.0 | 4.42× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,303.0 | 520.5 | 4.42× faster |
| identity | 32 × 32 | 2,008.8 | 454.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,221.5 | 502.0 | 4.43× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,350.5 | 305.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,396.0 | 540.5 | 4.43× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,820.8 | 635.9 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,266.5 | 508.0 | 4.46× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,060.4 | 1,129.0 | 4.48× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,208.5 | 1,160.0 | 4.49× faster |
| linalg.det | 32 × 32 | 9,538.2 | 2,122.5 | 4.49× faster |
| determinant | 32 × 32 | 9,507.1 | 2,114.5 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,418.5 | 537.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,244.5 | 498.5 | 4.50× faster |
| ravel multi index | 1,024 elements | 5,714.1 | 1,264.6 | 4.52× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,609.5 | 1,016.5 | 4.53× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,360.5 | 520.5 | 4.54× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,327.5 | 512.5 | 4.54× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,313.5 | 508.5 | 4.55× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,248.0 | 494.0 | 4.55× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,355.0 | 517.5 | 4.55× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,293.5 | 503.5 | 4.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,228.0 | 488.5 | 4.56× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,251.5 | 493.5 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,338.5 | 1,170.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,476.5 | 542.5 | 4.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,353.5 | 515.5 | 4.57× faster |
| Output reuse: std | 512 × 3, float64 | 28,778.3 | 6,295.1 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,502.0 | 546.5 | 4.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,596.5 | 567.0 | 4.58× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,158.3 | 1,125.7 | 4.58× faster |
| 2D vector subtraction | existing row, tuple as left operand | 682.4 | 148.8 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,171.0 | 1,123.5 | 4.60× faster |
| where | 3 elements | 786.1 | 170.5 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,265.5 | 1,142.0 | 4.61× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 936.0 | 203.0 | 4.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,263.5 | 274.0 | 4.61× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,356.5 | 511.0 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,446.5 | 530.5 | 4.61× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,856.5 | 6,255.0 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,467.0 | 534.5 | 4.62× faster |
| Output reuse: radians | 512 × 3, float64 | 2,442.2 | 529.0 | 4.62× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,929.8 | 2,150.7 | 4.62× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,778.5 | 6,226.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,620.5 | 566.5 | 4.63× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,549.0 | 551.0 | 4.63× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,471.0 | 533.5 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,427.5 | 523.0 | 4.64× faster |
| broadcast to | 1,024 elements | 2,246.0 | 483.5 | 4.65× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,436.5 | 523.5 | 4.65× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,076.0 | 1,090.5 | 4.65× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,273.5 | 273.5 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,518.5 | 1,399.5 | 4.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,321.5 | 498.0 | 4.66× faster |
| 2D vector addition | existing row, tuple as right operand | 682.1 | 146.3 | 4.66× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,357.5 | 505.5 | 4.66× faster |
| broadcast to | 3 elements | 2,257.9 | 483.7 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,810.5 | 1,029.5 | 4.67× faster |
| vecdot | 3 elements | 734.2 | 157.1 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,499.5 | 534.5 | 4.68× faster |
| 2D vector subtraction | existing row, tuple as right operand | 676.7 | 144.6 | 4.68× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,363.5 | 505.0 | 4.68× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,222.5 | 474.5 | 4.68× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,538.0 | 541.5 | 4.69× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,267.5 | 483.5 | 4.69× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,505.0 | 533.5 | 4.70× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 906.5 | 193.0 | 4.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,376.4 | 718.7 | 4.70× faster |
| 2D vector addition | existing row, tuple as left operand | 707.0 | 150.4 | 4.70× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,527.0 | 537.5 | 4.70× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 969.0 | 206.0 | 4.70× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,385.0 | 507.0 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,163.5 | 247.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,395.0 | 508.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,397.5 | 1,144.5 | 4.72× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,338.5 | 495.0 | 4.72× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,426.0 | 513.5 | 4.72× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 691.5 | 146.3 | 4.73× faster |
| Array method: any | 1,024 elements | 1,544.9 | 326.5 | 4.73× faster |
| matmul | 3 elements | 797.8 | 168.5 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,228.5 | 470.0 | 4.74× faster |
| 3D vector subtraction | existing row, tuple as left operand | 717.7 | 151.2 | 4.75× faster |
| Arguments: std dtype | 512 × 3, float64 | 28,949.5 | 6,096.4 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,516.0 | 529.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,125.5 | 1,078.5 | 4.75× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 691.8 | 145.5 | 4.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,436.5 | 512.0 | 4.76× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,512.0 | 527.5 | 4.76× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,435.5 | 510.5 | 4.77× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,323.5 | 487.0 | 4.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,080.5 | 1,063.5 | 4.78× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,286.0 | 478.5 | 4.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,341.5 | 490.0 | 4.78× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,476.0 | 518.0 | 4.78× faster |
| fabs | 1,024 elements | 1,797.4 | 376.0 | 4.78× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 715.8 | 149.7 | 4.78× faster |
| ones like | 1,024 elements | 1,420.4 | 296.9 | 4.78× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,775.8 | 788.4 | 4.79× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,166.5 | 243.5 | 4.79× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,477.5 | 516.5 | 4.80× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,929.5 | 610.5 | 4.80× faster |
| Output reuse: mean | 512 × 3, float64 | 11,292.0 | 2,352.2 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,366.0 | 492.5 | 4.80× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,928.5 | 5,184.5 | 4.81× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,295.5 | 477.0 | 4.81× faster |
| unique: return index | 512 elements | 14,331.5 | 2,975.1 | 4.82× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,490.0 | 516.5 | 4.82× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,266.0 | 470.0 | 4.82× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,311.5 | 6,073.2 | 4.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,402.1 | 704.5 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,404.0 | 497.0 | 4.84× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,489.0 | 514.5 | 4.84× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,387.5 | 493.5 | 4.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,712.5 | 973.5 | 4.84× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,033.0 | 1,039.5 | 4.84× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,249.5 | 464.0 | 4.85× faster |
| Arguments: std correction | 512 × 3, float64 | 29,256.1 | 6,034.4 | 4.85× faster |
| Output reuse: var | 512 × 3, float64 | 27,808.5 | 5,734.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,991.5 | 1,029.0 | 4.85× faster |
| 3D vector subtraction | existing row, tuple as right operand | 711.0 | 145.9 | 4.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 732.5 | 150.3 | 4.87× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,745.5 | 562.4 | 4.88× faster |
| 3D vector addition | existing row, tuple as right operand | 716.0 | 146.5 | 4.89× faster |
| 3D vector addition | existing row, tuple as left operand | 745.6 | 152.1 | 4.90× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,328.5 | 475.0 | 4.90× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,524.5 | 513.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,471.5 | 502.0 | 4.92× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 723.1 | 146.8 | 4.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,396.5 | 486.5 | 4.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,417.0 | 490.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,544.0 | 515.5 | 4.94× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,394.5 | 485.0 | 4.94× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 693.4 | 140.4 | 4.94× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,641.1 | 533.9 | 4.95× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 725.4 | 146.5 | 4.95× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,489.0 | 502.5 | 4.95× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,445.0 | 1,098.5 | 4.96× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,147.0 | 231.0 | 4.97× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,429.0 | 489.0 | 4.97× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,644.4 | 532.2 | 4.97× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,145.5 | 230.5 | 4.97× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,454.5 | 493.5 | 4.97× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 890.5 | 179.0 | 4.97× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,567.5 | 515.5 | 4.98× faster |
| searchsorted | 3 elements | 848.7 | 170.3 | 4.98× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,443.0 | 490.0 | 4.99× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 906.5 | 181.5 | 4.99× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,326.4 | 264.8 | 5.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,155.5 | 230.5 | 5.01× faster |
| outer | 3 elements | 1,743.9 | 347.8 | 5.01× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,467.5 | 491.5 | 5.02× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 992.1 | 197.4 | 5.03× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,264.4 | 1,842.3 | 5.03× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,380.5 | 472.5 | 5.04× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,044.1 | 5,561.4 | 5.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,734.5 | 938.0 | 5.05× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,131.0 | 224.0 | 5.05× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 995.5 | 197.0 | 5.05× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,168.0 | 231.0 | 5.06× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,155.5 | 228.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,349.5 | 463.5 | 5.07× faster |
| Array protocol: repr | 1,024 int64 elements | 29,687.8 | 5,846.8 | 5.08× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,480.0 | 486.0 | 5.10× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,088.8 | 5,490.5 | 5.12× faster |
| Arguments: var correction | 512 × 3, float64 | 28,214.7 | 5,513.6 | 5.12× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,489.5 | 486.0 | 5.12× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 726.1 | 141.5 | 5.13× faster |
| interp.unordered | 1,024 elements | 61,934.1 | 11,980.8 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,492.0 | 480.0 | 5.19× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,267.0 | 243.0 | 5.21× faster |
| linspace | 1,024 elements | 5,202.6 | 997.4 | 5.22× faster |
| Array method: mean | 1,024 elements | 2,303.1 | 441.3 | 5.22× faster |
| zeros like: dtype=bool | 8 elements | 1,062.2 | 202.2 | 5.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,420.5 | 458.0 | 5.28× faster |
| deg2rad | 1,024 elements | 1,754.1 | 330.9 | 5.30× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,680.4 | 504.7 | 5.31× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,929.0 | 735.9 | 5.34× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,235.5 | 4,534.0 | 5.35× faster |
| Array method: sum | 3 elements | 561.6 | 105.0 | 5.35× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,893.5 | 912.5 | 5.36× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,452.5 | 456.0 | 5.38× faster |
| radians | 1,024 elements | 1,764.5 | 327.5 | 5.39× faster |
| meshgrid | two 3-element vectors | 10,777.2 | 1,997.4 | 5.40× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,303.3 | 982.2 | 5.40× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,431.1 | 449.8 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,742.0 | 876.0 | 5.41× faster |
| integer operator.matmul | 3 elements, int64 | 776.3 | 143.0 | 5.43× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,205.5 | 222.0 | 5.43× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,283.5 | 236.0 | 5.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,459.5 | 451.0 | 5.45× faster |
| Array method: all | 3 elements | 964.8 | 175.8 | 5.49× faster |
| around | 3 elements | 954.5 | 173.0 | 5.52× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,661.0 | 1,567.3 | 5.53× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,459.5 | 444.5 | 5.53× faster |
| array | 1,024 elements | 29,622.4 | 5,326.6 | 5.56× faster |
| zeros like: dtype=bool | 512 elements | 1,140.5 | 204.1 | 5.59× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,380.5 | 424.0 | 5.61× faster |
| zeros like: dtype=float | 8 elements | 1,050.5 | 187.1 | 5.61× faster |
| zeros like: dtype=int | 8 elements | 1,051.1 | 187.0 | 5.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,337.5 | 415.5 | 5.63× faster |
| in-place bitwise and | 3 elements | 892.0 | 158.0 | 5.65× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 4,894.8 | 857.9 | 5.71× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,090.0 | 11,629.0 | 5.77× faster |
| Arguments: interp period | 8 elements | 9,411.4 | 1,610.2 | 5.84× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 67,839.1 | 11,551.1 | 5.87× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,822.6 | 479.7 | 5.88× faster |
| zeros like: dtype=int | 512 elements | 1,290.8 | 218.9 | 5.90× faster |
| interp.periodic | 3 elements | 9,253.6 | 1,557.4 | 5.94× faster |
| zeros like: dtype=float | 512 elements | 1,286.6 | 216.0 | 5.96× faster |
| argmax | 3 elements | 922.9 | 154.8 | 5.96× faster |
| argmin | 3 elements | 925.2 | 154.3 | 6.00× faster |
| argsort | 3 elements, non-monotonic | 1,228.4 | 204.0 | 6.02× faster |
| inner | 3 elements | 720.5 | 118.4 | 6.09× faster |
| isclose | 1,024 elements | 17,152.4 | 2,817.5 | 6.09× faster |
| operator.matmul | 3 elements | 805.1 | 132.2 | 6.09× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,446.6 | 400.2 | 6.11× faster |
| 2D vector cross product | pre-existing rows | 448.2 | 72.8 | 6.16× faster |
| sum | 1,024 elements | 1,592.4 | 256.5 | 6.21× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 5,854.0 | 935.8 | 6.26× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,728.0 | 595.0 | 6.27× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,392.5 | 9,732.1 | 6.31× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,221.8 | 350.9 | 6.33× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,763.4 | 1,997.6 | 6.39× faster |
| Array method: mean | 3 elements | 1,957.6 | 306.0 | 6.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,082.1 | 635.2 | 6.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,711.0 | 573.0 | 6.48× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,843.9 | 3,503.2 | 6.52× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,205.6 | 9,666.9 | 6.54× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,629.9 | 249.2 | 6.54× faster |
| ones like | 3 elements | 1,066.9 | 163.1 | 6.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,635.5 | 555.5 | 6.54× faster |
| hstack | 3 elements | 1,234.7 | 188.5 | 6.55× faster |
| ptp | 3 elements | 2,006.3 | 305.7 | 6.56× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,613.7 | 245.4 | 6.58× faster |
| tile | 1,024 elements | 2,755.2 | 417.6 | 6.60× faster |
| in-place left shift | 3 elements | 931.0 | 141.0 | 6.60× faster |
| in-place bitwise xor | 3 elements | 919.0 | 139.0 | 6.61× faster |
| in-place right shift | 3 elements | 938.0 | 141.0 | 6.65× faster |
| in-place bitwise or | 3 elements | 923.5 | 138.0 | 6.69× faster |
| Output reuse: all | 512 × 3, float64 | 8,296.8 | 1,235.8 | 6.71× faster |
| std | 1,024 elements | 11,805.1 | 1,748.4 | 6.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,225.0 | 329.5 | 6.75× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,844.0 | 272.7 | 6.76× faster |
| random.uniform | 3 elements | 1,646.4 | 241.3 | 6.82× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,656.4 | 5,285.2 | 6.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,164.8 | 596.7 | 6.98× faster |
| Output reuse: sum | 8 × 3, float64 | 1,861.2 | 265.7 | 7.00× faster |
| zeros like | 1,024 elements | 1,247.3 | 177.4 | 7.03× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,246.2 | 177.1 | 7.04× faster |
| round | 3 elements | 905.6 | 127.4 | 7.11× faster |
| allclose | 1,024 elements | 19,154.2 | 2,684.6 | 7.13× faster |
| nansum | 1,024 elements, finite/NaN | 7,215.8 | 1,009.8 | 7.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,377.5 | 330.5 | 7.19× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,401.0 | 333.5 | 7.20× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,372.3 | 606.8 | 7.21× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,134.9 | 573.1 | 7.21× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,467.3 | 203.1 | 7.22× faster |
| cumsum | 3 elements | 1,316.1 | 182.0 | 7.23× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,314.5 | 319.5 | 7.24× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,493.5 | 343.5 | 7.26× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,844.5 | 3,931.5 | 7.34× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,903.4 | 2,707.0 | 7.35× faster |
| ones | 3 elements | 797.2 | 108.4 | 7.35× faster |
| linspace: dtype=int64 | 8 samples | 5,640.8 | 760.8 | 7.41× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,523.5 | 339.0 | 7.44× faster |
| indices | 2 × 2 | 2,312.5 | 309.8 | 7.46× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,333.5 | 312.5 | 7.47× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,518.0 | 2,067.5 | 7.51× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,327.0 | 310.0 | 7.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,518.5 | 1,534.0 | 7.51× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,974.0 | 394.0 | 7.55× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,845.3 | 243.4 | 7.58× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,481.5 | 327.0 | 7.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,264.5 | 298.0 | 7.60× faster |
| isneginf | 3 elements | 1,273.1 | 166.7 | 7.64× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,619.9 | 211.5 | 7.66× faster |
| Output reuse: amin | 8 × 3, float64 | 2,029.9 | 264.9 | 7.66× faster |
| Output reuse: prod | 8 × 3, float64 | 1,835.4 | 239.1 | 7.68× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,585.4 | 590.9 | 7.76× faster |
| Output reuse: amax | 8 × 3, float64 | 2,040.7 | 262.5 | 7.77× faster |
| clip | 3 elements | 1,751.7 | 224.8 | 7.79× faster |
| Output reuse: all | 8 × 3, float64 | 1,875.7 | 240.4 | 7.80× faster |
| mean | 1,024 elements | 2,578.1 | 328.0 | 7.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,435.0 | 309.5 | 7.87× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,212.0 | 1,929.0 | 7.89× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,633.8 | 4,001.7 | 7.91× faster |
| dot | 3 elements | 547.8 | 68.5 | 8.00× faster |
| 3D vector dot product | pre-existing rows | 548.6 | 68.6 | 8.00× faster |
| zeros like | 3 elements | 940.2 | 117.5 | 8.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,438.0 | 304.5 | 8.01× faster |
| Output reuse: any | 8 × 3, float64 | 1,865.2 | 232.3 | 8.03× faster |
| 2D vector dot product | pre-existing rows | 548.1 | 68.2 | 8.04× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,565.0 | 3,304.0 | 8.04× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,243.5 | 278.5 | 8.06× faster |
| Arguments: unique options | 512 elements | 30,870.9 | 3,828.6 | 8.06× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,231.5 | 275.0 | 8.11× faster |
| prod | 3 elements | 1,260.2 | 154.8 | 8.14× faster |
| unique: return index | 8 elements | 4,527.2 | 554.3 | 8.17× faster |
| Output reuse: amin | 512 × 3, float64 | 18,822.2 | 2,283.0 | 8.24× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,401.5 | 290.5 | 8.27× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,880.8 | 2,385.8 | 8.33× faster |
| any | 3 elements | 1,782.2 | 212.5 | 8.39× faster |
| diagflat | 32 elements | 4,449.1 | 528.5 | 8.42× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,805.0 | 563.3 | 8.53× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,476.9 | 173.0 | 8.54× faster |
| Output reuse: amax | 512 × 3, float64 | 18,804.6 | 2,199.8 | 8.55× faster |
| linalg.det | 3 × 3 | 2,250.9 | 263.2 | 8.55× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,735.6 | 551.0 | 8.59× faster |
| determinant | 3 × 3 | 2,289.6 | 263.4 | 8.69× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,723.6 | 533.3 | 8.86× faster |
| 3D vector squared length | pre-existing rows | 595.7 | 67.0 | 8.89× faster |
| diagflat | 3 elements | 3,894.3 | 438.0 | 8.89× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,590.3 | 177.2 | 8.97× faster |
| 2D vector squared length | pre-existing rows | 596.9 | 66.3 | 9.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,721.8 | 2,297.4 | 9.02× faster |
| squared length | 3 elements | 608.1 | 66.9 | 9.09× faster |
| cumprod | 3 elements | 1,248.7 | 136.1 | 9.17× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,579.2 | 170.8 | 9.25× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,804.5 | 194.7 | 9.27× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,391.6 | 2,198.4 | 9.28× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,524.4 | 2,205.6 | 9.31× faster |
| isposinf | 3 elements | 1,573.2 | 166.5 | 9.45× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,769.1 | 187.0 | 9.46× faster |
| linspace: dtype=float64 | 8 samples | 4,846.2 | 509.4 | 9.51× faster |
| Output reuse: prod | 512 × 3, float64 | 8,565.3 | 889.2 | 9.63× faster |
| linspace: dtype=bool | 8 samples | 5,205.4 | 538.7 | 9.66× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,179.0 | 1,561.0 | 9.72× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,956.2 | 902.5 | 9.92× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,921.5 | 192.6 | 9.98× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,186.5 | 1,495.0 | 10.16× faster |
| linspace: endpoint=False | 8 samples | 3,900.3 | 383.1 | 10.18× faster |
| Output reuse: any | 512 × 3, float64 | 7,488.1 | 734.8 | 10.19× faster |
| any | 1,024 elements | 2,189.3 | 213.5 | 10.25× faster |
| linspace: retstep=True | 8 samples | 4,431.7 | 416.1 | 10.65× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,894.5 | 269.1 | 10.76× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,765.0 | 253.5 | 10.91× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,807.6 | 347.2 | 10.97× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,928.9 | 267.0 | 10.97× faster |
| amax | 3 elements | 1,267.0 | 115.0 | 11.02× faster |
| amin | 3 elements | 1,269.1 | 114.9 | 11.05× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,877.2 | 349.3 | 11.10× faster |
| sum | 3 elements | 1,320.2 | 115.4 | 11.44× faster |
| unravel index | 1,024 elements | 15,467.8 | 1,350.3 | 11.46× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,621.2 | 5,271.8 | 11.50× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,656.0 | 5,236.0 | 11.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,921.2 | 1,346.6 | 11.82× faster |
| tile | 3 elements | 2,285.5 | 193.2 | 11.83× faster |
| mean | 3 elements | 2,225.6 | 187.6 | 11.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,863.0 | 1,250.0 | 11.89× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,247.2 | 5,231.8 | 11.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,267.0 | 1,030.5 | 11.90× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,230.5 | 5,299.3 | 11.93× faster |
| nansum | 3 elements, finite/NaN | 3,586.2 | 299.5 | 11.97× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,132.0 | 1,262.0 | 11.99× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,415.8 | 5,274.9 | 12.02× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,776.4 | 5,250.1 | 12.15× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,214.5 | 999.0 | 12.23× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,088.7 | 5,226.5 | 12.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,266.5 | 967.0 | 12.69× faster |
| roll | 1,024 elements | 6,202.7 | 487.0 | 12.74× faster |
| argwhere | 3 elements | 1,853.2 | 144.5 | 12.82× faster |
| all | 3 elements | 1,612.9 | 124.8 | 12.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,254.5 | 943.0 | 13.00× faster |
| distance | 3 elements | 1,588.0 | 121.5 | 13.07× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,420.5 | 1,020.0 | 13.16× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,024.0 | 988.5 | 13.18× faster |
| 3D vector distance | pre-existing rows | 1,603.6 | 121.5 | 13.20× faster |
| 2D vector length (norm) | pre-existing rows | 1,068.4 | 80.9 | 13.21× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,586.1 | 4,635.8 | 13.28× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,691.1 | 4,616.5 | 13.36× faster |
| 2D vector distance | pre-existing rows | 1,607.7 | 120.3 | 13.36× faster |
| unique: axis=0, return counts | 512 × 2 | 194,949.2 | 14,567.2 | 13.38× faster |
| 3D vector length (norm) | pre-existing rows | 1,052.4 | 77.7 | 13.54× faster |
| linalg.norm | 3 elements | 1,056.5 | 77.8 | 13.58× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,935.8 | 215.8 | 13.60× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,394.0 | 4,580.0 | 13.62× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,587.7 | 4,543.9 | 13.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,260.0 | 961.5 | 13.79× faster |
| squared distance | 3 elements | 1,052.3 | 76.3 | 13.79× faster |
| random.randint | 3 elements | 4,035.3 | 290.1 | 13.91× faster |
| 3D vector squared distance | pre-existing rows | 1,056.3 | 75.8 | 13.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,216.5 | 945.5 | 13.98× faster |
| 2D vector squared distance | pre-existing rows | 1,043.2 | 74.0 | 14.10× faster |
| Output reuse: mean | 8 × 3, float64 | 3,781.3 | 266.8 | 14.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,737.5 | 333.5 | 14.21× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,067.5 | 19,040.4 | 14.24× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,128.9 | 5,196.3 | 14.27× faster |
| unique: axis=0, return index | 512 × 2 | 204,776.5 | 14,328.7 | 14.29× faster |
| roll | 3 elements | 5,586.3 | 372.7 | 14.99× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,557.7 | 167.6 | 15.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,616.5 | 300.5 | 15.36× faster |
| normalize | 3 elements | 1,796.6 | 116.8 | 15.38× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,099.6 | 14,804.2 | 15.41× faster |
| 3D vector normalization | pre-existing rows | 1,856.6 | 118.7 | 15.64× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,566.4 | 3,796.4 | 15.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,409.0 | 717.5 | 15.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,670.0 | 730.0 | 15.99× faster |
| 2D vector normalization | pre-existing rows | 1,882.1 | 115.2 | 16.34× faster |
| linspace | 3 elements | 4,146.6 | 253.0 | 16.39× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,583.0 | 699.0 | 16.57× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,191.7 | 190.8 | 16.73× faster |
| Output reuse: var | 8 × 3, float64 | 9,404.3 | 559.3 | 16.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,771.0 | 694.5 | 16.95× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,007.9 | 819.7 | 17.09× faster |
| unique: return counts | 8 elements | 8,445.6 | 494.1 | 17.09× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,528.4 | 261.7 | 17.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,675.0 | 711.0 | 17.83× faster |
| Output reuse: std | 8 × 3, float64 | 10,066.9 | 559.1 | 18.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,870.0 | 710.0 | 18.13× faster |
| Arguments: unique equal nan | 8 elements | 8,154.0 | 449.3 | 18.15× faster |
| nanmax | 3 elements, finite/NaN | 2,625.1 | 141.1 | 18.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,763.0 | 677.5 | 18.84× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,624.5 | 664.5 | 19.00× faster |
| nanmin | 3 elements, finite/NaN | 2,631.9 | 138.5 | 19.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,647.0 | 522.0 | 20.40× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,899.0 | 476.3 | 20.78× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,903.1 | 2,734.9 | 21.17× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,116.8 | 2,712.1 | 21.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,642.5 | 489.0 | 21.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,320.5 | 515.0 | 21.98× faster |
| Arguments: var correction | 8 × 3, float64 | 9,680.3 | 436.8 | 22.16× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,458.9 | 787.6 | 22.17× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,881.8 | 2,668.5 | 22.44× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,221.9 | 455.3 | 22.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,326.5 | 496.0 | 22.84× faster |
| Array protocol: contains | 3 int64 elements | 1,549.9 | 67.6 | 22.93× faster |
| Arguments: unique options | 8 elements | 17,324.7 | 743.2 | 23.31× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,726.1 | 410.9 | 23.67× faster |
| Arguments: std correction | 8 × 3, float64 | 10,254.7 | 422.6 | 24.27× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,027.5 | 486.5 | 24.72× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,303.1 | 412.5 | 24.98× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,000.5 | 469.0 | 25.59× faster |
| isclose | 3 elements | 13,320.6 | 504.0 | 26.43× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,406.5 | 491.0 | 27.30× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,002.0 | 510.5 | 27.43× faster |
| unique | 3 elements | 7,551.0 | 267.8 | 28.20× faster |
| std | 3 elements | 9,863.3 | 284.3 | 34.69× faster |
| allclose | 3 elements | 15,202.7 | 368.0 | 41.31× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 40,573.8 | 848.0 | 47.85× faster |
| unique: axis=0, return index | 8 × 2 | 31,876.9 | 643.6 | 49.53× faster |
| unique: axis=0, return counts | 8 × 2 | 38,265.8 | 657.1 | 58.23× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,364.0 | 872.7 | 58.86× faster |
| cross | 3 elements | 14,468.6 | 127.0 | 113.93× faster |
| 3D vector cross product | pre-existing rows | 14,573.9 | 126.7 | 115.03× faster |
| Array protocol: repr | 3 int64 elements | 19,534.5 | 102.7 | 190.21× faster |
| coplanar | 4 points | 19,664.0 | 68.9 | 285.40× faster |
| coplanar | 1,024 points | 1,107,370.3 | 1,703.3 | 650.13× faster |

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

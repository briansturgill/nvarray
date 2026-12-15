# nvarray full benchmark (x86_64, linux)

**2026-12-15 13:00 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1911/1997**
Median nvarray vs NumPy: **2.49× faster** · Average nvarray vs NumPy: **4.49× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 780.8 | 2,883.5 | 3.69× slower |
| rint **NumPy wins** | 1,024 elements | 630.3 | 1,957.8 | 3.11× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 770.1 | 2,232.7 | 2.90× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 771.7 | 2,219.4 | 2.88× slower |
| floor **NumPy wins** | 1,024 elements | 600.8 | 1,656.6 | 2.76× slower |
| ceil **NumPy wins** | 1,024 elements | 597.4 | 1,642.9 | 2.75× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 761.7 | 2,035.7 | 2.67× slower |
| right shift **NumPy wins** | 1,024 elements | 728.0 | 1,720.7 | 2.36× slower |
| trunc **NumPy wins** | 1,024 elements | 639.5 | 1,440.3 | 2.25× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 786.1 | 1,720.0 | 2.19× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,519.0 | 3,288.8 | 2.17× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,218.4 | 12,418.2 | 2.00× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,832.4 | 12,541.4 | 1.60× slower |
| true divide **NumPy wins** | 1,024 elements | 928.0 | 1,443.8 | 1.56× slower |
| divide **NumPy wins** | 1,024 elements | 940.5 | 1,446.2 | 1.54× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,056.1 | 6,015.3 | 1.48× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,933.0 | 2,838.0 | 1.47× slower |
| around **NumPy wins** | 1,024 elements | 1,352.5 | 1,958.1 | 1.45× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,206.9 | 8,826.5 | 1.42× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 833.5 | 1,172.2 | 1.41× slower |
| count nonzero **NumPy wins** | 1,024 elements | 785.9 | 1,104.8 | 1.41× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,271.0 | 12,879.4 | 1.39× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 839.2 | 1,162.7 | 1.39× slower |
| round **NumPy wins** | 1,024 elements | 1,413.8 | 1,890.5 | 1.34× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,686.5 | 2,241.5 | 1.33× slower |
| arctan **NumPy wins** | 1,024 elements | 6,218.0 | 8,038.3 | 1.29× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,656.9 | 4,585.1 | 1.25× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,057.5 | 7,557.0 | 1.25× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,008.0 | 7,470.5 | 1.24× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,681.6 | 4,574.1 | 1.24× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,140.9 | 14,927.4 | 1.23× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,923.4 | 10,902.2 | 1.22× slower |
| left shift **NumPy wins** | 1,024 elements | 662.6 | 798.7 | 1.21× slower |
| isfinite **NumPy wins** | 1,024 elements | 599.7 | 720.7 | 1.20× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,508.8 | 1,788.7 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,552.5 | 21,887.0 | 1.18× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,656.9 | 15,993.0 | 1.17× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,810.5 | 19,515.0 | 1.16× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,095.5 | 19,445.5 | 1.14× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,694.0 | 25,805.1 | 1.14× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 584.3 | 663.9 | 1.14× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 700.6 | 795.8 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,215.0 | 21,692.0 | 1.13× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 830.8 | 934.3 | 1.12× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,434.0 | 1,610.8 | 1.12× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 855.6 | 959.5 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,031.0 | 19,049.5 | 1.12× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 859.7 | 957.6 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,073.5 | 18,999.5 | 1.11× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,154.7 | 2,385.6 | 1.11× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 605.1 | 665.0 | 1.10× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 904.5 | 991.5 | 1.10× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 910.0 | 996.5 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,768.0 | 21,599.0 | 1.09× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 676.2 | 737.9 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,939.5 | 19,557.5 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,999.5 | 19,569.5 | 1.09× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,202.9 | 68,707.4 | 1.09× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,521.7 | 10,343.5 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,853.0 | 21,544.0 | 1.09× slower |
| vecdot **NumPy wins** | 1,024 elements | 856.5 | 925.1 | 1.08× slower |
| unique **NumPy wins** | 1,024 elements | 10,371.0 | 11,162.3 | 1.08× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,141.9 | 68,503.7 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.8 | 88.1 | 1.06× slower |
| logical not **NumPy wins** | 1,024 elements | 1,066.8 | 1,129.6 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.9 | 87.5 | 1.06× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,894.1 | 15,553.3 | 1.04× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 604.5 | 629.8 | 1.04× slower |
| remainder **NumPy wins** | 1,024 elements | 8,052.3 | 8,341.1 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,408.5 | 19,032.0 | 1.03× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 638.1 | 659.3 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,445.5 | 19,051.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 82.8 | 85.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 82.9 | 85.4 | 1.03× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,487.2 | 2,551.6 | 1.03× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,442.4 | 1,474.5 | 1.02× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 652.2 | 666.0 | 1.02× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 651.4 | 664.2 | 1.02× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 654.7 | 667.2 | 1.02× slower |
| integer operator.absolute **NumPy wins** | 1,024 elements, int64 | 615.5 | 622.5 | 1.01× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 622.4 | 629.2 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.8 | 47.3 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 658.5 | 663.8 | 1.01× slower |
| integer operator.not equal **NumPy wins** | 1,024 elements, int64 | 653.9 | 658.4 | 1.01× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,711.5 | 68,866.1 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.8 | 46.9 | 1.00× slower |
| mod | 1,024 elements | 8,418.2 | 8,333.9 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,038.9 | 24,691.5 | 1.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,643.3 | 68,587.7 | 1.02× faster |
| Output reuse: signbit | 512 × 3, float64 | 609.7 | 596.3 | 1.02× faster |
| integer operator.less | 1,024 elements, int64 | 680.6 | 659.9 | 1.03× faster |
| integer operator.greater | 1,024 elements, int64 | 680.4 | 658.3 | 1.03× faster |
| integer operator.greater equal | 1,024 elements, int64 | 685.9 | 660.1 | 1.04× faster |
| log | 1,024 elements | 6,085.0 | 5,833.6 | 1.04× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.1 | 133.3 | 1.04× faster |
| floor divide | 1,024 elements | 8,964.6 | 8,582.7 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,208.0 | 67,014.2 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,473.5 | 59,515.4 | 1.05× faster |
| Output reuse: log | 512 × 3, float64 | 8,855.3 | 8,426.3 | 1.05× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,080.5 | 1,025.5 | 1.05× faster |
| isinf | 1,024 elements | 583.9 | 553.9 | 1.05× faster |
| Output reuse: isnan | 512 × 3, float64 | 638.4 | 604.8 | 1.06× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 945.5 | 892.0 | 1.06× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,245.1 | 2,117.4 | 1.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,081.0 | 4,758.0 | 1.07× faster |
| integer operator.less equal | 1,024 elements, int64 | 710.5 | 663.1 | 1.07× faster |
| pow | 1,024 elements | 16,696.1 | 15,573.1 | 1.07× faster |
| power | 1,024 elements | 16,719.6 | 15,572.0 | 1.07× faster |
| Output reuse: greater equal | 512 × 3, float64 | 827.0 | 768.3 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,718.8 | 12,743.8 | 1.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,650.5 | 1,521.5 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,700.3 | 2,481.6 | 1.09× faster |
| Array method: tolist | 3 elements | 124.9 | 114.6 | 1.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,217.0 | 4,786.5 | 1.09× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 882.5 | 809.0 | 1.09× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,542.0 | 3,245.0 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 220.7 | 202.1 | 1.09× faster |
| pow | 3 elements | 411.9 | 375.7 | 1.10× faster |
| in-place mod | 1,024 elements | 9,061.0 | 8,251.5 | 1.10× faster |
| linalg.norm | 1,024 elements | 1,170.6 | 1,064.9 | 1.10× faster |
| power | 3 elements | 414.9 | 375.5 | 1.10× faster |
| integer mod | 1,024 elements, int64 | 8,440.5 | 7,638.4 | 1.11× faster |
| integer remainder | 1,024 elements, int64 | 8,448.3 | 7,636.3 | 1.11× faster |
| Output reuse: arctan | 8 × 3, float64 | 526.6 | 474.6 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 877.5 | 790.0 | 1.11× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,474.2 | 7,628.0 | 1.11× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,442.7 | 16,568.4 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 288.4 | 258.6 | 1.12× faster |
| add | 1,024 elements | 638.6 | 572.2 | 1.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,928.5 | 3,498.0 | 1.12× faster |
| Output reuse: square | 512 × 3, float64 | 774.6 | 689.4 | 1.12× faster |
| Array method: transpose | 3 elements | 240.5 | 212.9 | 1.13× faster |
| arctan2 | 1,024 elements | 16,648.6 | 14,730.1 | 1.13× faster |
| log1p | 1,024 elements | 8,387.8 | 7,406.5 | 1.13× faster |
| Array method: transpose | 1,024 elements | 239.6 | 211.0 | 1.14× faster |
| normalize | 1,024 elements | 2,766.5 | 2,433.2 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.5 | 119.9 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 135.9 | 119.1 | 1.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,602.0 | 3,156.0 | 1.14× faster |
| Output reuse: arcsin | 8 × 3, float64 | 534.5 | 468.1 | 1.14× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,387.1 | 2,090.0 | 1.14× faster |
| less equal | 1,024 elements | 528.0 | 461.4 | 1.14× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,097.0 | 2,695.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 140.3 | 122.0 | 1.15× faster |
| logical and | 1,024 elements | 1,598.6 | 1,389.8 | 1.15× faster |
| square | 1,024 elements | 639.0 | 555.2 | 1.15× faster |
| remainder | 3 elements | 390.2 | 337.3 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 140.1 | 121.1 | 1.16× faster |
| bincount | 1,024 elements | 1,308.0 | 1,129.2 | 1.16× faster |
| mod | 3 elements | 390.0 | 336.5 | 1.16× faster |
| not equal | 1,024 elements | 526.3 | 454.1 | 1.16× faster |
| exp | 1,024 elements | 5,992.2 | 5,159.2 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 174.9 | 149.5 | 1.17× faster |
| signbit | 1,024 elements | 538.3 | 458.5 | 1.17× faster |
| Output reuse: log | 8 × 3, float64 | 531.6 | 452.2 | 1.18× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 963.0 | 819.0 | 1.18× faster |
| maximum | 1,024 elements | 685.1 | 581.0 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 478.2 | 405.1 | 1.18× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,591.8 | 1,347.3 | 1.18× faster |
| less | 1,024 elements | 535.8 | 453.4 | 1.18× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,307.4 | 17,162.4 | 1.18× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,383.5 | 3,694.5 | 1.19× faster |
| divmod | 1,024 elements | 10,164.7 | 8,561.2 | 1.19× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,002.0 | 843.5 | 1.19× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,381.6 | 1,158.7 | 1.19× faster |
| interp | 1,024 elements | 7,279.6 | 6,096.0 | 1.19× faster |
| trunc | 3 elements | 373.0 | 311.1 | 1.20× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,852.3 | 10,715.6 | 1.20× faster |
| minimum | 1,024 elements | 688.7 | 573.5 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,741.0 | 3,110.5 | 1.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,770.0 | 4,789.5 | 1.20× faster |
| fmin.different | 1,024 elements | 701.6 | 582.0 | 1.21× faster |
| Output reuse: log1p | 8 × 3, float64 | 575.1 | 476.7 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,850.5 | 3,191.5 | 1.21× faster |
| operator.divmod | 1,024 elements | 10,175.3 | 8,405.8 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.6 | 88.8 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,147.4 | 8,370.1 | 1.21× faster |
| fmin | 1,024 elements | 773.3 | 637.3 | 1.21× faster |
| greater equal | 1,024 elements | 550.7 | 453.5 | 1.21× faster |
| Output reuse: degrees | 8 × 3, float64 | 416.2 | 342.6 | 1.21× faster |
| isnan | 1,024 elements | 560.8 | 461.2 | 1.22× faster |
| square | 3 elements | 373.0 | 305.6 | 1.22× faster |
| logical xor | 1,024 elements | 1,596.9 | 1,307.1 | 1.22× faster |
| Output reuse: trunc | 8 × 3, float64 | 396.2 | 324.1 | 1.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,831.0 | 4,766.0 | 1.22× faster |
| subtract | 1,024 elements | 628.8 | 512.2 | 1.23× faster |
| floor divide | 3 elements | 391.9 | 317.6 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,068.1 | 2,485.3 | 1.23× faster |
| take | 1,024 elements | 2,246.1 | 1,812.8 | 1.24× faster |
| log2 | 1,024 elements | 7,422.4 | 5,978.2 | 1.24× faster |
| fmax | 1,024 elements | 789.4 | 633.3 | 1.25× faster |
| Array method: astype | 1,024 elements | 813.1 | 650.8 | 1.25× faster |
| bitwise and | 1,024 elements | 677.4 | 541.7 | 1.25× faster |
| equal | 1,024 elements | 568.0 | 453.6 | 1.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,713.5 | 2,955.0 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,914.0 | 3,113.5 | 1.26× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,079.1 | 858.0 | 1.26× faster |
| greater | 1,024 elements | 577.5 | 457.7 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,824.6 | 52,084.4 | 1.26× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,789.0 | 46,299.5 | 1.27× faster |
| Output reuse: exp | 512 × 3, float64 | 8,669.6 | 6,825.8 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,553.4 | 9,860.9 | 1.27× faster |
| Output reuse: square | 8 × 3, float64 | 397.5 | 311.7 | 1.28× faster |
| Output reuse: exp | 8 × 3, float64 | 532.8 | 416.4 | 1.28× faster |
| Arguments: bincount weights | 512 elements | 1,043.7 | 814.5 | 1.28× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,845.3 | 8,459.8 | 1.28× faster |
| Output reuse: log2 | 8 × 3, float64 | 559.9 | 436.4 | 1.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,530.0 | 3,530.5 | 1.28× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 687.7 | 535.2 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,740.1 | 9,840.4 | 1.29× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,308.5 | 1,009.5 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,827.5 | 2,949.5 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,364.5 | 2,589.0 | 1.30× faster |
| Arguments: astype dtype | 8 × 3, float64 | 349.2 | 268.4 | 1.30× faster |
| integer true divide | 1,024 elements, int64 | 2,337.6 | 1,795.6 | 1.30× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,263.8 | 963.4 | 1.31× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,288.9 | 1,743.1 | 1.31× faster |
| Array method: reshape | 1,024 elements | 207.5 | 157.8 | 1.31× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,281.0 | 971.5 | 1.32× faster |
| integer divide | 1,024 elements, int64 | 2,370.6 | 1,797.7 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,888.5 | 2,942.0 | 1.32× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,184.2 | 895.8 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 155.6 | 117.6 | 1.32× faster |
| Output reuse: log10 | 8 × 3, float64 | 622.5 | 469.1 | 1.33× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,596.8 | 13,228.2 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,780.4 | 9,600.9 | 1.33× faster |
| Output reuse: expm1 | 8 × 3, float64 | 556.4 | 417.9 | 1.33× faster |
| random.randint | 1,024 elements | 11,605.8 | 8,681.0 | 1.34× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,358.0 | 1,015.1 | 1.34× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,592.0 | 2,680.0 | 1.34× faster |
| sqrt | 1,024 elements | 1,149.4 | 857.1 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.6 | 116.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,852.0 | 2,843.5 | 1.35× faster |
| Output reuse: isfinite | 512 × 3, float64 | 693.4 | 511.4 | 1.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,420.5 | 1,781.7 | 1.36× faster |
| Output reuse: sign | 512 × 3, float64 | 1,727.4 | 1,266.5 | 1.36× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 507.2 | 371.5 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,934.0 | 6,521.5 | 1.37× faster |
| Output reuse: divide | 512 × 3, float64 | 1,470.5 | 1,072.7 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,014.0 | 2,918.5 | 1.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,569.5 | 2,594.5 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,277.5 | 923.5 | 1.38× faster |
| Array method: ravel | 3 elements | 138.0 | 99.6 | 1.39× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,480.5 | 2,503.5 | 1.39× faster |
| Arguments: take clip | 8 × 3, float64 | 986.5 | 708.8 | 1.39× faster |
| Array method: ravel | 1,024 elements | 138.5 | 99.4 | 1.39× faster |
| multiply | 1,024 elements | 788.4 | 565.6 | 1.39× faster |
| squeeze | 1 × 3 | 282.5 | 202.5 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,887.5 | 6,366.0 | 1.40× faster |
| sign | 1,024 elements | 1,190.2 | 852.0 | 1.40× faster |
| expm1 | 1,024 elements | 7,460.8 | 5,323.6 | 1.40× faster |
| hypot | 1,024 elements | 9,087.5 | 6,470.5 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,000.5 | 2,135.5 | 1.41× faster |
| integer multiply | 1,024 elements, int64 | 746.9 | 531.1 | 1.41× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.5 | 2,753.0 | 1.41× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,179.6 | 837.2 | 1.41× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,050.3 | 743.2 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,507.0 | 3,184.0 | 1.42× faster |
| Array method: prod | 1,024 elements | 1,704.6 | 1,200.2 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,087.5 | 2,874.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,631.5 | 2,548.5 | 1.42× faster |
| operator.floordiv | 1,024 elements | 8,283.9 | 5,808.8 | 1.43× faster |
| frombuffer.writable | 1,024 elements | 238.7 | 167.3 | 1.43× faster |
| Output reuse: subtract | 512 × 3, float64 | 995.9 | 696.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,599.5 | 3,213.5 | 1.43× faster |
| random.seed | seed value | 1,394.0 | 973.1 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,490.0 | 1,037.0 | 1.44× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,176.2 | 816.2 | 1.44× faster |
| Output reuse: floor divide | 8 × 3, float64 | 848.1 | 587.4 | 1.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,972.0 | 4,823.5 | 1.45× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,911.5 | 4,767.0 | 1.45× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,177.7 | 3,570.8 | 1.45× faster |
| float64 | scalar 1,024 | 132.2 | 91.0 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 8,465.5 | 5,824.1 | 1.45× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,809.1 | 3,308.2 | 1.45× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,485.8 | 1,021.9 | 1.45× faster |
| repeat | 1,024 elements | 2,916.3 | 2,002.1 | 1.46× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,969.9 | 1,351.8 | 1.46× faster |
| integer minimum | 1,024 elements, int64 | 770.9 | 528.9 | 1.46× faster |
| float64 | scalar 3 | 132.0 | 90.5 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,280.0 | 2,931.5 | 1.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,006.5 | 6,159.0 | 1.46× faster |
| nonzero | 1,024 elements | 2,955.9 | 2,019.2 | 1.46× faster |
| Arguments: transpose axes | 512 × 3, float64 | 468.6 | 319.1 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,883.5 | 6,047.5 | 1.47× faster |
| integer maximum | 1,024 elements, int64 | 777.0 | 528.9 | 1.47× faster |
| Output reuse: power | 8 × 3, float64 | 1,055.4 | 718.1 | 1.47× faster |
| sqrt out | 512 elements | 787.7 | 535.7 | 1.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,131.0 | 15,035.0 | 1.47× faster |
| Array method: reshape | 3 elements | 207.3 | 140.7 | 1.47× faster |
| frombuffer.writable | 3 elements | 248.4 | 168.5 | 1.47× faster |
| log10 | 1,024 elements | 9,361.0 | 6,338.1 | 1.48× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,375.0 | 15,141.5 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,755.5 | 3,217.5 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,575.0 | 3,091.0 | 1.48× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,709.0 | 14,664.5 | 1.48× faster |
| fromiter | 1,024 elements | 19,989.1 | 13,501.3 | 1.48× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,587.1 | 7,819.6 | 1.48× faster |
| where | 1,024 elements | 1,675.5 | 1,130.2 | 1.48× faster |
| concatenate | 1,024 elements | 1,044.2 | 703.9 | 1.48× faster |
| iterable | 1,024 elements | 124.3 | 83.7 | 1.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,723.5 | 2,505.0 | 1.49× faster |
| Arguments: take wrap | 8 × 3, float64 | 997.6 | 670.2 | 1.49× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,659.0 | 3,125.0 | 1.49× faster |
| Output reuse: remainder | 8 × 3, float64 | 818.4 | 547.7 | 1.49× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,329.0 | 887.5 | 1.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,347.0 | 12,237.0 | 1.50× faster |
| Arguments: fromiter count | 512 Python integers | 10,354.5 | 6,903.2 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,082.0 | 2,051.0 | 1.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,247.0 | 14,803.5 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,933.5 | 14,581.0 | 1.50× faster |
| interp.periodic | 1,024 elements | 38,649.7 | 25,680.4 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,811.5 | 3,196.5 | 1.51× faster |
| atleast 1d | 3 elements | 244.2 | 162.2 | 1.51× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,737.4 | 2,481.5 | 1.51× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,246.5 | 825.5 | 1.51× faster |
| frombuffer | 3 elements | 249.2 | 165.0 | 1.51× faster |
| frombuffer | 1,024 elements | 250.3 | 165.7 | 1.51× faster |
| atleast 1d | 1,024 elements | 244.7 | 161.8 | 1.51× faster |
| iterable | 3 elements | 126.5 | 83.5 | 1.51× faster |
| zeros | 3 elements | 169.8 | 112.0 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,659.0 | 14,283.0 | 1.52× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,462.0 | 963.5 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,808.0 | 2,508.5 | 1.52× faster |
| integer subtract | 1,024 elements, int64 | 619.8 | 407.9 | 1.52× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 833.0 | 546.6 | 1.52× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,437.5 | 6,174.5 | 1.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,449.0 | 12,039.5 | 1.53× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,785.3 | 16,818.7 | 1.53× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,583.6 | 2,336.5 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,147.5 | 11,808.5 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,669.5 | 11,490.5 | 1.54× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,770.3 | 16,695.6 | 1.54× faster |
| integer operator.multiply | 1,024 elements, int64 | 810.4 | 524.8 | 1.54× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,303.6 | 3,427.4 | 1.55× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,660.3 | 8,821.2 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 467.0 | 301.2 | 1.55× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,956.5 | 12,224.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,472.5 | 949.5 | 1.55× faster |
| concatenate | 3 elements | 577.6 | 372.2 | 1.55× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,043.5 | 12,252.5 | 1.55× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,769.5 | 6,274.5 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,281.0 | 14,299.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,867.0 | 2,478.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,917.5 | 2,510.0 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 731.1 | 468.2 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,563.0 | 999.5 | 1.56× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 990.6 | 632.4 | 1.57× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,610.0 | 16,942.5 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,534.0 | 976.5 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,413.0 | 14,260.0 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,435.5 | 12,361.5 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,515.0 | 2,860.5 | 1.58× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,254.0 | 794.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,489.0 | 938.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,461.5 | 2,807.0 | 1.59× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 708.8 | 445.8 | 1.59× faster |
| flip | 1,024 elements | 414.8 | 260.8 | 1.59× faster |
| flatnonzero | 1,024 elements | 3,369.7 | 2,114.2 | 1.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,142.5 | 17,002.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,026.5 | 2,521.5 | 1.60× faster |
| flip | 3 elements | 415.3 | 259.5 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 386.1 | 241.2 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,667.0 | 12,275.5 | 1.60× faster |
| Output reuse: negative | 512 × 3, float64 | 716.4 | 446.9 | 1.60× faster |
| where(condition): 1d | 8 elements | 372.3 | 232.2 | 1.60× faster |
| Output reuse: abs | 512 × 3, float64 | 784.9 | 489.2 | 1.60× faster |
| Arguments: take clip | 512 × 3, float64 | 2,393.1 | 1,487.9 | 1.61× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,198.0 | 16,288.0 | 1.61× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,063.5 | 661.0 | 1.61× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,361.7 | 2,088.8 | 1.61× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,589.5 | 987.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,350.5 | 12,004.5 | 1.61× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 253.7 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,588.5 | 982.5 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,520.0 | 939.5 | 1.62× faster |
| Output reuse: invert | 512 × 3, int64 | 705.5 | 436.0 | 1.62× faster |
| nvarray | 3 elements | 169.9 | 104.5 | 1.63× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,254.0 | 769.5 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,303.0 | 11,815.5 | 1.63× faster |
| integer negative | 1,024 elements, int64 | 536.3 | 327.5 | 1.64× faster |
| empty | 3 elements | 167.7 | 102.3 | 1.64× faster |
| fromiter | 3 elements | 543.6 | 331.3 | 1.64× faster |
| arange | 1,024 elements | 669.1 | 407.2 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,573.0 | 956.5 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,391.5 | 845.0 | 1.65× faster |
| Output reuse: add | 512 × 3, float64 | 983.8 | 595.2 | 1.65× faster |
| integer operator.negative | 1,024 elements, int64 | 525.7 | 317.8 | 1.65× faster |
| integer add | 1,024 elements, int64 | 677.4 | 409.1 | 1.66× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,276.0 | 15,847.5 | 1.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,572.5 | 16,596.5 | 1.66× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,231.5 | 740.5 | 1.66× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,347.5 | 809.5 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,627.0 | 977.0 | 1.67× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,911.0 | 10,131.0 | 1.67× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,100.9 | 658.7 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,711.0 | 1,620.5 | 1.67× faster |
| Arguments: fromiter count | 8 Python integers | 717.1 | 427.9 | 1.68× faster |
| logical or | 1,024 elements | 1,601.0 | 953.6 | 1.68× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,569.5 | 934.0 | 1.68× faster |
| ndim | 1,024 elements | 179.3 | 106.5 | 1.68× faster |
| diagonal | 1 × 3 | 607.4 | 360.4 | 1.69× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,279.5 | 758.0 | 1.69× faster |
| ndim | 3 elements | 180.3 | 106.7 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,634.5 | 965.5 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,568.5 | 926.5 | 1.69× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,117.6 | 659.9 | 1.69× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 791.2 | 467.1 | 1.69× faster |
| diagonal | 32 × 32 | 612.1 | 359.1 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,889.5 | 2,863.0 | 1.71× faster |
| copysign | 3 elements | 396.6 | 232.2 | 1.71× faster |
| indices | 32 × 32 | 3,238.4 | 1,891.4 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,271.0 | 741.0 | 1.72× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,583.0 | 922.0 | 1.72× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,811.5 | 2,216.5 | 1.72× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,002.9 | 582.6 | 1.72× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 420.5 | 244.0 | 1.72× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,863.5 | 2,237.5 | 1.73× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,290.0 | 747.0 | 1.73× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 414.5 | 240.0 | 1.73× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,273.5 | 737.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,951.5 | 2,861.5 | 1.73× faster |
| copysign | 1,024 elements | 1,278.8 | 736.6 | 1.74× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,834.5 | 2,784.0 | 1.74× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,375.5 | 9,995.0 | 1.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,084.5 | 2,341.0 | 1.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,911.5 | 14,842.5 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,322.5 | 757.5 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,582.0 | 902.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 414.0 | 236.0 | 1.75× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,894.5 | 2,217.0 | 1.76× faster |
| zeros | 1,024 elements | 321.2 | 182.7 | 1.76× faster |
| in-place floor divide | 1,024 elements | 2,031.5 | 1,155.0 | 1.76× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,005.5 | 571.5 | 1.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,648.0 | 14,577.0 | 1.76× faster |
| Output reuse: take | 8 × 3, float64 | 1,491.1 | 847.3 | 1.76× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,287.5 | 730.5 | 1.76× faster |
| integer operator.add | 1,024 elements, int64 | 724.5 | 410.9 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,201.0 | 1,815.0 | 1.76× faster |
| empty like | 3 elements | 279.6 | 158.4 | 1.77× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,301.0 | 736.0 | 1.77× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 423.0 | 239.0 | 1.77× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,304.0 | 1,301.7 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,554.5 | 2,572.5 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,059.5 | 2,289.5 | 1.77× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,912.0 | 2,205.5 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,187.0 | 1,796.0 | 1.77× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,298.0 | 731.0 | 1.78× faster |
| add | 3 elements | 370.1 | 208.4 | 1.78× faster |
| integer operator.subtract | 1,024 elements, int64 | 715.5 | 402.8 | 1.78× faster |
| var | 1,024 elements | 10,785.4 | 6,065.1 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,137.0 | 639.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,815.0 | 4,951.5 | 1.78× faster |
| in-place power | 1,024 elements | 841.0 | 471.5 | 1.78× faster |
| subtract | 3 elements | 368.2 | 206.1 | 1.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,605.0 | 4,816.0 | 1.79× faster |
| multiply | 3 elements | 369.3 | 206.6 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,106.0 | 13,484.5 | 1.79× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,040.0 | 581.5 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,532.0 | 2,533.5 | 1.79× faster |
| negative | 1,024 elements | 537.9 | 300.1 | 1.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,432.0 | 4,703.0 | 1.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,873.0 | 14,423.0 | 1.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,607.0 | 14,271.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,778.0 | 2,105.5 | 1.79× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,072.5 | 2,268.5 | 1.80× faster |
| fabs | 3 elements | 360.6 | 200.8 | 1.80× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 442.9 | 246.6 | 1.80× faster |
| fmin | 3 elements | 427.3 | 237.7 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,369.0 | 761.5 | 1.80× faster |
| bincount | 3 elements | 349.1 | 194.1 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,353.5 | 752.5 | 1.80× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 417.5 | 232.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,353.0 | 751.5 | 1.80× faster |
| Arguments: tobytes order | 512 × 3, float64 | 933.9 | 517.9 | 1.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,000.0 | 13,303.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,324.5 | 734.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,311.5 | 726.5 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,649.5 | 913.0 | 1.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,407.0 | 777.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,122.5 | 5,033.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,037.5 | 2,771.5 | 1.82× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,109.5 | 2,260.5 | 1.82× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,096.5 | 603.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,063.0 | 2,783.0 | 1.82× faster |
| size | 3 elements | 220.4 | 121.1 | 1.82× faster |
| Output reuse: arccos | 8 × 3, float64 | 539.0 | 296.1 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,381.0 | 758.5 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,335.5 | 733.5 | 1.82× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,123.5 | 2,264.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,271.0 | 10,580.5 | 1.82× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 445.5 | 244.5 | 1.82× faster |
| array | 3 elements | 337.1 | 184.9 | 1.82× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,088.5 | 596.5 | 1.82× faster |
| size | 1,024 elements | 220.4 | 120.7 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,128.5 | 2,258.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,199.0 | 2,296.5 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,115.5 | 2,795.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,331.0 | 727.0 | 1.83× faster |
| invert | 1,024 elements | 552.3 | 301.6 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,199.0 | 2,292.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,597.5 | 2,509.5 | 1.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,060.0 | 2,759.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,097.5 | 2,234.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,165.0 | 2,268.0 | 1.84× faster |
| Array protocol: unpickle | 3 int64 elements | 2,908.0 | 1,582.4 | 1.84× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,218.0 | 1,206.5 | 1.84× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,978.0 | 11,950.0 | 1.84× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,402.4 | 762.4 | 1.84× faster |
| Output reuse: stack | 512 × 3, float64 | 7,199.8 | 3,913.6 | 1.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,898.5 | 12,986.0 | 1.84× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,663.0 | 903.5 | 1.84× faster |
| atleast 2d | 3 elements | 465.7 | 252.9 | 1.84× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,179.0 | 640.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,279.5 | 2,318.5 | 1.85× faster |
| atleast 2d | 1,024 elements | 466.7 | 252.5 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 444.5 | 240.0 | 1.85× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,961.0 | 2,137.5 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,882.0 | 1,554.5 | 1.85× faster |
| operator.xor | 1,024 elements | 657.6 | 354.6 | 1.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,913.0 | 3,725.0 | 1.86× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.9 | 203.6 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,217.0 | 2,270.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,835.5 | 2,602.5 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,525.0 | 9,952.5 | 1.86× faster |
| bitwise xor | 1,024 elements | 679.9 | 365.2 | 1.86× faster |
| column stack | 1,024 elements | 2,685.0 | 1,441.6 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,013.0 | 543.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,482.5 | 10,437.5 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,731.0 | 3,603.0 | 1.87× faster |
| bitwise or | 1,024 elements | 687.7 | 366.8 | 1.87× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,828.0 | 974.5 | 1.88× faster |
| empty | 1,024 elements | 217.7 | 115.8 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,431.0 | 2,356.5 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,785.0 | 2,544.5 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,415.5 | 751.5 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,305.5 | 693.0 | 1.88× faster |
| bitwise invert | 1,024 elements | 568.6 | 301.8 | 1.88× faster |
| bitwise not | 1,024 elements | 567.1 | 300.9 | 1.88× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,274.5 | 675.5 | 1.89× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,153.0 | 611.0 | 1.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,982.0 | 2,110.0 | 1.89× faster |
| Array method: copy | 3 elements | 241.8 | 128.1 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,246.5 | 12,844.0 | 1.89× faster |
| log1p | 3 elements | 385.8 | 204.3 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,436.7 | 760.6 | 1.89× faster |
| arctan | 3 elements | 375.0 | 198.5 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,434.0 | 759.0 | 1.89× faster |
| Array method: all | 1,024 elements | 1,295.7 | 685.2 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,491.5 | 2,372.5 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,062.0 | 1,616.5 | 1.89× faster |
| Array method: flatten | 3 elements | 246.9 | 130.2 | 1.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,702.5 | 2,478.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,147.5 | 604.5 | 1.90× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,096.5 | 577.5 | 1.90× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,972.0 | 2,618.5 | 1.90× faster |
| log2 | 3 elements | 383.4 | 201.8 | 1.90× faster |
| sinh | 1,024 elements | 14,410.6 | 7,580.1 | 1.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,555.5 | 3,448.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,927.0 | 3,116.5 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,453.5 | 764.0 | 1.90× faster |
| Output reuse: clip | 512 × 3, float64 | 2,691.8 | 1,414.7 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,013.5 | 2,634.5 | 1.90× faster |
| log | 3 elements | 371.9 | 195.3 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,395.5 | 731.5 | 1.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,844.0 | 2,014.5 | 1.91× faster |
| Output reuse: radians | 8 × 3, float64 | 415.9 | 217.7 | 1.91× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,848.5 | 2,537.5 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,968.0 | 9,916.0 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,288.5 | 2,241.5 | 1.91× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,313.6 | 1,731.4 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,701.5 | 2,456.5 | 1.91× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,368.0 | 714.5 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,104.5 | 2,666.0 | 1.91× faster |
| fmax | 3 elements | 454.3 | 237.1 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,214.5 | 1,155.5 | 1.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,158.5 | 2,690.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,893.0 | 2,551.0 | 1.92× faster |
| integer operator.invert | 1,024 elements, int64 | 562.0 | 293.0 | 1.92× faster |
| Arguments: bincount weights | 8 elements | 530.5 | 276.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,762.0 | 2,478.5 | 1.92× faster |
| arcsin | 3 elements | 373.7 | 194.5 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,469.0 | 2,846.0 | 1.92× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,311.0 | 682.0 | 1.92× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,704.0 | 2,446.9 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,431.0 | 2,303.0 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 458.6 | 238.3 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,376.0 | 2,793.5 | 1.92× faster |
| var | 3 elements | 8,899.0 | 4,624.1 | 1.92× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 574.5 | 1.93× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,959.0 | 3,092.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,830.0 | 1,466.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,961.5 | 4,641.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,831.0 | 2,501.5 | 1.93× faster |
| exp | 3 elements | 374.1 | 193.5 | 1.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,706.0 | 2,946.5 | 1.94× faster |
| abs | 1,024 elements | 576.1 | 297.1 | 1.94× faster |
| expm1 | 3 elements | 398.9 | 205.6 | 1.94× faster |
| log10 | 3 elements | 382.7 | 197.2 | 1.94× faster |
| rint | 3 elements | 358.8 | 184.7 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,184.5 | 1,638.5 | 1.94× faster |
| nvarray | 1,024 elements | 325.4 | 167.2 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 287.3 | 147.6 | 1.95× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,969.5 | 2,553.0 | 1.95× faster |
| fmin.different | 3 elements | 387.6 | 199.1 | 1.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,018.5 | 4,631.5 | 1.95× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,324.0 | 679.5 | 1.95× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,733.5 | 2,940.5 | 1.95× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,124.5 | 576.0 | 1.95× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 22,101.5 | 11,317.5 | 1.95× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,388.0 | 10,947.5 | 1.95× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,409.9 | 14,011.4 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,505.0 | 2,301.0 | 1.96× faster |
| 3D vector subtraction | pre-existing rows | 396.7 | 202.4 | 1.96× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,384.0 | 705.5 | 1.96× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,793.5 | 1,423.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,471.0 | 2,277.0 | 1.96× faster |
| 3D vector addition | pre-existing rows | 399.6 | 203.1 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,505.5 | 2,797.0 | 1.97× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,088.3 | 1,060.5 | 1.97× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.5 | 557.5 | 1.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,355.5 | 687.5 | 1.97× faster |
| 2D vector addition | pre-existing rows | 399.0 | 202.3 | 1.97× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,210.5 | 613.5 | 1.97× faster |
| degrees | 3 elements | 329.1 | 166.7 | 1.97× faster |
| where(condition): 1d | 512 elements | 1,456.8 | 737.5 | 1.98× faster |
| Output reuse: divide | 8 × 3, float64 | 644.0 | 326.0 | 1.98× faster |
| logical xor | 3 elements | 378.5 | 191.6 | 1.98× faster |
| rad2deg | 3 elements | 327.8 | 165.8 | 1.98× faster |
| where(condition): 2d | 8 × 2 | 664.0 | 335.7 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.3 | 201.8 | 1.98× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,956.0 | 988.0 | 1.98× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.0 | 563.0 | 1.98× faster |
| Array method: max | 1,024 elements | 807.8 | 407.5 | 1.98× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,716.5 | 864.0 | 1.99× faster |
| 2D vector subtraction | pre-existing rows | 396.3 | 199.4 | 1.99× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,114.4 | 10,616.8 | 1.99× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 565.5 | 1.99× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,222.5 | 2,122.5 | 1.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,337.0 | 671.5 | 1.99× faster |
| Output reuse: rint | 8 × 3, float64 | 403.0 | 202.4 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,345.0 | 1,679.5 | 1.99× faster |
| true divide | 3 elements | 357.7 | 179.5 | 1.99× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,551.0 | 10,789.5 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,334.5 | 1,668.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,373.0 | 11,191.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,491.0 | 4,745.5 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,374.0 | 687.0 | 2.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 400.5 | 200.1 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,353.5 | 676.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,132.5 | 565.5 | 2.00× faster |
| divide | 3 elements | 358.1 | 178.8 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,159.5 | 1,576.5 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,222.0 | 11,087.5 | 2.00× faster |
| Array method: min | 1,024 elements | 804.7 | 400.8 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,858.0 | 1,423.0 | 2.01× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,140.5 | 2,558.5 | 2.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,734.0 | 863.0 | 2.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,111.5 | 1,548.0 | 2.01× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,012.0 | 2,491.5 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,786.5 | 887.5 | 2.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,582.5 | 4,760.0 | 2.01× faster |
| absolute | 1,024 elements | 597.8 | 296.8 | 2.01× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.0 | 552.5 | 2.01× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 552.0 | 2.01× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,264.0 | 2,116.0 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,499.5 | 2,230.0 | 2.02× faster |
| logical or | 3 elements | 381.7 | 189.1 | 2.02× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,315.5 | 651.5 | 2.02× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,140.0 | 564.5 | 2.02× faster |
| deg2rad | 3 elements | 329.0 | 162.9 | 2.02× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 547.0 | 2.02× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,480.5 | 2,708.5 | 2.02× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,684.6 | 5,766.5 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,119.0 | 1,537.5 | 2.03× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,049.5 | 517.0 | 2.03× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,764.5 | 1,360.0 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,299.0 | 639.0 | 2.03× faster |
| radians | 3 elements | 329.3 | 161.9 | 2.03× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,369.0 | 1,655.5 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,233.5 | 11,403.5 | 2.04× faster |
| prod | 1,024 elements | 2,339.1 | 1,145.9 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,672.0 | 2,285.0 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,187.0 | 580.5 | 2.04× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 736.1 | 359.9 | 2.05× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,512.1 | 2,694.7 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,257.5 | 2,569.5 | 2.05× faster |
| Output reuse: ceil | 8 × 3, float64 | 397.2 | 193.9 | 2.05× faster |
| signbit | 3 elements | 367.4 | 179.2 | 2.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,154.5 | 3,485.5 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,310.0 | 11,349.0 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,840.0 | 895.5 | 2.05× faster |
| Array method: astype | 3 elements | 308.9 | 150.3 | 2.06× faster |
| Output reuse: floor | 8 × 3, float64 | 400.6 | 194.9 | 2.06× faster |
| Output reuse: add | 8 × 3, float64 | 656.1 | 318.8 | 2.06× faster |
| sinh | 3 elements | 416.6 | 202.4 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,310.5 | 2,577.0 | 2.06× faster |
| array split | 1,024 elements | 5,746.0 | 2,787.9 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,771.0 | 11,032.5 | 2.06× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 750.9 | 363.6 | 2.07× faster |
| arcsinh | 3 elements | 403.2 | 195.2 | 2.07× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,024.7 | 1,947.6 | 2.07× faster |
| empty like | 1,024 elements | 323.4 | 156.4 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,716.0 | 10,976.0 | 2.07× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,162.5 | 561.5 | 2.07× faster |
| integer less | 3 elements, int64 | 366.4 | 176.9 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,455.0 | 1,667.5 | 2.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 789.4 | 380.9 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,604.0 | 2,219.5 | 2.07× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,571.4 | 2,682.4 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,044.0 | 1,465.5 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,137.5 | 1,509.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,438.0 | 1,653.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,462.5 | 1,664.5 | 2.08× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,944.0 | 934.5 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,246.5 | 599.0 | 2.08× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 756.8 | 363.3 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,715.0 | 822.0 | 2.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 783.5 | 375.5 | 2.09× faster |
| Output reuse: subtract | 8 × 3, float64 | 657.3 | 314.8 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,855.5 | 888.5 | 2.09× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,482.5 | 1,666.5 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,585.5 | 1,715.5 | 2.09× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.0 | 543.0 | 2.09× faster |
| arctan2 | 3 elements | 403.1 | 192.7 | 2.09× faster |
| arange | 3 elements | 354.8 | 169.4 | 2.09× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,132.9 | 1,970.8 | 2.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,769.5 | 3,704.5 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,113.5 | 1,481.5 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,888.0 | 1,374.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,881.5 | 2,798.0 | 2.10× faster |
| cumprod | 1,024 elements | 5,344.8 | 2,540.8 | 2.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,929.5 | 2,812.5 | 2.11× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,032.5 | 489.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,610.5 | 3,597.5 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,228.0 | 579.5 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.0 | 535.5 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,771.5 | 1,778.5 | 2.12× faster |
| Output reuse: multiply | 8 × 3, float64 | 662.7 | 312.3 | 2.12× faster |
| isnan | 3 elements | 376.8 | 177.3 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,362.0 | 10,519.5 | 2.13× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,380.5 | 648.5 | 2.13× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,427.6 | 669.9 | 2.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,728.0 | 3,157.0 | 2.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,463.0 | 5,843.5 | 2.13× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,327.5 | 1,560.0 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 385.1 | 180.4 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,611.0 | 2,160.0 | 2.13× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.5 | 521.0 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,560.5 | 10,555.5 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,214.5 | 1,971.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,739.5 | 3,151.5 | 2.14× faster |
| Arguments: interp period | 512 elements | 16,981.2 | 7,939.8 | 2.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,379.5 | 644.5 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,940.5 | 1,371.5 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,601.0 | 2,141.0 | 2.15× faster |
| Array method: flatten | 1,024 elements | 403.0 | 187.5 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,794.5 | 2,224.5 | 2.16× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,139.4 | 1,456.4 | 2.16× faster |
| operator.divmod | 3 elements | 1,011.1 | 468.9 | 2.16× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,299.5 | 602.5 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,881.0 | 1,799.0 | 2.16× faster |
| isinf | 3 elements | 378.2 | 175.2 | 2.16× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,503.5 | 2,084.5 | 2.16× faster |
| copy | 3 elements | 426.1 | 197.0 | 2.16× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,538.1 | 5,795.4 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,817.5 | 2,226.0 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 698.5 | 322.5 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,226.0 | 566.0 | 2.17× faster |
| isfinite | 3 elements | 381.6 | 176.1 | 2.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,390.0 | 640.5 | 2.17× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 790.3 | 364.1 | 2.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,374.5 | 633.0 | 2.17× faster |
| Array method: copy | 1,024 elements | 401.4 | 184.3 | 2.18× faster |
| arcsinh | 1,024 elements | 17,007.6 | 7,802.5 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,404.5 | 1,560.5 | 2.18× faster |
| right shift | 3 elements | 362.8 | 166.2 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,254.0 | 1,489.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,123.0 | 1,428.5 | 2.19× faster |
| split | 1,024 elements | 6,219.4 | 2,844.8 | 2.19× faster |
| integer mod | 3 elements, int64 | 389.1 | 177.6 | 2.19× faster |
| integer remainder | 3 elements, int64 | 388.8 | 177.4 | 2.19× faster |
| argmax | 1,024 elements | 1,149.4 | 524.4 | 2.19× faster |
| integer divmod | 3 elements, int64 | 984.2 | 448.9 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,862.0 | 2,211.5 | 2.20× faster |
| Output reuse: right shift | 8 × 3, int64 | 749.2 | 340.7 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,198.5 | 545.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 795.0 | 361.5 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,743.5 | 1,701.5 | 2.20× faster |
| tan | 3 elements | 343.9 | 156.3 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,702.0 | 772.0 | 2.20× faster |
| integer pow | 3 elements, int64 | 364.9 | 165.5 | 2.20× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,945.0 | 2,242.0 | 2.21× faster |
| integer power | 3 elements, int64 | 365.5 | 165.7 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,623.0 | 2,095.5 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,219.0 | 1,458.5 | 2.21× faster |
| bitwise xor | 3 elements | 364.3 | 164.8 | 2.21× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.5 | 505.5 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,242.0 | 561.5 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,340.5 | 606.0 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,890.0 | 3,113.0 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 402.5 | 181.7 | 2.22× faster |
| searchsorted | 1,024 elements | 13,631.6 | 6,148.3 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,178.5 | 531.5 | 2.22× faster |
| bitwise or | 3 elements | 364.1 | 164.2 | 2.22× faster |
| integer less equal | 3 elements, int64 | 366.1 | 165.1 | 2.22× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,134.5 | 1,412.0 | 2.22× faster |
| bitwise and | 3 elements | 364.3 | 164.1 | 2.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,661.0 | 2,099.5 | 2.22× faster |
| integer not equal | 3 elements, int64 | 365.5 | 164.4 | 2.22× faster |
| integer greater equal | 3 elements, int64 | 367.9 | 165.4 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 718.0 | 322.5 | 2.23× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,654.0 | 2,090.0 | 2.23× faster |
| array equiv | 1,024 elements | 1,897.7 | 851.9 | 2.23× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,138.5 | 511.0 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 833.0 | 373.5 | 2.23× faster |
| cos | 3 elements | 342.9 | 153.6 | 2.23× faster |
| arccos | 3 elements | 334.0 | 149.6 | 2.23× faster |
| left shift | 3 elements | 368.4 | 164.8 | 2.24× faster |
| Output reuse: sign | 8 × 3, float64 | 416.8 | 186.1 | 2.24× faster |
| isneginf | 1,024 elements | 1,724.2 | 769.3 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,182.5 | 527.5 | 2.24× faster |
| hypot | 3 elements | 376.5 | 167.9 | 2.24× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,237.0 | 551.5 | 2.24× faster |
| less equal | 3 elements | 377.4 | 167.9 | 2.25× faster |
| integer equal | 3 elements, int64 | 371.8 | 165.3 | 2.25× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,873.5 | 11,057.0 | 2.25× faster |
| Output reuse: sqrt | 8 × 3, float64 | 383.7 | 170.4 | 2.25× faster |
| not equal | 3 elements | 377.2 | 167.4 | 2.25× faster |
| sin | 3 elements | 341.7 | 151.6 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,835.0 | 1,701.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 845.5 | 375.0 | 2.25× faster |
| Output reuse: signbit | 8 × 3, float64 | 389.4 | 172.7 | 2.25× faster |
| Output reuse: left shift | 8 × 3, int64 | 742.2 | 329.0 | 2.26× faster |
| integer greater | 3 elements, int64 | 367.5 | 162.8 | 2.26× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,194.0 | 970.0 | 2.26× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,944.5 | 2,183.0 | 2.27× faster |
| unique: return counts | 512 elements | 12,425.1 | 5,484.8 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 717.5 | 316.5 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 842.5 | 371.5 | 2.27× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,424.2 | 628.0 | 2.27× faster |
| equal | 3 elements | 379.7 | 167.2 | 2.27× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,135.5 | 500.0 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 874.5 | 385.0 | 2.27× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 979.0 | 431.0 | 2.27× faster |
| greater equal | 3 elements | 378.5 | 166.4 | 2.27× faster |
| transpose | 16 × 64 | 360.6 | 158.4 | 2.28× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,207.5 | 530.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,085.5 | 8,372.0 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 807.0 | 353.5 | 2.28× faster |
| less | 3 elements | 379.6 | 166.2 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,903.5 | 2,146.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,906.0 | 2,147.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,810.0 | 1,665.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,309.0 | 572.0 | 2.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,693.5 | 1,176.5 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,138.0 | 497.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,134.5 | 495.0 | 2.29× faster |
| sin out | 8 elements | 442.5 | 192.9 | 2.29× faster |
| floor | 3 elements | 339.2 | 147.8 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,017.0 | 2,185.5 | 2.30× faster |
| Output reuse: isinf | 8 × 3, float64 | 402.4 | 175.2 | 2.30× faster |
| Output reuse: tan | 8 × 3, float64 | 557.5 | 242.7 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,062.0 | 2,203.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,786.0 | 1,212.0 | 2.30× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 665.5 | 289.5 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 814.0 | 354.0 | 2.30× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,261.5 | 548.5 | 2.30× faster |
| Output reuse: isnan | 8 × 3, float64 | 403.4 | 175.1 | 2.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,166.0 | 506.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,623.5 | 8,073.0 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 845.0 | 366.0 | 2.31× faster |
| array split | 3 elements | 5,080.3 | 2,199.3 | 2.31× faster |
| ceil | 3 elements | 339.1 | 146.7 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,024.5 | 2,173.5 | 2.31× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,861.0 | 2,101.5 | 2.31× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,251.5 | 10,912.5 | 2.31× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,171.0 | 506.0 | 2.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,770.5 | 1,195.0 | 2.32× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,306.5 | 563.5 | 2.32× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,395.0 | 601.0 | 2.32× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,377.5 | 592.0 | 2.33× faster |
| integer power | 1,024 elements, int64 | 2,412.8 | 1,036.9 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 385.9 | 165.8 | 2.33× faster |
| sqrt out | 8 elements | 380.5 | 163.4 | 2.33× faster |
| integer pow | 1,024 elements, int64 | 2,369.7 | 1,014.3 | 2.34× faster |
| Output reuse: invert | 8 × 3, int64 | 387.6 | 165.8 | 2.34× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,996.0 | 2,135.5 | 2.34× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,259.0 | 538.0 | 2.34× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,347.0 | 575.0 | 2.34× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,296.5 | 553.0 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,510.0 | 11,303.8 | 2.35× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,307.5 | 557.5 | 2.35× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,145.0 | 7,309.0 | 2.35× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,017.0 | 433.5 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,715.0 | 1,154.5 | 2.35× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 649.5 | 276.0 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 646.0 | 274.5 | 2.35× faster |
| Output reuse: abs | 8 × 3, float64 | 400.8 | 170.3 | 2.35× faster |
| Output reuse: positive | 8 × 3, float64 | 395.7 | 168.1 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,389.5 | 8,230.0 | 2.36× faster |
| 2D vector component-wise division | pre-existing rows | 385.4 | 163.4 | 2.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,766.5 | 1,172.5 | 2.36× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.0 | 555.5 | 2.36× faster |
| greater | 3 elements | 392.4 | 166.2 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 637.5 | 270.0 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 797.0 | 337.0 | 2.36× faster |
| array equal | 1,024 elements | 1,662.7 | 702.9 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,225.5 | 518.0 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,758.5 | 7,925.0 | 2.37× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,846.0 | 2,046.5 | 2.37× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 672.5 | 284.0 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,876.0 | 792.0 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,524.0 | 11,192.0 | 2.37× faster |
| Array protocol: pickle | 3 int64 elements | 4,191.7 | 1,766.5 | 2.37× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,294.0 | 545.0 | 2.37× faster |
| integer add | 3 elements, int64 | 362.8 | 152.8 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,354.0 | 570.0 | 2.38× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 547.0 | 2.38× faster |
| maximum | 3 elements | 381.7 | 160.6 | 2.38× faster |
| operator.floordiv | 3 elements | 414.0 | 174.1 | 2.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 760.5 | 319.5 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 852.5 | 357.5 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,263.0 | 529.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,519.0 | 11,101.0 | 2.39× faster |
| minimum | 3 elements | 382.7 | 160.2 | 2.39× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,373.0 | 574.5 | 2.39× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,256.2 | 525.6 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,881.5 | 10,818.0 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,875.5 | 1,201.5 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 754.0 | 315.0 | 2.39× faster |
| transpose | 1 × 3 | 360.8 | 150.7 | 2.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,008.0 | 7,516.0 | 2.40× faster |
| Output reuse: cos | 8 × 3, float64 | 531.9 | 221.9 | 2.40× faster |
| diff | 1,024 elements | 2,431.7 | 1,014.2 | 2.40× faster |
| integer operator.power | 1,024 elements, int64 | 2,377.2 | 991.1 | 2.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,457.5 | 607.5 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,142.5 | 2,143.0 | 2.40× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,373.5 | 1,405.3 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,507.0 | 2,294.0 | 2.40× faster |
| logical and | 3 elements | 381.2 | 158.6 | 2.40× faster |
| squared distance | 1,024 elements | 1,704.0 | 708.9 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,472.5 | 2,274.0 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 865.5 | 359.5 | 2.41× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,395.5 | 579.5 | 2.41× faster |
| vstack | 1,024 elements | 2,336.6 | 969.9 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,284.5 | 532.5 | 2.41× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.5 | 590.5 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,896.5 | 7,412.5 | 2.41× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 771.5 | 319.5 | 2.41× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,596.0 | 7,286.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,873.0 | 10,710.5 | 2.42× faster |
| integer subtract | 3 elements, int64 | 365.7 | 151.3 | 2.42× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,295.0 | 949.2 | 2.42× faster |
| shape | 1,024 elements | 202.7 | 83.8 | 2.42× faster |
| result type | 1,024 elements | 183.6 | 75.7 | 2.43× faster |
| split | 3 elements | 5,594.9 | 2,305.1 | 2.43× faster |
| result type | 3 elements | 183.5 | 75.5 | 2.43× faster |
| Output reuse: fabs | 8 × 3, float64 | 409.7 | 168.5 | 2.43× faster |
| integer operator.remainder | 3 elements, int64 | 410.7 | 168.9 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,472.5 | 2,249.0 | 2.43× faster |
| integer multiply | 3 elements, int64 | 371.2 | 152.5 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,287.5 | 528.5 | 2.44× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,365.5 | 560.5 | 2.44× faster |
| shape | 3 elements | 203.0 | 83.3 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,321.0 | 542.0 | 2.44× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 553.0 | 226.8 | 2.44× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,384.0 | 567.5 | 2.44× faster |
| Output reuse: vecdot | 8 × 3, float64 | 943.4 | 386.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,848.5 | 1,163.5 | 2.45× faster |
| Output reuse: negative | 8 × 3, float64 | 417.4 | 170.4 | 2.45× faster |
| integer operator.power | 3 elements, int64 | 385.6 | 157.4 | 2.45× faster |
| integer negative | 3 elements, int64 | 333.7 | 136.2 | 2.45× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,323.5 | 540.0 | 2.45× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 891.7 | 363.7 | 2.45× faster |
| nonzero | 3 elements | 518.7 | 211.5 | 2.45× faster |
| Output reuse: take | 512 × 3, float64 | 3,483.7 | 1,418.9 | 2.46× faster |
| invert | 3 elements | 330.3 | 134.5 | 2.46× faster |
| bitwise not | 3 elements | 330.6 | 134.6 | 2.46× faster |
| copy | 1,024 elements | 636.8 | 259.2 | 2.46× faster |
| divmod | 3 elements | 938.1 | 381.7 | 2.46× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,394.5 | 567.0 | 2.46× faster |
| Output reuse: tan | 512 × 3, float64 | 11,316.1 | 4,595.4 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,343.5 | 545.0 | 2.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,294.5 | 525.0 | 2.47× faster |
| matmul | 1,024 elements | 836.1 | 338.7 | 2.47× faster |
| interp.unordered | 3 elements | 774.7 | 313.6 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,527.5 | 2,236.0 | 2.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,344.5 | 543.5 | 2.47× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,360.0 | 549.5 | 2.47× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 585.5 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,251.5 | 505.0 | 2.48× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 660.5 | 266.0 | 2.48× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,620.5 | 2,263.5 | 2.48× faster |
| isscalar | 3 elements | 675.2 | 271.9 | 2.48× faster |
| integer operator.not equal | 3 elements, int64 | 394.2 | 158.7 | 2.48× faster |
| operator.right shift | 3 elements | 393.1 | 158.2 | 2.48× faster |
| Output reuse: sin | 8 × 3, float64 | 553.5 | 222.7 | 2.49× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,798.0 | 1,528.0 | 2.49× faster |
| isscalar | 1,024 elements | 676.0 | 271.7 | 2.49× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,255.0 | 504.0 | 2.49× faster |
| Arguments: tobytes order | 8 × 3, float64 | 370.2 | 148.5 | 2.49× faster |
| integer positive | 3 elements, int64 | 328.9 | 131.9 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,066.0 | 427.5 | 2.49× faster |
| reshape | 1,024 elements | 624.3 | 249.8 | 2.50× faster |
| bitwise invert | 3 elements | 336.1 | 134.4 | 2.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,657.3 | 1,062.4 | 2.50× faster |
| integer operator.equal | 3 elements, int64 | 396.2 | 158.3 | 2.50× faster |
| operator.xor | 3 elements | 395.1 | 157.7 | 2.51× faster |
| integer operator.greater equal | 3 elements, int64 | 394.9 | 157.6 | 2.51× faster |
| integer operator.less equal | 3 elements, int64 | 398.2 | 158.8 | 2.51× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,775.0 | 7,478.0 | 2.51× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.5 | 157.1 | 2.51× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,776.5 | 11,430.5 | 2.52× faster |
| Output reuse: hypot | 8 × 3, float64 | 828.8 | 329.1 | 2.52× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,430.5 | 568.0 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,391.0 | 552.0 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 648.0 | 257.0 | 2.52× faster |
| integer abs | 3 elements, int64 | 330.1 | 130.9 | 2.52× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,864.0 | 1,531.5 | 2.52× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,516.6 | 997.1 | 2.52× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,334.5 | 527.0 | 2.53× faster |
| operator.left shift | 3 elements | 398.1 | 157.1 | 2.53× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,895.5 | 1,141.5 | 2.54× faster |
| unravel index | 3 elements | 792.8 | 312.5 | 2.54× faster |
| interp | 3 elements | 777.5 | 306.4 | 2.54× faster |
| integer absolute | 3 elements, int64 | 332.2 | 130.9 | 2.54× faster |
| positive | 3 elements | 335.0 | 132.0 | 2.54× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 789.0 | 310.5 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,685.5 | 9,321.0 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,791.5 | 9,739.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,574.0 | 1,795.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,641.5 | 1,819.5 | 2.55× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,393.5 | 545.5 | 2.55× faster |
| integer operator.less | 3 elements, int64 | 404.3 | 158.2 | 2.56× faster |
| sign | 3 elements | 342.3 | 133.7 | 2.56× faster |
| linspace: dtype=int64 | 512 samples | 7,169.6 | 2,799.0 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,377.0 | 537.5 | 2.56× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,240.5 | 1,654.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,197.0 | 9,816.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,248.5 | 2,038.5 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,061.5 | 9,337.5 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,395.5 | 541.5 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,305.5 | 1,669.0 | 2.58× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,153.0 | 833.8 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,445.5 | 559.5 | 2.58× faster |
| integer maximum | 3 elements, int64 | 372.1 | 144.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,412.5 | 2,093.0 | 2.59× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,358.0 | 1,684.5 | 2.59× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,408.0 | 10,201.0 | 2.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,867.5 | 7,668.5 | 2.59× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,765.0 | 7,235.5 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,516.5 | 2,119.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,195.5 | 1,227.0 | 2.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 769.0 | 295.0 | 2.61× faster |
| integer minimum | 3 elements, int64 | 373.3 | 143.2 | 2.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,047.5 | 1,552.0 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,493.0 | 2,105.5 | 2.61× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,164.5 | 1,595.5 | 2.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,956.5 | 1,515.5 | 2.61× faster |
| integer operator.bitwise or | 3 elements, int64 | 409.9 | 157.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,082.5 | 1,180.0 | 2.61× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,413.5 | 10,092.8 | 2.62× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 692.5 | 264.0 | 2.62× faster |
| in-place right shift | 1,024 elements | 1,326.0 | 505.5 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,326.5 | 2,028.0 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,005.5 | 1,524.5 | 2.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,660.0 | 2,153.5 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,570.0 | 3,258.5 | 2.63× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,679.0 | 1,779.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,375.5 | 2,043.5 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,736.0 | 3,309.5 | 2.64× faster |
| logical not | 3 elements | 348.3 | 131.6 | 2.65× faster |
| round.decimals | 3 elements | 2,320.1 | 875.2 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,504.0 | 1,698.5 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,230.0 | 1,217.5 | 2.65× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,427.5 | 538.0 | 2.65× faster |
| dot | 1,024 elements | 629.6 | 236.9 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,278.5 | 481.0 | 2.66× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,670.5 | 2,132.5 | 2.66× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,501.5 | 1,688.5 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,635.5 | 2,112.5 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,280.5 | 1,604.5 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,372.0 | 512.5 | 2.68× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,460.0 | 1,663.5 | 2.68× faster |
| integer operator.greater | 3 elements, int64 | 424.6 | 158.3 | 2.68× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,218.0 | 1,199.5 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,489.0 | 1,670.5 | 2.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,346.5 | 1,615.5 | 2.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,628.5 | 2,089.0 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,652.5 | 1,723.0 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,532.5 | 1,678.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,728.5 | 1,378.5 | 2.70× faster |
| Output reuse: round | 8 × 3, float64 | 1,069.1 | 395.1 | 2.71× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 407.6 | 150.6 | 2.71× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,003.0 | 739.6 | 2.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,443.5 | 533.0 | 2.71× faster |
| integer operator.subtract | 3 elements, int64 | 396.9 | 146.5 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.5 | 1,391.5 | 2.71× faster |
| 3D vector absolute value | pre-existing rows | 343.0 | 126.5 | 2.71× faster |
| abs | 3 elements | 343.8 | 126.7 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,546.5 | 1,674.5 | 2.72× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,559.0 | 573.0 | 2.72× faster |
| sqrt | 3 elements | 327.4 | 120.3 | 2.72× faster |
| absolute | 3 elements | 343.8 | 126.3 | 2.72× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,455.5 | 534.5 | 2.72× faster |
| integer operator.add | 3 elements, int64 | 395.2 | 144.8 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,348.0 | 1,592.5 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,802.0 | 1,390.5 | 2.73× faster |
| 2D vector absolute value | pre-existing rows | 344.3 | 125.7 | 2.74× faster |
| fliplr | 1,024 elements | 342.5 | 124.9 | 2.74× faster |
| random.rand | 3 elements | 551.4 | 200.8 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,263.0 | 1,188.0 | 2.75× faster |
| count nonzero | 3 elements | 270.4 | 98.4 | 2.75× faster |
| integer operator.positive | 3 elements, int64 | 348.0 | 126.5 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,307.0 | 475.0 | 2.75× faster |
| integer operator.multiply | 3 elements, int64 | 400.9 | 145.4 | 2.76× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 713.0 | 258.5 | 2.76× faster |
| around.decimals | 3 elements | 2,338.9 | 845.8 | 2.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,335.5 | 1,566.0 | 2.77× faster |
| negative | 3 elements | 344.7 | 124.5 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,358.0 | 2,295.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,849.0 | 1,388.0 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,364.5 | 492.0 | 2.77× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,456.5 | 524.5 | 2.78× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,487.0 | 535.0 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,369.0 | 491.5 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,331.5 | 477.5 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,347.5 | 2,274.5 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,314.5 | 470.5 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,830.5 | 1,371.0 | 2.79× faster |
| reshape | 3 elements | 647.7 | 231.7 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,381.5 | 1,209.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,442.0 | 2,302.5 | 2.80× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,736.5 | 7,051.5 | 2.80× faster |
| fliplr | 3 elements | 343.9 | 122.8 | 2.80× faster |
| integer operator.invert | 3 elements, int64 | 349.8 | 124.9 | 2.80× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,312.5 | 1,539.5 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,451.5 | 1,231.5 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,479.5 | 2,308.5 | 2.81× faster |
| column stack | 3 elements | 1,591.8 | 567.1 | 2.81× faster |
| Arguments: index range | 512 × 3, float64 | 26,888.6 | 9,579.2 | 2.81× faster |
| tan | 1,024 elements | 8,126.3 | 2,892.2 | 2.81× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,520.5 | 540.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,421.0 | 1,214.5 | 2.82× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,428.0 | 506.5 | 2.82× faster |
| sort | 3 elements, non-monotonic | 795.2 | 281.6 | 2.82× faster |
| frombuffer.offset | 3 elements | 501.3 | 177.5 | 2.82× faster |
| 3D vector unary plus | pre-existing rows | 354.6 | 125.5 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,567.0 | 554.5 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,508.0 | 533.5 | 2.83× faster |
| integer operator.negative | 3 elements, int64 | 353.9 | 125.2 | 2.83× faster |
| 2D vector unary plus | pre-existing rows | 353.8 | 125.1 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,324.5 | 468.0 | 2.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,471.0 | 518.5 | 2.84× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,227.0 | 431.5 | 2.84× faster |
| frombuffer.offset | 1,024 elements | 504.5 | 177.2 | 2.85× faster |
| isposinf | 1,024 elements | 2,181.9 | 764.9 | 2.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,926.0 | 1,376.0 | 2.85× faster |
| squared length | 1,024 elements | 657.0 | 230.2 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,911.0 | 1,370.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,430.0 | 500.5 | 2.86× faster |
| diag | 3 elements | 1,015.7 | 355.3 | 2.86× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,460.0 | 7,477.0 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,731.5 | 2,691.0 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,553.5 | 1,584.5 | 2.87× faster |
| integer operator.absolute | 3 elements, int64 | 350.5 | 121.9 | 2.88× faster |
| integer true divide | 3 elements, int64 | 847.9 | 294.7 | 2.88× faster |
| Array protocol: iter | 1,024 int64 elements | 28,635.3 | 9,945.5 | 2.88× faster |
| Output reuse: sin | 512 × 3, float64 | 10,327.4 | 3,586.6 | 2.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,807.5 | 2,708.5 | 2.88× faster |
| integer positive | 1,024 elements, int64 | 571.2 | 197.8 | 2.89× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 566.1 | 196.0 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,414.0 | 489.5 | 2.89× faster |
| broadcast arrays | 3 elements | 1,047.6 | 362.3 | 2.89× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,080.0 | 7,279.5 | 2.90× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,243.8 | 429.5 | 2.90× faster |
| integer divide | 3 elements, int64 | 851.8 | 293.9 | 2.90× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,559.5 | 1,573.0 | 2.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,978.5 | 1,371.5 | 2.90× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,507.5 | 519.0 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,360.5 | 468.0 | 2.91× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,360.0 | 1,154.9 | 2.91× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 20,982.0 | 7,196.0 | 2.92× faster |
| Arguments: reshape copy | 8 × 3, float64 | 997.8 | 342.0 | 2.92× faster |
| flatnonzero | 3 elements | 879.1 | 300.7 | 2.92× faster |
| broadcast arrays | 1,024 elements | 1,058.7 | 361.5 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,437.5 | 490.0 | 2.93× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 764.5 | 260.5 | 2.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,368.5 | 4,538.0 | 2.95× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,858.0 | 5,038.5 | 2.95× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,951.0 | 1,336.5 | 2.96× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,285.0 | 434.5 | 2.96× faster |
| diag | 32 elements | 1,331.1 | 449.4 | 2.96× faster |
| Output reuse: cos | 512 × 3, float64 | 10,715.5 | 3,617.1 | 2.96× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,632.0 | 5,269.5 | 2.97× faster |
| vstack | 3 elements | 1,794.9 | 604.4 | 2.97× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,475.7 | 495.4 | 2.98× faster |
| in-place bitwise xor | 1,024 elements | 1,193.5 | 400.0 | 2.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,320.5 | 442.5 | 2.98× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,175.4 | 727.3 | 2.99× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,178.4 | 728.1 | 2.99× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,329.0 | 444.0 | 2.99× faster |
| inner | 1,024 elements | 876.3 | 292.0 | 3.00× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,011.8 | 669.1 | 3.01× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,101.0 | 2,691.5 | 3.01× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,547.0 | 2,175.0 | 3.01× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,826.0 | 2,267.5 | 3.01× faster |
| in-place mod | 3 elements | 981.0 | 325.0 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,381.0 | 456.0 | 3.03× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,476.5 | 5,103.5 | 3.03× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,659.6 | 3,184.7 | 3.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,582.5 | 7,115.5 | 3.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,258.0 | 4,359.5 | 3.04× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,204.8 | 724.6 | 3.04× faster |
| eye | 2 × 2 | 1,017.8 | 334.1 | 3.05× faster |
| bool | scalar 1,024 | 255.1 | 83.7 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,549.5 | 1,491.0 | 3.05× faster |
| arccos | 1,024 elements | 6,318.8 | 2,070.3 | 3.05× faster |
| distance | 1,024 elements | 2,316.0 | 758.4 | 3.05× faster |
| bool | scalar 3 | 255.2 | 83.5 | 3.06× faster |
| sin | 1,024 elements | 6,775.5 | 2,212.5 | 3.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,345.5 | 438.5 | 3.07× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,086.8 | 4,260.9 | 3.07× faster |
| stack | 1,024 elements | 2,519.3 | 820.2 | 3.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 423.0 | 3.07× faster |
| operator.matmul | 1,024 elements | 933.5 | 303.1 | 3.08× faster |
| Output reuse: minimum | 8 × 3, float64 | 673.3 | 218.2 | 3.09× faster |
| Output reuse: maximum | 8 × 3, float64 | 675.0 | 218.1 | 3.09× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,379.0 | 445.5 | 3.10× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,918.5 | 4,811.0 | 3.10× faster |
| argmin | 1,024 elements | 1,140.8 | 367.7 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,670.5 | 1,501.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,349.5 | 433.0 | 3.12× faster |
| Output reuse: stack | 8 × 3, float64 | 2,273.6 | 727.7 | 3.12× faster |
| sin out | 512 elements | 4,405.0 | 1,408.8 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,335.5 | 425.5 | 3.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,983.5 | 1,267.0 | 3.14× faster |
| moveaxis | 16 × 64 | 2,131.3 | 677.4 | 3.15× faster |
| integer operator.true divide | 3 elements, int64 | 884.8 | 281.1 | 3.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,898.3 | 602.5 | 3.15× faster |
| Output reuse: fmin | 8 × 3, float64 | 675.0 | 214.2 | 3.15× faster |
| in-place floor divide | 3 elements | 1,002.5 | 318.0 | 3.15× faster |
| array equiv | 3 elements | 1,556.6 | 491.6 | 3.17× faster |
| 3D vector negation | pre-existing rows | 365.2 | 115.3 | 3.17× faster |
| ptp | 1,024 elements | 2,496.4 | 786.3 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,022.5 | 1,265.5 | 3.18× faster |
| array equal | 3 elements | 1,266.4 | 398.2 | 3.18× faster |
| 2D vector negation | pre-existing rows | 365.3 | 114.8 | 3.18× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 687.0 | 215.8 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,938.0 | 1,234.0 | 3.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,933.0 | 1,231.5 | 3.19× faster |
| Array method: prod | 3 elements | 678.8 | 212.4 | 3.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,662.5 | 1,456.5 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,026.0 | 1,256.0 | 3.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,385.0 | 431.5 | 3.21× faster |
| Arguments: searchsorted right | 512 elements | 960.7 | 299.0 | 3.21× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,090.0 | 339.0 | 3.22× faster |
| integer operator.positive | 1,024 elements, int64 | 591.4 | 183.4 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,885.0 | 3,678.5 | 3.23× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,466.3 | 452.9 | 3.24× faster |
| trace | 32 × 32 | 1,011.6 | 312.4 | 3.24× faster |
| linspace: dtype=bool | 512 samples | 6,428.4 | 1,979.4 | 3.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,657.5 | 1,431.5 | 3.25× faster |
| linspace: endpoint=False | 512 samples | 5,007.0 | 1,538.0 | 3.26× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,155.0 | 354.5 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,608.0 | 1,414.0 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,122.0 | 1,569.0 | 3.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 664.9 | 203.5 | 3.27× faster |
| all | 1,024 elements | 2,065.9 | 631.7 | 3.27× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,480.0 | 450.9 | 3.28× faster |
| Array method: any | 3 elements | 1,087.0 | 331.0 | 3.28× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,466.4 | 446.2 | 3.29× faster |
| full like | 1,024 elements | 1,118.7 | 340.4 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,101.0 | 3,682.0 | 3.29× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 372.5 | 113.3 | 3.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,629.5 | 1,406.5 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,936.5 | 1,195.5 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,202.5 | 4,007.5 | 3.29× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 685.8 | 207.9 | 3.30× faster |
| cumsum | 1,024 elements | 3,853.6 | 1,167.3 | 3.30× faster |
| hstack | 1,024 elements | 1,914.6 | 579.4 | 3.30× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,179.5 | 356.5 | 3.31× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,806.2 | 1,753.4 | 3.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,034.0 | 1,519.5 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,001.0 | 1,207.5 | 3.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,751.0 | 1,727.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,202.5 | 361.0 | 3.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.0 | 1,409.0 | 3.34× faster |
| full | 1,024 elements | 989.6 | 296.1 | 3.34× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,623.5 | 1,382.0 | 3.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 678.3 | 202.6 | 3.35× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,283.8 | 2,174.7 | 3.35× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,304.8 | 986.1 | 3.35× faster |
| moveaxis | 1 × 3 | 2,123.7 | 633.6 | 3.35× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,940.7 | 578.8 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,966.5 | 3,565.5 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,247.5 | 3,943.0 | 3.36× faster |
| trace | 1 × 3 | 991.8 | 293.7 | 3.38× faster |
| nanmax | 1,024 elements, finite/NaN | 2,899.1 | 858.1 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,831.5 | 1,429.5 | 3.38× faster |
| Arguments: unique equal nan | 512 elements | 11,237.0 | 3,324.1 | 3.38× faster |
| Arguments: index range | 8 × 3, float64 | 2,068.3 | 611.8 | 3.38× faster |
| in-place bitwise and | 1,024 elements | 1,175.5 | 347.5 | 3.38× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,197.0 | 3,898.0 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,207.5 | 3,605.5 | 3.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,685.0 | 1,382.5 | 3.39× faster |
| Output reuse: clip | 8 × 3, float64 | 1,993.1 | 587.7 | 3.39× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,071.0 | 1,199.0 | 3.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,692.0 | 1,675.0 | 3.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,760.5 | 1,695.0 | 3.40× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,843.6 | 540.0 | 3.41× faster |
| in-place power | 3 elements | 498.5 | 146.0 | 3.41× faster |
| eye | 32 × 32 | 1,455.6 | 426.0 | 3.42× faster |
| linspace: dtype=float64 | 512 samples | 5,930.8 | 1,733.7 | 3.42× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,881.4 | 549.8 | 3.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,802.5 | 1,691.5 | 3.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,936.0 | 1,437.5 | 3.43× faster |
| diff | 3 elements | 1,780.2 | 518.0 | 3.44× faster |
| rollaxis | 1 × 3 | 613.3 | 178.4 | 3.44× faster |
| Output reuse: not equal | 8 × 3, float64 | 657.9 | 191.1 | 3.44× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,027.7 | 879.0 | 3.44× faster |
| where(condition): 2d | 512 × 2 | 5,475.9 | 1,589.4 | 3.45× faster |
| in-place left shift | 1,024 elements | 1,215.5 | 352.0 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,342.0 | 3,283.0 | 3.45× faster |
| Array protocol: contains | 1,024 int64 elements | 1,970.1 | 570.0 | 3.46× faster |
| cos | 1,024 elements | 7,559.9 | 2,187.1 | 3.46× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,349.5 | 390.0 | 3.46× faster |
| take | 3 elements | 864.7 | 249.4 | 3.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,637.5 | 1,336.5 | 3.47× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,202.4 | 922.9 | 3.47× faster |
| Output reuse: copysign | 8 × 3, float64 | 648.5 | 186.7 | 3.47× faster |
| rollaxis | 16 × 64 | 618.8 | 178.0 | 3.48× faster |
| Output reuse: positive | 512 × 3, float64 | 1,018.2 | 292.6 | 3.48× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,069.0 | 880.9 | 3.48× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,696.8 | 1,060.0 | 3.49× faster |
| Output reuse: equal | 8 × 3, float64 | 656.1 | 188.1 | 3.49× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,467.0 | 420.5 | 3.49× faster |
| Output reuse: argmax | 8 × 3, float64 | 906.3 | 259.4 | 3.49× faster |
| ix  | 1,024 elements | 1,884.6 | 539.0 | 3.50× faster |
| intp | scalar 1,024 | 289.4 | 82.7 | 3.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,812.9 | 1,088.6 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 3,796.5 | 3.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 661.2 | 188.6 | 3.51× faster |
| intp | scalar 3 | 289.7 | 82.6 | 3.51× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,826.0 | 804.3 | 3.51× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,307.5 | 372.0 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,484.0 | 3,262.5 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,153.0 | 3,167.0 | 3.52× faster |
| Array method: sum | 1,024 elements | 870.5 | 247.0 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,786.5 | 3,626.5 | 3.53× faster |
| Output reuse: argmin | 8 × 3, float64 | 913.3 | 258.5 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,592.0 | 1,297.5 | 3.54× faster |
| Output reuse: greater equal | 8 × 3, float64 | 654.1 | 184.8 | 3.54× faster |
| Output reuse: less | 8 × 3, float64 | 669.5 | 188.4 | 3.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,611.5 | 1,577.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,489.0 | 1,820.0 | 3.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,770.5 | 3,577.0 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,897.5 | 3,330.5 | 3.57× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,684.0 | 3,550.5 | 3.57× faster |
| int64 | scalar 3 | 289.7 | 81.0 | 3.58× faster |
| int64 | scalar 1,024 | 289.6 | 80.9 | 3.58× faster |
| cross | 1,024 × 3 | 23,220.1 | 6,483.0 | 3.58× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,462.0 | 407.5 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,295.0 | 3,981.5 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,116.5 | 3,927.5 | 3.59× faster |
| stack | 3 elements | 1,804.2 | 501.9 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,536.5 | 3,209.0 | 3.60× faster |
| ix  | 3 elements | 1,884.5 | 523.9 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,541.0 | 1,260.5 | 3.60× faster |
| Array method: min | 3 elements | 594.3 | 164.8 | 3.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,520.5 | 1,250.5 | 3.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,676.0 | 1,568.0 | 3.62× faster |
| Array method: max | 3 elements | 592.8 | 163.5 | 3.63× faster |
| nanmin | 1,024 elements, finite/NaN | 2,913.1 | 803.2 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,900.0 | 3,556.0 | 3.63× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,504.0 | 1,789.0 | 3.64× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,417.9 | 664.9 | 3.64× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,283.5 | 352.5 | 3.64× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,972.7 | 540.3 | 3.65× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,622.9 | 718.2 | 3.65× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,717.0 | 1,291.0 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,981.5 | 3,265.5 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,096.0 | 569.0 | 3.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,263.5 | 3,861.5 | 3.69× faster |
| Output reuse: greater | 8 × 3, float64 | 693.4 | 187.5 | 3.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,083.5 | 1,102.5 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,306.5 | 3,856.0 | 3.71× faster |
| argwhere | 1,024 elements | 5,061.2 | 1,363.0 | 3.71× faster |
| linspace: retstep=True | 512 samples | 5,341.4 | 1,436.2 | 3.72× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,910.5 | 1,049.0 | 3.73× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,143.5 | 306.0 | 3.74× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,387.1 | 906.2 | 3.74× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,509.3 | 1,740.8 | 3.74× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,781.0 | 1,010.8 | 3.74× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,408.5 | 3,584.0 | 3.74× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,008.5 | 1,070.0 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,407.5 | 3,546.0 | 3.78× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,507.0 | 398.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,379.0 | 3,000.5 | 3.79× faster |
| ravel multi index | 3 elements | 987.6 | 259.7 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,459.5 | 3,528.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,842.5 | 1,792.0 | 3.82× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,425.5 | 634.0 | 3.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,829.0 | 998.6 | 3.83× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,359.5 | 614.5 | 3.84× faster |
| Array protocol: iter | 3 int64 elements | 572.1 | 148.7 | 3.85× faster |
| expand dims | 3 elements | 1,247.8 | 324.3 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,397.0 | 2,957.5 | 3.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,825.5 | 3,583.0 | 3.86× faster |
| expand dims | 1,024 elements | 1,255.1 | 324.8 | 3.86× faster |
| identity | 2 × 2 | 1,391.1 | 358.7 | 3.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,733.0 | 7,142.0 | 3.88× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,271.5 | 584.5 | 3.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,913.7 | 6,925.1 | 3.89× faster |
| Output reuse: sum | 512 × 3, float64 | 8,990.9 | 2,313.2 | 3.89× faster |
| degrees | 1,024 elements | 1,726.0 | 443.8 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,994.0 | 1,026.5 | 3.89× faster |
| rad2deg | 1,024 elements | 1,731.6 | 442.8 | 3.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,160.0 | 1,319.0 | 3.91× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,521.0 | 643.5 | 3.92× faster |
| Arguments: searchsorted right | 8 elements | 937.5 | 238.6 | 3.93× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,362.0 | 600.5 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,042.5 | 1,281.0 | 3.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,718.5 | 1,446.0 | 3.95× faster |
| full like | 3 elements | 837.4 | 210.6 | 3.98× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,109.8 | 278.3 | 3.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,452.0 | 614.5 | 3.99× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,613.5 | 403.6 | 4.00× faster |
| outer | 1,024 elements | 12,448.3 | 3,113.8 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,878.5 | 1,469.5 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,706.0 | 1,426.0 | 4.00× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 885.3 | 220.7 | 4.01× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,186.2 | 295.6 | 4.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,007.5 | 6,970.0 | 4.02× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,145.0 | 533.5 | 4.02× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,515.5 | 625.0 | 4.02× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,631.5 | 404.2 | 4.04× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,407.5 | 595.5 | 4.04× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,728.5 | 1,415.5 | 4.05× faster |
| full | 3 elements | 677.2 | 167.1 | 4.05× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,449.5 | 603.5 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,179.0 | 1,273.5 | 4.07× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 912.9 | 224.3 | 4.07× faster |
| 2D vector addition | indexed row, tuple as right operand | 901.7 | 221.5 | 4.07× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,252.0 | 552.0 | 4.08× faster |
| meshgrid | two 32-element vectors | 11,404.2 | 2,789.2 | 4.09× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 915.6 | 223.3 | 4.10× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,538.5 | 618.5 | 4.10× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,430.5 | 591.5 | 4.11× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,691.5 | 2,356.8 | 4.11× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 929.2 | 225.7 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,460.5 | 597.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,055.5 | 1,226.0 | 4.12× faster |
| 3D vector addition | indexed row, tuple as left operand | 937.0 | 227.2 | 4.12× faster |
| broadcast shapes | 1,024 elements | 1,131.0 | 274.2 | 4.12× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,313.1 | 3,224.3 | 4.13× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 892.3 | 216.0 | 4.13× faster |
| broadcast shapes | 3 elements | 1,135.6 | 274.1 | 4.14× faster |
| identity | 32 × 32 | 1,881.2 | 453.4 | 4.15× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,342.0 | 563.5 | 4.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,334.5 | 561.5 | 4.16× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,420.5 | 582.0 | 4.16× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,819.6 | 2,359.8 | 4.16× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,288.5 | 549.5 | 4.16× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,267.5 | 544.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,232.0 | 534.5 | 4.18× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,333.0 | 319.0 | 4.18× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,408.0 | 575.0 | 4.19× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,255.5 | 538.5 | 4.19× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,247.5 | 536.0 | 4.19× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,167.6 | 277.6 | 4.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 946.9 | 225.1 | 4.21× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,439.0 | 579.5 | 4.21× faster |
| 2D vector addition | indexed row, tuple as left operand | 950.2 | 225.7 | 4.21× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 927.0 | 219.5 | 4.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,499.0 | 591.5 | 4.22× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,356.0 | 557.5 | 4.23× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 957.1 | 226.4 | 4.23× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,445.0 | 578.0 | 4.23× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,413.0 | 569.5 | 4.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,727.5 | 643.5 | 4.24× faster |
| positive | 1,024 elements | 805.8 | 190.1 | 4.24× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,424.0 | 571.5 | 4.24× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,252.0 | 1,708.3 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,313.5 | 544.5 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,526.0 | 594.5 | 4.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,607.5 | 1,084.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,291.0 | 303.0 | 4.26× faster |
| repeat | 3 elements | 839.2 | 196.9 | 4.26× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,385.5 | 559.0 | 4.27× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,358.0 | 552.5 | 4.27× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,227.5 | 9,650.5 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,515.5 | 1,524.5 | 4.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,873.0 | 1,374.0 | 4.27× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,401.5 | 561.5 | 4.28× faster |
| fabs | 1,024 elements | 1,784.6 | 417.1 | 4.28× faster |
| ones | 1,024 elements | 1,088.9 | 254.2 | 4.28× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,521.0 | 588.0 | 4.29× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 932.5 | 217.3 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,373.5 | 553.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,169.5 | 503.5 | 4.31× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,332.0 | 541.0 | 4.31× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,229.5 | 517.0 | 4.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,195.5 | 508.5 | 4.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,546.5 | 589.0 | 4.32× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 956.0 | 220.9 | 4.33× faster |
| matmul | 3 elements | 728.8 | 168.4 | 4.33× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,307.1 | 532.3 | 4.33× faster |
| 3D vector addition | indexed row, tuple as right operand | 961.8 | 221.9 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,131.5 | 261.0 | 4.34× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,363.0 | 544.5 | 4.34× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,193.5 | 505.0 | 4.34× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,210.0 | 508.5 | 4.35× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,455.5 | 564.5 | 4.35× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,408.5 | 553.5 | 4.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,780.5 | 9,365.5 | 4.35× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,248.5 | 286.5 | 4.36× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,416.5 | 554.5 | 4.36× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 961.7 | 220.4 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,383.0 | 546.0 | 4.36× faster |
| amax | 1,024 elements | 1,555.4 | 354.9 | 4.38× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,019.3 | 2,057.3 | 4.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,824.5 | 644.0 | 4.39× faster |
| clip | 1,024 elements | 2,541.5 | 579.0 | 4.39× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,524.5 | 574.5 | 4.39× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,468.5 | 561.5 | 4.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,376.0 | 540.0 | 4.40× faster |
| broadcast to | 3 elements | 2,039.3 | 463.4 | 4.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,221.5 | 504.5 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,668.0 | 1,058.5 | 4.41× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,253.5 | 510.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,115.5 | 478.5 | 4.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,569.5 | 581.0 | 4.42× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,251.5 | 509.0 | 4.42× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,147.5 | 259.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,381.5 | 537.5 | 4.43× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 988.2 | 222.3 | 4.45× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,478.0 | 556.5 | 4.45× faster |
| broadcast to | 1,024 elements | 2,062.1 | 463.0 | 4.45× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,663.5 | 6,425.5 | 4.46× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,354.5 | 527.5 | 4.46× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,420.0 | 542.0 | 4.46× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,385.5 | 533.5 | 4.47× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,101.5 | 246.0 | 4.48× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,322.5 | 518.5 | 4.48× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,128.6 | 698.0 | 4.48× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,212.0 | 492.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,248.0 | 276.0 | 4.52× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,376.5 | 525.5 | 4.52× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,350.0 | 519.5 | 4.52× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,465.5 | 545.0 | 4.52× faster |
| ravel multi index | 1,024 elements | 5,724.1 | 1,264.9 | 4.53× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,397.5 | 750.4 | 4.53× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,435.0 | 537.5 | 4.53× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,418.5 | 533.5 | 4.53× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,394.0 | 528.0 | 4.53× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,695.5 | 6,325.5 | 4.54× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,839.7 | 1,948.1 | 4.54× faster |
| Output reuse: radians | 512 × 3, float64 | 2,415.2 | 532.0 | 4.54× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,688.0 | 591.0 | 4.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,839.5 | 1,283.0 | 4.55× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,296.5 | 502.5 | 4.57× faster |
| amin | 1,024 elements | 1,604.5 | 350.8 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,095.5 | 457.5 | 4.58× faster |
| linalg.det | 32 × 32 | 9,726.7 | 2,121.8 | 4.58× faster |
| ones like | 1,024 elements | 1,354.8 | 295.3 | 4.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,333.5 | 1,379.0 | 4.59× faster |
| determinant | 32 × 32 | 9,741.1 | 2,119.7 | 4.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,330.5 | 507.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,018.0 | 1,307.5 | 4.60× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,423.5 | 526.5 | 4.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,485.5 | 539.0 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,653.5 | 575.0 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,626.5 | 569.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,592.0 | 561.5 | 4.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,543.9 | 767.5 | 4.62× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,294.0 | 496.5 | 4.62× faster |
| Array method: any | 1,024 elements | 1,545.0 | 333.4 | 4.63× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,811.4 | 390.8 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,051.5 | 1,304.5 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,760.0 | 1,240.0 | 4.65× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,172.5 | 466.5 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,168.0 | 465.5 | 4.66× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,151.5 | 246.5 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,329.0 | 498.0 | 4.68× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,256.3 | 1,123.9 | 4.68× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,242.0 | 265.5 | 4.68× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,562.5 | 547.5 | 4.68× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,439.5 | 520.5 | 4.69× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,514.5 | 535.5 | 4.70× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,309.8 | 1,130.4 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,148.5 | 244.5 | 4.70× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 907.0 | 193.0 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,718.0 | 1,213.5 | 4.71× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,133.8 | 2,148.9 | 4.72× faster |
| Output reuse: std | 512 × 3, float64 | 29,619.7 | 6,277.1 | 4.72× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,731.0 | 578.5 | 4.72× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,055.0 | 1,282.5 | 4.72× faster |
| vecdot | 3 elements | 733.8 | 155.4 | 4.72× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,881.5 | 1,245.5 | 4.72× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 550.0 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,168.0 | 247.0 | 4.73× faster |
| where | 3 elements | 807.6 | 170.7 | 4.73× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,556.0 | 540.0 | 4.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 690.1 | 145.7 | 4.74× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,558.0 | 540.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,949.0 | 1,254.0 | 4.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,002.5 | 632.9 | 4.74× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,550.0 | 537.0 | 4.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,521.5 | 530.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,008.5 | 1,053.5 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,463.0 | 515.5 | 4.78× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,841.0 | 5,187.5 | 4.79× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,413.5 | 503.5 | 4.79× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,564.5 | 535.0 | 4.79× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,716.0 | 566.5 | 4.79× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,491.0 | 518.5 | 4.80× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 945.3 | 196.5 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,818.0 | 1,209.0 | 4.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,118.0 | 1,063.5 | 4.81× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,479.5 | 515.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,586.5 | 1,159.5 | 4.82× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,592.0 | 537.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,653.5 | 549.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,452.5 | 507.0 | 4.84× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,512.5 | 519.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,384.5 | 492.5 | 4.84× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,395.5 | 494.5 | 4.84× faster |
| 2D vector subtraction | existing row, tuple as left operand | 724.8 | 149.2 | 4.86× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 719.5 | 147.9 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,024.0 | 1,032.5 | 4.87× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,159.0 | 238.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,532.5 | 520.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,417.5 | 495.5 | 4.88× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,138.5 | 233.0 | 4.89× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,509.8 | 718.0 | 4.89× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 965.5 | 197.5 | 4.89× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 687.1 | 140.4 | 4.89× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,529.5 | 515.5 | 4.91× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,404.0 | 489.5 | 4.91× faster |
| 2D vector subtraction | existing row, tuple as right operand | 715.9 | 145.7 | 4.91× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,425.0 | 493.5 | 4.91× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,576.5 | 523.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,960.5 | 1,209.0 | 4.93× faster |
| unique: return index | 512 elements | 14,600.8 | 2,960.9 | 4.93× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,022.3 | 815.5 | 4.93× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,511.5 | 509.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,599.0 | 526.5 | 4.94× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,043.2 | 6,068.9 | 4.95× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,396.0 | 484.0 | 4.95× faster |
| Arguments: std correction | 512 × 3, float64 | 29,905.7 | 6,039.7 | 4.95× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,560.5 | 517.0 | 4.95× faster |
| 2D vector addition | existing row, tuple as right operand | 720.3 | 145.4 | 4.95× faster |
| Array method: mean | 1,024 elements | 2,243.2 | 452.8 | 4.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,912.0 | 990.0 | 4.96× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 895.0 | 180.0 | 4.97× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,055.6 | 413.0 | 4.98× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,229.7 | 6,073.5 | 4.98× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,053.4 | 412.5 | 4.98× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 744.9 | 149.4 | 4.99× faster |
| 2D vector addition | existing row, tuple as left operand | 750.4 | 150.5 | 4.99× faster |
| integer operator.matmul | 3 elements, int64 | 712.7 | 142.9 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,771.0 | 555.5 | 4.99× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,166.7 | 634.5 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,578.5 | 516.5 | 4.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,173.0 | 1,036.0 | 4.99× faster |
| Output reuse: mean | 512 × 3, float64 | 11,726.5 | 2,346.4 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,336.5 | 467.5 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,204.5 | 241.0 | 5.00× faster |
| searchsorted | 3 elements | 843.9 | 168.4 | 5.01× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,864.0 | 1,170.0 | 5.01× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,003.0 | 1,197.5 | 5.01× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 991.0 | 197.5 | 5.02× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,772.5 | 1,150.0 | 5.02× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,482.5 | 494.5 | 5.02× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,600.5 | 518.0 | 5.02× faster |
| zeros like: dtype=bool | 8 elements | 1,028.8 | 204.8 | 5.02× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,424.5 | 482.0 | 5.03× faster |
| Output reuse: var | 512 × 3, float64 | 28,777.9 | 5,720.1 | 5.03× faster |
| outer | 3 elements | 1,758.4 | 349.5 | 5.03× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,469.0 | 490.5 | 5.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 733.8 | 145.6 | 5.04× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,448.0 | 485.5 | 5.04× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,505.0 | 496.5 | 5.05× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 717.3 | 142.1 | 5.05× faster |
| 3D vector addition | existing row, tuple as left operand | 763.8 | 151.3 | 5.05× faster |
| 3D vector subtraction | existing row, tuple as left operand | 758.2 | 149.9 | 5.06× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,554.5 | 505.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,012.0 | 1,188.5 | 5.06× faster |
| 3D vector subtraction | existing row, tuple as right operand | 748.2 | 147.7 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,487.5 | 491.0 | 5.07× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,442.5 | 481.5 | 5.07× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,714.3 | 534.5 | 5.08× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,862.4 | 563.6 | 5.08× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,713.0 | 534.0 | 5.08× faster |
| Array protocol: repr | 1,024 int64 elements | 29,715.8 | 5,848.3 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,075.5 | 998.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,762.5 | 1,133.0 | 5.09× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 918.5 | 180.0 | 5.10× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,585.9 | 701.9 | 5.11× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,399.0 | 469.5 | 5.11× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,443.8 | 1,845.4 | 5.12× faster |
| interp.unordered | 1,024 elements | 61,701.3 | 12,041.2 | 5.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 778.2 | 151.5 | 5.14× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,747.8 | 534.6 | 5.14× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,157.0 | 225.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,630.5 | 511.0 | 5.15× faster |
| 3D vector addition | existing row, tuple as right operand | 755.8 | 146.8 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,552.0 | 495.5 | 5.15× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,368.7 | 263.3 | 5.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 768.1 | 147.7 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,675.5 | 512.5 | 5.22× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,388.0 | 457.0 | 5.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,706.5 | 517.0 | 5.24× faster |
| deg2rad | 1,024 elements | 1,731.6 | 330.2 | 5.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,676.5 | 510.0 | 5.25× faster |
| radians | 1,024 elements | 1,730.2 | 329.3 | 5.25× faster |
| Arguments: var correction | 512 × 3, float64 | 29,042.9 | 5,519.1 | 5.26× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,057.0 | 5,517.7 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,141.0 | 973.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,522.5 | 476.0 | 5.30× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,423.7 | 5,548.3 | 5.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,529.0 | 476.0 | 5.31× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,523.0 | 474.5 | 5.32× faster |
| meshgrid | two 3-element vectors | 10,025.1 | 1,883.5 | 5.32× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,257.5 | 4,533.0 | 5.35× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,643.5 | 493.5 | 5.36× faster |
| zeros like: dtype=bool | 512 elements | 1,073.9 | 199.9 | 5.37× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 987.5 | 183.5 | 5.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,490.0 | 460.0 | 5.41× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,463.0 | 453.5 | 5.43× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,730.6 | 499.9 | 5.46× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,620.8 | 1,569.5 | 5.49× faster |
| zeros like: dtype=float | 8 elements | 1,052.7 | 191.0 | 5.51× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,979.5 | 903.0 | 5.51× faster |
| Array method: sum | 3 elements | 582.6 | 105.6 | 5.52× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,422.2 | 438.5 | 5.52× faster |
| linspace | 1,024 elements | 5,559.0 | 996.9 | 5.58× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,087.1 | 729.7 | 5.60× faster |
| array | 1,024 elements | 30,045.1 | 5,345.8 | 5.62× faster |
| zeros like: dtype=int | 8 elements | 1,063.5 | 186.7 | 5.70× faster |
| around | 3 elements | 980.2 | 172.0 | 5.70× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,387.5 | 418.5 | 5.70× faster |
| zeros like: dtype=float | 512 elements | 1,258.6 | 219.0 | 5.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,384.0 | 414.0 | 5.76× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,777.4 | 1,002.9 | 5.76× faster |
| zeros like: dtype=int | 512 elements | 1,262.5 | 218.8 | 5.77× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,810.7 | 11,657.3 | 5.82× faster |
| inner | 3 elements | 725.7 | 124.2 | 5.84× faster |
| argsort | 3 elements, non-monotonic | 1,212.2 | 206.4 | 5.87× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,092.5 | 8,511.5 | 5.89× faster |
| interp.periodic | 3 elements | 9,023.4 | 1,530.9 | 5.89× faster |
| argmin | 3 elements | 910.5 | 154.3 | 5.90× faster |
| argmax | 3 elements | 915.6 | 155.0 | 5.91× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,923.4 | 11,617.5 | 5.93× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,430.5 | 8,500.0 | 5.93× faster |
| operator.matmul | 3 elements | 798.0 | 134.5 | 5.93× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,985.9 | 501.4 | 5.96× faster |
| isclose | 1,024 elements | 16,943.7 | 2,812.1 | 6.03× faster |
| Arguments: interp period | 8 elements | 9,846.6 | 1,626.0 | 6.06× faster |
| Array method: all | 3 elements | 1,068.4 | 176.0 | 6.07× faster |
| 2D vector cross product | pre-existing rows | 443.9 | 72.8 | 6.10× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,264.3 | 859.2 | 6.13× faster |
| Array method: mean | 3 elements | 1,869.5 | 302.9 | 6.17× faster |
| in-place bitwise and | 3 elements | 940.0 | 150.5 | 6.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,012.0 | 636.0 | 6.31× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,513.9 | 397.6 | 6.32× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,670.7 | 9,693.2 | 6.36× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,963.5 | 620.5 | 6.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,906.0 | 607.5 | 6.43× faster |
| sum | 1,024 elements | 1,652.6 | 256.5 | 6.44× faster |
| std | 1,024 elements | 11,301.3 | 1,745.6 | 6.47× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,818.8 | 9,649.5 | 6.51× faster |
| ones like | 3 elements | 1,061.5 | 162.6 | 6.53× faster |
| in-place bitwise or | 1,024 elements | 2,654.0 | 406.5 | 6.53× faster |
| in-place left shift | 3 elements | 936.5 | 142.0 | 6.60× faster |
| in-place bitwise xor | 3 elements | 922.5 | 139.5 | 6.61× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,230.3 | 3,504.2 | 6.63× faster |
| random.uniform | 3 elements | 1,652.9 | 247.4 | 6.68× faster |
| tile | 1,024 elements | 2,841.5 | 424.7 | 6.69× faster |
| ptp | 3 elements | 2,055.6 | 306.2 | 6.71× faster |
| in-place bitwise or | 3 elements | 937.0 | 139.0 | 6.74× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,471.2 | 1,997.5 | 6.74× faster |
| in-place right shift | 3 elements | 971.5 | 143.0 | 6.79× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,689.4 | 248.1 | 6.81× faster |
| hstack | 3 elements | 1,283.9 | 188.1 | 6.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,297.4 | 628.9 | 6.83× faster |
| nansum | 1,024 elements, finite/NaN | 7,008.6 | 1,011.7 | 6.93× faster |
| zeros like | 1,024 elements | 1,228.6 | 177.3 | 6.93× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,482.0 | 935.1 | 6.93× faster |
| Output reuse: all | 512 × 3, float64 | 8,576.6 | 1,232.5 | 6.96× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,417.6 | 345.7 | 6.99× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,726.2 | 246.0 | 7.02× faster |
| isneginf | 3 elements | 1,232.9 | 175.3 | 7.03× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,050.7 | 5,234.7 | 7.08× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,938.8 | 272.8 | 7.11× faster |
| cumsum | 3 elements | 1,312.0 | 184.5 | 7.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,332.0 | 327.5 | 7.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,179.0 | 439.5 | 7.23× faster |
| allclose | 1,024 elements | 19,022.6 | 2,615.8 | 7.27× faster |
| Output reuse: sum | 8 × 3, float64 | 1,936.3 | 265.5 | 7.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,534.5 | 346.5 | 7.31× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,464.5 | 335.5 | 7.35× faster |
| indices | 2 × 2 | 2,273.9 | 309.1 | 7.36× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,308.9 | 176.9 | 7.40× faster |
| ones | 3 elements | 801.7 | 107.6 | 7.45× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,897.5 | 4,003.0 | 7.47× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,512.7 | 603.5 | 7.48× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,148.8 | 2,693.8 | 7.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,714.5 | 1,564.5 | 7.49× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,712.5 | 2,093.0 | 7.51× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,529.5 | 336.0 | 7.53× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,352.0 | 311.0 | 7.56× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,493.9 | 591.7 | 7.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,350.0 | 308.0 | 7.63× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,610.5 | 210.8 | 7.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,466.5 | 320.5 | 7.70× faster |
| linspace: dtype=int64 | 8 samples | 5,860.3 | 761.3 | 7.70× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,391.8 | 568.8 | 7.72× faster |
| mean | 1,024 elements | 2,538.9 | 328.2 | 7.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,378.0 | 307.0 | 7.75× faster |
| Output reuse: prod | 8 × 3, float64 | 1,860.0 | 238.9 | 7.79× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,598.4 | 203.6 | 7.85× faster |
| dot | 3 elements | 536.0 | 67.8 | 7.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,335.0 | 1,938.0 | 7.91× faster |
| 3D vector dot product | pre-existing rows | 535.4 | 67.4 | 7.94× faster |
| 2D vector dot product | pre-existing rows | 534.7 | 67.2 | 7.96× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,399.5 | 299.0 | 8.03× faster |
| round | 3 elements | 1,039.3 | 129.5 | 8.03× faster |
| Output reuse: amax | 8 × 3, float64 | 2,109.8 | 262.8 | 8.03× faster |
| zeros like | 3 elements | 948.5 | 117.2 | 8.09× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,283.0 | 282.0 | 8.10× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,914.8 | 4,055.8 | 8.12× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,271.5 | 279.0 | 8.14× faster |
| diagflat | 32 elements | 4,313.1 | 529.6 | 8.14× faster |
| Output reuse: amin | 8 × 3, float64 | 2,172.0 | 265.0 | 8.20× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,100.5 | 3,296.5 | 8.22× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,854.4 | 590.2 | 8.23× faster |
| prod | 3 elements | 1,267.6 | 153.4 | 8.26× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,489.5 | 300.5 | 8.28× faster |
| any | 3 elements | 1,768.3 | 212.9 | 8.31× faster |
| Output reuse: amin | 512 × 3, float64 | 18,932.2 | 2,275.7 | 8.32× faster |
| Output reuse: all | 8 × 3, float64 | 1,997.4 | 240.0 | 8.32× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,025.5 | 242.3 | 8.36× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,555.0 | 305.5 | 8.36× faster |
| Arguments: unique options | 512 elements | 32,107.5 | 3,828.4 | 8.39× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,426.5 | 288.5 | 8.41× faster |
| unique: return index | 8 elements | 4,661.1 | 552.9 | 8.43× faster |
| Output reuse: amax | 512 × 3, float64 | 18,890.0 | 2,225.2 | 8.49× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,181.3 | 2,351.5 | 8.58× faster |
| Output reuse: any | 8 × 3, float64 | 2,018.8 | 233.8 | 8.63× faster |
| 3D vector squared length | pre-existing rows | 576.6 | 66.1 | 8.72× faster |
| clip | 3 elements | 1,963.0 | 224.6 | 8.74× faster |
| 2D vector squared length | pre-existing rows | 582.3 | 66.4 | 8.77× faster |
| squared length | 3 elements | 581.9 | 66.2 | 8.79× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,509.8 | 171.6 | 8.80× faster |
| diagflat | 3 elements | 3,861.4 | 436.9 | 8.84× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,465.5 | 276.5 | 8.92× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,565.5 | 174.8 | 8.96× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,130.6 | 565.2 | 9.08× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,167.7 | 2,310.9 | 9.16× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,041.2 | 550.2 | 9.16× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,561.7 | 2,214.0 | 9.29× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,584.1 | 2,199.9 | 9.36× faster |
| isposinf | 3 elements | 1,585.7 | 169.1 | 9.38× faster |
| linalg.det | 3 × 3 | 2,481.2 | 263.6 | 9.41× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,674.5 | 177.8 | 9.42× faster |
| determinant | 3 × 3 | 2,492.0 | 263.4 | 9.46× faster |
| Output reuse: prod | 512 × 3, float64 | 8,634.7 | 885.5 | 9.75× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,168.5 | 529.7 | 9.76× faster |
| linspace: dtype=float64 | 8 samples | 5,069.0 | 511.6 | 9.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,351.5 | 1,532.5 | 10.02× faster |
| cumprod | 3 elements | 1,374.9 | 136.4 | 10.08× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,341.5 | 1,508.0 | 10.17× faster |
| linspace: dtype=bool | 8 samples | 5,600.2 | 550.1 | 10.18× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,975.6 | 191.7 | 10.31× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,928.5 | 186.9 | 10.32× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,297.5 | 897.1 | 10.36× faster |
| Output reuse: any | 512 × 3, float64 | 7,665.8 | 733.6 | 10.45× faster |
| any | 1,024 elements | 2,239.0 | 213.3 | 10.50× faster |
| linspace: endpoint=False | 8 samples | 4,254.6 | 387.3 | 10.99× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,903.1 | 345.0 | 11.31× faster |
| linspace: retstep=True | 8 samples | 4,666.0 | 409.3 | 11.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,182.6 | 190.9 | 11.43× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,402.4 | 5,271.2 | 11.46× faster |
| mean | 3 elements | 2,138.3 | 186.5 | 11.47× faster |
| unravel index | 1,024 elements | 15,537.1 | 1,354.3 | 11.47× faster |
| amax | 3 elements | 1,337.8 | 115.8 | 11.55× faster |
| nansum | 3 elements, finite/NaN | 3,518.5 | 304.4 | 11.56× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,571.1 | 5,222.7 | 11.60× faster |
| sum | 3 elements | 1,343.6 | 115.4 | 11.64× faster |
| amin | 3 elements | 1,340.8 | 115.1 | 11.65× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,142.6 | 268.6 | 11.70× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,998.1 | 339.7 | 11.77× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,132.2 | 266.1 | 11.77× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,492.3 | 5,207.9 | 11.81× faster |
| tile | 3 elements | 2,308.7 | 195.3 | 11.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,171.0 | 5,276.4 | 11.97× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,009.5 | 1,248.5 | 12.02× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,386.8 | 5,264.0 | 12.04× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,200.5 | 1,262.0 | 12.04× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,075.4 | 254.1 | 12.10× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,695.7 | 5,256.4 | 12.31× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,942.1 | 5,220.0 | 12.44× faster |
| roll | 1,024 elements | 6,109.4 | 474.3 | 12.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,892.9 | 1,306.7 | 12.93× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,231.5 | 1,017.0 | 13.01× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,903.5 | 975.5 | 13.23× faster |
| 3D vector length (norm) | pre-existing rows | 1,080.1 | 81.6 | 13.24× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,420.6 | 4,611.8 | 13.32× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,887.6 | 4,622.0 | 13.39× faster |
| unique: axis=0, return counts | 512 × 2 | 196,015.7 | 14,422.0 | 13.59× faster |
| argwhere | 3 elements | 1,951.2 | 143.4 | 13.61× faster |
| linalg.norm | 3 elements | 1,066.4 | 77.9 | 13.69× faster |
| 3D vector distance | pre-existing rows | 1,660.2 | 121.1 | 13.71× faster |
| 3D vector squared distance | pre-existing rows | 1,035.2 | 75.5 | 13.71× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,951.3 | 4,579.0 | 13.75× faster |
| squared distance | 3 elements | 1,041.7 | 75.5 | 13.80× faster |
| distance | 3 elements | 1,672.5 | 121.2 | 13.80× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,803.1 | 4,550.1 | 13.80× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,979.5 | 215.6 | 13.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,828.5 | 999.0 | 13.84× faster |
| 2D vector squared distance | pre-existing rows | 1,030.8 | 74.3 | 13.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,565.5 | 977.5 | 13.88× faster |
| all | 3 elements | 1,739.7 | 125.1 | 13.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,025.0 | 935.5 | 13.92× faster |
| 2D vector length (norm) | pre-existing rows | 1,071.5 | 76.6 | 13.99× faster |
| 2D vector distance | pre-existing rows | 1,681.2 | 120.1 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,068.0 | 995.0 | 14.14× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,528.1 | 5,187.8 | 14.17× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,758.0 | 19,113.3 | 14.27× faster |
| random.randint | 3 elements | 4,156.9 | 290.6 | 14.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,897.0 | 962.0 | 14.45× faster |
| unique: axis=0, return index | 512 × 2 | 207,460.2 | 14,301.2 | 14.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,101.5 | 960.0 | 14.69× faster |
| roll | 3 elements | 5,570.2 | 367.3 | 15.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,113.5 | 334.5 | 15.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,812.5 | 311.0 | 15.47× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,594.9 | 3,773.9 | 15.53× faster |
| Output reuse: mean | 8 × 3, float64 | 4,153.9 | 265.5 | 15.65× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 233,729.7 | 14,724.7 | 15.87× faster |
| normalize | 3 elements | 1,879.8 | 117.7 | 15.97× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,727.3 | 167.4 | 16.29× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,575.5 | 757.5 | 16.60× faster |
| 2D vector normalization | pre-existing rows | 1,962.0 | 116.7 | 16.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,392.5 | 736.5 | 16.83× faster |
| 3D vector normalization | pre-existing rows | 1,977.5 | 116.6 | 16.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,285.0 | 707.5 | 17.36× faster |
| nanmin | 3 elements, finite/NaN | 2,512.3 | 142.5 | 17.63× faster |
| linspace | 3 elements | 4,432.6 | 250.9 | 17.67× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,367.4 | 189.4 | 17.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,249.5 | 732.5 | 18.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,665.0 | 754.5 | 18.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,630.5 | 697.0 | 18.12× faster |
| nanmax | 3 elements, finite/NaN | 2,539.8 | 138.7 | 18.31× faster |
| Output reuse: var | 8 × 3, float64 | 10,196.5 | 553.0 | 18.44× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,129.5 | 818.2 | 18.49× faster |
| unique: return counts | 8 elements | 9,181.9 | 494.7 | 18.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,452.0 | 711.5 | 18.91× faster |
| Output reuse: std | 8 × 3, float64 | 10,635.7 | 559.4 | 19.01× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,973.9 | 259.6 | 19.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,620.5 | 709.5 | 19.20× faster |
| Arguments: unique equal nan | 8 elements | 8,614.0 | 448.4 | 19.21× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,518.7 | 2,727.2 | 21.09× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,674.7 | 2,732.0 | 21.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,194.0 | 520.5 | 21.51× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,295.3 | 476.0 | 21.63× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,760.2 | 2,660.3 | 22.09× faster |
| Arguments: var correction | 8 × 3, float64 | 10,189.4 | 442.1 | 23.05× faster |
| Array protocol: contains | 3 int64 elements | 1,572.8 | 67.1 | 23.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,297.0 | 481.5 | 23.46× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,812.1 | 459.0 | 23.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,825.0 | 496.0 | 23.84× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,822.8 | 783.5 | 24.02× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,207.8 | 418.2 | 24.41× faster |
| Arguments: unique options | 8 elements | 18,501.3 | 743.8 | 24.87× faster |
| Arguments: std correction | 8 × 3, float64 | 10,667.3 | 426.5 | 25.01× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,031.0 | 517.0 | 25.21× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,710.1 | 423.1 | 25.31× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,154.5 | 518.5 | 25.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,881.0 | 465.5 | 25.52× faster |
| isclose | 3 elements | 13,242.9 | 506.0 | 26.17× faster |
| unique | 3 elements | 7,270.0 | 275.2 | 26.42× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,522.5 | 534.5 | 27.17× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,250.0 | 514.5 | 27.70× faster |
| std | 3 elements | 9,420.8 | 281.9 | 33.42× faster |
| allclose | 3 elements | 15,428.0 | 349.6 | 44.13× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,139.4 | 857.0 | 49.17× faster |
| unique: axis=0, return index | 8 × 2 | 32,170.5 | 647.3 | 49.70× faster |
| unique: axis=0, return counts | 8 × 2 | 38,809.4 | 665.2 | 58.34× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,699.2 | 866.8 | 59.64× faster |
| cross | 3 elements | 14,940.5 | 126.7 | 117.92× faster |
| 3D vector cross product | pre-existing rows | 14,982.1 | 126.7 | 118.25× faster |
| Array protocol: repr | 3 int64 elements | 19,246.5 | 101.1 | 190.37× faster |
| coplanar | 4 points | 19,616.7 | 68.5 | 286.38× faster |
| coplanar | 1,024 points | 1,086,710.1 | 1,699.0 | 639.62× faster |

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

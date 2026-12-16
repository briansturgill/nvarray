# nvarray full benchmark (x86_64, linux)

**2026-12-15 17:07 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1932/1997**
Median nvarray vs NumPy: **2.64× faster** · Average nvarray vs NumPy: **4.70× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| right shift **NumPy wins** | 1,024 elements | 777.0 | 1,729.3 | 2.23× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 797.7 | 1,674.2 | 2.10× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,152.9 | 12,479.9 | 2.03× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,792.5 | 3,339.0 | 1.86× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 818.0 | 1,352.1 | 1.65× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,795.3 | 12,580.8 | 1.61× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,233.4 | 3,261.5 | 1.46× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,491.2 | 2,157.1 | 1.45× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 825.5 | 1,181.1 | 1.43× slower |
| count nonzero **NumPy wins** | 1,024 elements | 784.6 | 1,104.6 | 1.41× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,072.0 | 2,861.5 | 1.38× slower |
| logical not **NumPy wins** | 1,024 elements | 1,068.8 | 1,397.4 | 1.31× slower |
| true divide **NumPy wins** | 1,024 elements | 947.4 | 1,235.9 | 1.30× slower |
| divide **NumPy wins** | 1,024 elements | 949.1 | 1,235.9 | 1.30× slower |
| not equal **NumPy wins** | 1,024 elements | 559.4 | 719.3 | 1.29× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,106.6 | 15,061.6 | 1.24× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,067.5 | 7,531.0 | 1.24× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,136.5 | 7,568.5 | 1.23× slower |
| left shift **NumPy wins** | 1,024 elements | 674.2 | 797.0 | 1.18× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 818.4 | 960.7 | 1.17× slower |
| isfinite **NumPy wins** | 1,024 elements | 618.4 | 724.0 | 1.17× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 15,009.9 | 17,375.1 | 1.16× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,407.3 | 1,618.5 | 1.15× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 582.5 | 663.4 | 1.14× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 851.6 | 957.7 | 1.12× slower |
| Output reuse: greater equal **NumPy wins** | 512 × 3, float64 | 833.1 | 933.9 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,633.0 | 20,847.5 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,594.5 | 20,720.0 | 1.11× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 663.8 | 738.1 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,080.5 | 18,940.5 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,146.0 | 18,950.5 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,337.5 | 29,051.5 | 1.10× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,402.0 | 69,820.4 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,265.5 | 28,823.5 | 1.10× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,690.7 | 14,943.8 | 1.09× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 523.6 | 570.5 | 1.09× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 608.6 | 663.1 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,103.5 | 18,544.0 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,067.0 | 29,280.5 | 1.08× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,498.2 | 69,619.9 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,219.5 | 18,568.5 | 1.08× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 521.4 | 562.1 | 1.08× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 740.0 | 793.4 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 82.2 | 87.6 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.5 | 87.8 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 81.9 | 86.8 | 1.06× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,788.5 | 20,841.0 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,507.0 | 28,934.5 | 1.05× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,413.5 | 1,486.1 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.6 | 87.8 | 1.05× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,990.5 | 18,861.5 | 1.05× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 20,053.0 | 21,004.5 | 1.05× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,047.0 | 18,892.0 | 1.05× slower |
| remainder **NumPy wins** | 1,024 elements | 8,056.6 | 8,340.5 | 1.04× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 639.3 | 658.1 | 1.03× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 509.4 | 522.9 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.8 | 47.9 | 1.02× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 649.1 | 663.0 | 1.02× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 651.7 | 662.9 | 1.02× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 654.4 | 664.0 | 1.01× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 655.0 | 663.3 | 1.01× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,980.6 | 69,815.7 | 1.01× slower |
| vecdot **NumPy wins** | 1,024 elements | 842.6 | 849.5 | 1.01× slower |
| Output reuse: arcsin **NumPy wins** | 8 × 3, float64 | 522.5 | 526.1 | 1.01× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,545.7 | 2,550.9 | 1.00× slower |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,490.0 | 18,472.0 | 1.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,520.0 | 18,494.5 | 1.00× faster |
| Output reuse: signbit | 512 × 3, float64 | 599.3 | 597.1 | 1.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,925.1 | 69,649.4 | 1.00× faster |
| integer operator.not equal | 1,024 elements, int64 | 662.3 | 658.1 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 47.2 | 46.7 | 1.01× faster |
| power | 1,024 elements | 16,699.2 | 16,423.3 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,642.4 | 22,116.4 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,084.1 | 24,345.2 | 1.03× faster |
| integer remainder | 1,024 elements, int64 | 8,375.8 | 8,123.0 | 1.03× faster |
| integer mod | 1,024 elements, int64 | 8,375.7 | 8,114.4 | 1.03× faster |
| Output reuse: log1p | 8 × 3, float64 | 561.8 | 543.0 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,020.3 | 60,819.6 | 1.04× faster |
| integer operator.less | 1,024 elements, int64 | 682.0 | 658.1 | 1.04× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 883.0 | 851.5 | 1.04× faster |
| Output reuse: isnan | 512 × 3, float64 | 631.6 | 607.6 | 1.04× faster |
| Output reuse: log2 | 8 × 3, float64 | 552.2 | 531.1 | 1.04× faster |
| Output reuse: expm1 | 8 × 3, float64 | 545.9 | 525.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,722.5 | 16,979.5 | 1.04× faster |
| integer operator.greater | 1,024 elements, int64 | 1,074.1 | 1,028.9 | 1.04× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,912.5 | 3,740.2 | 1.05× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,495.3 | 8,114.8 | 1.05× faster |
| Output reuse: trunc | 512 × 3, float64 | 760.5 | 720.7 | 1.06× faster |
| integer operator.less equal | 1,024 elements, int64 | 698.3 | 658.8 | 1.06× faster |
| pow | 1,024 elements | 19,215.9 | 18,114.2 | 1.06× faster |
| unique | 1,024 elements | 10,821.6 | 10,159.2 | 1.07× faster |
| isinf | 1,024 elements | 586.3 | 550.3 | 1.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,638.0 | 3,413.5 | 1.07× faster |
| mod | 1,024 elements | 10,234.5 | 9,566.9 | 1.07× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 878.0 | 820.0 | 1.07× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.7 | 132.0 | 1.07× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,133.6 | 65,827.6 | 1.08× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,326.3 | 2,149.1 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 36,308.5 | 33,517.0 | 1.08× faster |
| Output reuse: less equal | 512 × 3, float64 | 839.9 | 773.5 | 1.09× faster |
| divmod | 1,024 elements | 10,179.0 | 9,353.2 | 1.09× faster |
| in-place mod | 1,024 elements | 9,178.0 | 8,429.0 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,712.5 | 2,484.4 | 1.09× faster |
| trunc | 1,024 elements | 643.4 | 588.5 | 1.09× faster |
| Array method: tolist | 3 elements | 124.7 | 113.1 | 1.10× faster |
| Array method: tolist | 1,024 elements | 13,940.2 | 12,618.1 | 1.10× faster |
| Array method: transpose | 1,024 elements | 233.1 | 210.7 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 288.3 | 259.5 | 1.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,273.5 | 4,727.0 | 1.12× faster |
| power | 3 elements | 428.8 | 383.8 | 1.12× faster |
| mod | 3 elements | 395.5 | 352.2 | 1.12× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,664.0 | 3,259.5 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.9 | 121.2 | 1.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,973.5 | 3,502.5 | 1.13× faster |
| linalg.norm | 1,024 elements | 1,296.4 | 1,141.9 | 1.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,855.0 | 3,392.5 | 1.14× faster |
| Array method: tobytes | 1,024 elements | 230.2 | 202.4 | 1.14× faster |
| fmin.different | 1,024 elements | 695.5 | 610.1 | 1.14× faster |
| Output reuse: degrees | 8 × 3, float64 | 400.7 | 351.2 | 1.14× faster |
| remainder | 3 elements | 389.8 | 341.3 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.5 | 120.1 | 1.14× faster |
| logical and | 1,024 elements | 1,595.2 | 1,388.6 | 1.15× faster |
| normalize | 1,024 elements | 2,909.1 | 2,530.7 | 1.15× faster |
| fmin | 1,024 elements | 754.3 | 654.0 | 1.15× faster |
| Output reuse: log10 | 8 × 3, float64 | 616.1 | 533.0 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 140.1 | 120.7 | 1.16× faster |
| bincount | 1,024 elements | 1,322.7 | 1,138.8 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 140.3 | 120.7 | 1.16× faster |
| floor divide | 1,024 elements | 8,912.1 | 7,666.0 | 1.16× faster |
| Array method: transpose | 3 elements | 238.7 | 205.2 | 1.16× faster |
| around.decimals | 1,024 elements | 3,568.0 | 3,064.8 | 1.16× faster |
| less equal | 1,024 elements | 528.9 | 452.4 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,583.3 | 1,349.5 | 1.17× faster |
| signbit | 1,024 elements | 542.5 | 460.9 | 1.18× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,365.4 | 15,602.7 | 1.18× faster |
| Array method: ravel | 3 elements | 139.8 | 118.3 | 1.18× faster |
| less | 1,024 elements | 531.5 | 448.7 | 1.18× faster |
| logical xor | 1,024 elements | 1,593.0 | 1,338.3 | 1.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,771.5 | 1,488.0 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,726.0 | 3,124.5 | 1.19× faster |
| round.decimals | 1,024 elements | 3,658.1 | 3,062.5 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.0 | 148.0 | 1.20× faster |
| trunc | 3 elements | 377.3 | 315.3 | 1.20× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 774.8 | 647.1 | 1.20× faster |
| maximum | 1,024 elements | 693.3 | 578.1 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,742.0 | 3,097.0 | 1.21× faster |
| Array method: tobytes | 3 elements | 106.7 | 87.8 | 1.22× faster |
| integer divmod | 1,024 elements, int64 | 10,195.7 | 8,364.0 | 1.22× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 493.4 | 404.7 | 1.22× faster |
| operator.divmod | 1,024 elements | 10,271.8 | 8,416.6 | 1.22× faster |
| square | 3 elements | 376.2 | 308.2 | 1.22× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,427.4 | 1,167.5 | 1.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,823.5 | 4,761.0 | 1.22× faster |
| equal | 1,024 elements | 560.5 | 457.6 | 1.22× faster |
| greater equal | 1,024 elements | 555.6 | 452.0 | 1.23× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,120.2 | 14,704.2 | 1.23× faster |
| isnan | 1,024 elements | 565.8 | 459.1 | 1.23× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,309.4 | 16,422.9 | 1.24× faster |
| Output reuse: square | 8 × 3, float64 | 384.1 | 309.1 | 1.24× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,989.7 | 52,291.7 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,099.9 | 2,483.4 | 1.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,272.0 | 2,608.5 | 1.25× faster |
| bitwise and | 1,024 elements | 679.9 | 541.9 | 1.25× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,078.7 | 858.5 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,642.0 | 2,898.0 | 1.26× faster |
| integer minimum | 1,024 elements, int64 | 677.3 | 538.7 | 1.26× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 676.3 | 536.1 | 1.26× faster |
| floor divide | 3 elements | 396.1 | 313.7 | 1.26× faster |
| Output reuse: trunc | 8 × 3, float64 | 387.5 | 306.8 | 1.26× faster |
| Output reuse: round | 512 × 3, float64 | 1,382.6 | 1,086.6 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,538.9 | 9,824.8 | 1.28× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,690.5 | 2,876.0 | 1.28× faster |
| fmax | 1,024 elements | 802.6 | 624.9 | 1.28× faster |
| greater | 1,024 elements | 576.8 | 446.5 | 1.29× faster |
| add | 1,024 elements | 731.8 | 565.9 | 1.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,928.5 | 5,356.0 | 1.29× faster |
| in-place power | 1,024 elements | 841.5 | 650.0 | 1.29× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,954.4 | 45,514.0 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,829.0 | 2,955.5 | 1.30× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,846.0 | 6,037.0 | 1.30× faster |
| Array method: astype | 1,024 elements | 842.3 | 647.9 | 1.30× faster |
| Output reuse: floor | 512 × 3, float64 | 767.4 | 587.4 | 1.31× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,438.5 | 5,648.0 | 1.32× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,283.4 | 973.4 | 1.32× faster |
| pow | 3 elements | 505.6 | 383.4 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,184.8 | 9,993.8 | 1.32× faster |
| Arguments: bincount weights | 512 elements | 1,085.9 | 821.9 | 1.32× faster |
| Output reuse: ceil | 512 × 3, float64 | 780.1 | 589.1 | 1.32× faster |
| square | 1,024 elements | 649.1 | 489.9 | 1.32× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 56,457.5 | 42,586.0 | 1.33× faster |
| Arguments: astype dtype | 8 × 3, float64 | 361.2 | 272.1 | 1.33× faster |
| Array method: reshape | 1,024 elements | 208.4 | 156.9 | 1.33× faster |
| Output reuse: square | 512 × 3, float64 | 782.8 | 588.2 | 1.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,528.0 | 2,648.0 | 1.33× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,401.0 | 1,800.2 | 1.33× faster |
| random.randint | 1,024 elements | 11,645.9 | 8,724.4 | 1.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,694.0 | 3,516.0 | 1.34× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,057.3 | 9,728.0 | 1.34× faster |
| Output reuse: rint | 512 × 3, float64 | 786.1 | 585.6 | 1.34× faster |
| integer absolute | 1,024 elements, int64 | 599.0 | 445.6 | 1.34× faster |
| Output reuse: arccos | 8 × 3, float64 | 526.3 | 390.6 | 1.35× faster |
| Output reuse: sign | 512 × 3, float64 | 1,722.0 | 1,276.5 | 1.35× faster |
| sqrt | 1,024 elements | 1,156.9 | 857.0 | 1.35× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 913.0 | 676.0 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.8 | 116.8 | 1.35× faster |
| Output reuse: isfinite | 512 × 3, float64 | 689.7 | 509.5 | 1.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,560.5 | 2,628.5 | 1.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,890.5 | 2,871.5 | 1.35× faster |
| integer multiply | 1,024 elements, int64 | 723.4 | 533.8 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,139.5 | 6,734.0 | 1.36× faster |
| Output reuse: divide | 512 × 3, float64 | 1,453.8 | 1,070.7 | 1.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.5 | 3,378.0 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.4 | 116.2 | 1.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,833.5 | 2,807.0 | 1.37× faster |
| Output reuse: sinh | 8 × 3, float64 | 719.1 | 526.1 | 1.37× faster |
| Output reuse: cos | 8 × 3, float64 | 525.5 | 382.8 | 1.37× faster |
| rint | 1,024 elements | 637.8 | 463.7 | 1.38× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,407.3 | 1,022.5 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 935.5 | 677.5 | 1.38× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,547.8 | 1,844.1 | 1.38× faster |
| integer abs | 1,024 elements, int64 | 615.8 | 445.4 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 2,567.5 | 1,857.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,192.5 | 2,300.5 | 1.39× faster |
| hypot | 1,024 elements | 9,091.4 | 6,538.8 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,880.0 | 3,506.0 | 1.39× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,186.3 | 851.6 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,432.5 | 4,597.0 | 1.40× faster |
| integer maximum | 1,024 elements, int64 | 737.6 | 527.0 | 1.40× faster |
| sign | 1,024 elements | 1,193.9 | 852.5 | 1.40× faster |
| operator.floordiv | 1,024 elements | 8,329.7 | 5,941.6 | 1.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,121.0 | 2,927.0 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 8,376.8 | 5,948.6 | 1.41× faster |
| random.seed | seed value | 1,384.2 | 981.4 | 1.41× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,194.7 | 3,667.0 | 1.42× faster |
| Array method: ravel | 1,024 elements | 163.8 | 115.6 | 1.42× faster |
| Output reuse: sin | 8 × 3, float64 | 544.6 | 384.2 | 1.42× faster |
| repeat | 1,024 elements | 2,840.5 | 2,002.9 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,586.0 | 2,527.0 | 1.42× faster |
| squeeze | 1 × 3 | 286.4 | 201.6 | 1.42× faster |
| Output reuse: tan | 8 × 3, float64 | 545.7 | 383.4 | 1.42× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 2,332.5 | 1,637.0 | 1.42× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,188.5 | 12,059.0 | 1.43× faster |
| ceil | 1,024 elements | 604.1 | 423.6 | 1.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 628.0 | 440.0 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,091.0 | 764.0 | 1.43× faster |
| Array method: prod | 1,024 elements | 1,719.4 | 1,203.3 | 1.43× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,252.1 | 874.3 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,639.0 | 3,237.0 | 1.43× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,181.9 | 824.3 | 1.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,748.7 | 3,311.9 | 1.43× faster |
| subtract | 1,024 elements | 746.6 | 519.6 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 980.0 | 682.0 | 1.44× faster |
| floor | 1,024 elements | 602.3 | 418.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,900.5 | 6,853.0 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,966.0 | 2,743.5 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,768.5 | 2,595.5 | 1.45× faster |
| Output reuse: log | 512 × 3, float64 | 8,852.1 | 6,089.4 | 1.45× faster |
| float64 | scalar 1,024 | 132.3 | 90.9 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,036.5 | 3,460.0 | 1.46× faster |
| nonzero | 1,024 elements | 2,956.6 | 2,029.4 | 1.46× faster |
| invert | 1,024 elements | 558.2 | 383.1 | 1.46× faster |
| integer negative | 1,024 elements, int64 | 557.8 | 382.2 | 1.46× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 541.3 | 370.6 | 1.46× faster |
| float64 | scalar 3 | 131.9 | 90.3 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,728.5 | 2,547.5 | 1.46× faster |
| Output reuse: floor divide | 8 × 3, float64 | 846.8 | 578.1 | 1.46× faster |
| interp | 1,024 elements | 7,348.1 | 5,005.9 | 1.47× faster |
| Output reuse: invert | 512 × 3, int64 | 649.9 | 442.7 | 1.47× faster |
| frombuffer.writable | 1,024 elements | 251.6 | 170.9 | 1.47× faster |
| Output reuse: exp | 512 × 3, float64 | 8,671.2 | 5,889.4 | 1.47× faster |
| take | 1,024 elements | 2,302.6 | 1,563.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,354.5 | 2,272.5 | 1.48× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,272.5 | 11,700.0 | 1.48× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,103.2 | 746.8 | 1.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,036.0 | 4,751.0 | 1.48× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,537.9 | 1,037.6 | 1.48× faster |
| sqrt out | 512 elements | 782.3 | 525.8 | 1.49× faster |
| bitwise not | 1,024 elements | 570.1 | 383.1 | 1.49× faster |
| bitwise invert | 1,024 elements | 570.5 | 383.0 | 1.49× faster |
| integer subtract | 1,024 elements, int64 | 655.7 | 439.2 | 1.49× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,441.0 | 11,671.5 | 1.49× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,984.5 | 15,380.0 | 1.49× faster |
| Output reuse: remainder | 8 × 3, float64 | 813.8 | 544.4 | 1.49× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,702.5 | 2,475.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,377.0 | 2,925.0 | 1.50× faster |
| fromiter | 1,024 elements | 19,914.1 | 13,285.2 | 1.50× faster |
| Array method: reshape | 3 elements | 208.4 | 139.0 | 1.50× faster |
| atleast 1d | 1,024 elements | 247.5 | 164.8 | 1.50× faster |
| Output reuse: power | 8 × 3, float64 | 1,047.1 | 696.8 | 1.50× faster |
| Arguments: fromiter count | 512 Python integers | 10,422.4 | 6,929.9 | 1.50× faster |
| multiply | 1,024 elements | 781.3 | 518.9 | 1.51× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,628.5 | 3,069.5 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,721.0 | 2,467.5 | 1.51× faster |
| interp.periodic | 1,024 elements | 38,081.6 | 25,247.5 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,298.0 | 14,781.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,125.0 | 6,031.5 | 1.51× faster |
| integer operator.invert | 1,024 elements, int64 | 570.7 | 376.7 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,286.5 | 6,128.0 | 1.52× faster |
| atleast 1d | 3 elements | 249.1 | 164.3 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,103.5 | 15,230.0 | 1.52× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,054.2 | 693.3 | 1.52× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,056.9 | 1,352.4 | 1.52× faster |
| frombuffer | 3 elements | 249.5 | 163.3 | 1.53× faster |
| integer operator.greater equal | 1,024 elements, int64 | 1,225.2 | 801.9 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,738.5 | 14,845.0 | 1.53× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 3,602.0 | 2,351.5 | 1.53× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,271.5 | 830.0 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,307.0 | 14,508.0 | 1.54× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,282.5 | 831.5 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,833.0 | 1,188.0 | 1.54× faster |
| frombuffer | 1,024 elements | 249.6 | 161.6 | 1.54× faster |
| Output reuse: logical not | 8 × 3, float64 | 399.4 | 258.5 | 1.55× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,695.5 | 1,097.0 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,749.0 | 11,482.5 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.4 | 303.8 | 1.55× faster |
| iterable | 1,024 elements | 130.4 | 84.1 | 1.55× faster |
| integer divide | 1,024 elements, int64 | 2,411.7 | 1,553.6 | 1.55× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,643.0 | 6,210.0 | 1.55× faster |
| integer true divide | 1,024 elements, int64 | 2,413.6 | 1,553.5 | 1.55× faster |
| iterable | 3 elements | 130.1 | 83.7 | 1.55× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 857.1 | 551.3 | 1.55× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,847.0 | 6,332.5 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 467.5 | 300.5 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,759.5 | 14,597.5 | 1.56× faster |
| integer operator.negative | 1,024 elements, int64 | 586.5 | 375.6 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,914.0 | 12,093.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,723.0 | 1,100.5 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 771.0 | 491.4 | 1.57× faster |
| concatenate | 3 elements | 580.9 | 370.0 | 1.57× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,682.7 | 2,344.2 | 1.57× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,323.2 | 16,717.6 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,085.5 | 3,227.5 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,015.0 | 2,536.0 | 1.58× faster |
| integer operator.multiply | 1,024 elements, int64 | 830.0 | 523.9 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,476.0 | 5,972.0 | 1.59× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,913.2 | 2,465.8 | 1.59× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,299.5 | 16,568.8 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,917.5 | 2,466.0 | 1.59× faster |
| zeros | 1,024 elements | 288.5 | 181.6 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,488.5 | 14,092.0 | 1.60× faster |
| Arguments: fromiter count | 8 Python integers | 696.5 | 436.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,021.5 | 11,894.5 | 1.60× faster |
| flatnonzero | 1,024 elements | 3,403.0 | 2,126.2 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,043.5 | 2,524.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,757.5 | 1,096.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,541.5 | 2,831.5 | 1.60× faster |
| concatenate | 1,024 elements | 1,056.4 | 658.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,536.0 | 11,545.0 | 1.61× faster |
| frombuffer.writable | 3 elements | 262.5 | 163.4 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,906.0 | 12,377.5 | 1.61× faster |
| flip | 3 elements | 416.5 | 257.7 | 1.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,167.7 | 16,787.2 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,289.0 | 2,032.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,165.5 | 12,445.0 | 1.62× faster |
| flip | 1,024 elements | 417.7 | 257.5 | 1.62× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,497.0 | 1,537.2 | 1.62× faster |
| Arguments: take clip | 8 × 3, float64 | 1,120.1 | 689.2 | 1.63× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 716.6 | 440.7 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,954.5 | 3,046.0 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,526.0 | 11,992.0 | 1.63× faster |
| logical or | 1,024 elements | 1,599.6 | 981.4 | 1.63× faster |
| ndim | 1,024 elements | 180.4 | 110.6 | 1.63× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,568.0 | 960.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,573.0 | 6,436.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,971.0 | 13,979.5 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 392.9 | 238.9 | 1.64× faster |
| zeros | 3 elements | 171.2 | 103.9 | 1.65× faster |
| ndim | 3 elements | 180.2 | 109.2 | 1.65× faster |
| nvarray | 3 elements | 171.1 | 103.3 | 1.66× faster |
| log | 1,024 elements | 6,076.2 | 3,666.2 | 1.66× faster |
| empty | 3 elements | 168.9 | 101.9 | 1.66× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,539.0 | 928.5 | 1.66× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,634.9 | 3,398.1 | 1.66× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,555.5 | 934.5 | 1.66× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,420.5 | 2,051.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,110.0 | 12,053.5 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,808.5 | 1,083.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,513.0 | 906.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,377.0 | 2,020.5 | 1.67× faster |
| integer operator.subtract | 1,024 elements, int64 | 674.7 | 402.7 | 1.68× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,113.1 | 662.8 | 1.68× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,544.0 | 916.0 | 1.69× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,539.5 | 2,083.3 | 1.70× faster |
| diagonal | 32 × 32 | 611.9 | 357.6 | 1.71× faster |
| diagonal | 1 × 3 | 614.6 | 358.8 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,637.0 | 954.5 | 1.72× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 951.5 | 553.5 | 1.72× faster |
| copysign | 1,024 elements | 1,263.3 | 734.8 | 1.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,658.5 | 964.5 | 1.72× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,203.6 | 1,281.5 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,193.0 | 5,346.0 | 1.72× faster |
| empty | 1,024 elements | 202.4 | 117.7 | 1.72× faster |
| where(condition): 1d | 8 elements | 384.9 | 223.5 | 1.72× faster |
| copysign | 3 elements | 395.8 | 229.8 | 1.72× faster |
| multiply | 3 elements | 377.7 | 218.7 | 1.73× faster |
| Output reuse: negative | 512 × 3, float64 | 766.4 | 442.5 | 1.73× faster |
| indices | 32 × 32 | 3,193.8 | 1,843.9 | 1.73× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,308.0 | 755.0 | 1.73× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,146.7 | 661.5 | 1.73× faster |
| exp | 1,024 elements | 6,022.0 | 3,464.3 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,063.0 | 2,902.0 | 1.74× faster |
| bitwise or | 1,024 elements | 680.2 | 389.5 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,618.5 | 926.0 | 1.75× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,668.5 | 954.5 | 1.75× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,113.2 | 635.9 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 2,089.5 | 1,192.5 | 1.75× faster |
| subtract | 3 elements | 368.7 | 209.9 | 1.76× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,160.0 | 659.6 | 1.76× faster |
| size | 3 elements | 220.9 | 125.4 | 1.76× faster |
| fromiter | 3 elements | 550.6 | 312.4 | 1.76× faster |
| size | 1,024 elements | 219.2 | 124.3 | 1.76× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,276.0 | 723.5 | 1.76× faster |
| add | 3 elements | 370.3 | 209.8 | 1.77× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,656.5 | 938.5 | 1.77× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,280.0 | 725.0 | 1.77× faster |
| Output reuse: clip | 512 × 3, float64 | 2,583.8 | 1,462.2 | 1.77× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,626.0 | 919.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,801.0 | 2,710.5 | 1.77× faster |
| Output reuse: stack | 512 × 3, float64 | 7,288.8 | 4,114.9 | 1.77× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,886.0 | 2,758.0 | 1.77× faster |
| var | 1,024 elements | 10,457.6 | 5,899.6 | 1.77× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,048.5 | 2,283.5 | 1.77× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,035.8 | 584.1 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,871.0 | 1,614.5 | 1.78× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,099.2 | 2,303.3 | 1.78× faster |
| Arguments: take clip | 512 × 3, float64 | 2,540.0 | 1,427.1 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,407.0 | 6,408.0 | 1.78× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 425.5 | 239.0 | 1.78× faster |
| empty like | 3 elements | 280.7 | 157.6 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,627.0 | 912.5 | 1.78× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 427.0 | 239.0 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,726.5 | 965.5 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,973.5 | 2,780.0 | 1.79× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 421.0 | 235.0 | 1.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,981.0 | 2,222.0 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,395.0 | 14,719.0 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,351.5 | 752.5 | 1.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,996.0 | 2,223.0 | 1.80× faster |
| Output reuse: add | 512 × 3, float64 | 1,052.7 | 584.2 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,229.0 | 2,346.5 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,166.5 | 2,864.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,329.5 | 736.5 | 1.81× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,302.5 | 720.0 | 1.81× faster |
| bitwise xor | 1,024 elements | 674.3 | 372.7 | 1.81× faster |
| Arguments: tobytes order | 512 × 3, float64 | 936.5 | 517.5 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 432.4 | 238.9 | 1.81× faster |
| fabs | 3 elements | 361.0 | 199.3 | 1.81× faster |
| fmax | 3 elements | 426.9 | 235.4 | 1.81× faster |
| Output reuse: radians | 8 × 3, float64 | 400.2 | 220.5 | 1.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,940.0 | 14,289.5 | 1.82× faster |
| fmin | 3 elements | 427.0 | 235.1 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,344.0 | 2,940.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,315.0 | 722.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,176.5 | 645.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,333.5 | 731.0 | 1.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,314.5 | 14,419.5 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,413.0 | 2,415.5 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,447.0 | 13,363.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,341.0 | 733.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,854.0 | 4,837.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,571.0 | 2,495.5 | 1.83× faster |
| Output reuse: take | 8 × 3, float64 | 1,653.6 | 901.5 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,325.0 | 720.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,133.0 | 2,780.5 | 1.85× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,167.5 | 2,255.0 | 1.85× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,874.5 | 14,527.0 | 1.85× faster |
| abs | 1,024 elements | 588.3 | 318.0 | 1.85× faster |
| Array protocol: unpickle | 3 int64 elements | 2,885.1 | 1,558.9 | 1.85× faster |
| Array method: max | 1,024 elements | 745.6 | 402.7 | 1.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,388.0 | 13,170.5 | 1.85× faster |
| column stack | 1,024 elements | 2,650.1 | 1,431.1 | 1.85× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,208.0 | 2,271.5 | 1.85× faster |
| atleast 2d | 3 elements | 473.4 | 255.0 | 1.86× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,401.0 | 754.5 | 1.86× faster |
| atleast 2d | 1,024 elements | 476.0 | 256.0 | 1.86× faster |
| absolute | 1,024 elements | 612.7 | 329.4 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,355.5 | 727.5 | 1.86× faster |
| sinh | 3 elements | 395.9 | 212.4 | 1.86× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 994.1 | 532.9 | 1.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,240.0 | 2,269.5 | 1.87× faster |
| in-place floor divide | 1,024 elements | 2,169.5 | 1,161.0 | 1.87× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 434.5 | 232.5 | 1.87× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 446.0 | 238.5 | 1.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,195.5 | 2,242.5 | 1.87× faster |
| array | 3 elements | 345.2 | 184.3 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,645.0 | 2,479.5 | 1.87× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,327.5 | 708.0 | 1.88× faster |
| arctan2 | 3 elements | 402.7 | 214.7 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,690.0 | 4,633.0 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,355.5 | 722.0 | 1.88× faster |
| arcsinh | 3 elements | 401.7 | 213.9 | 1.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,123.0 | 2,193.5 | 1.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,203.5 | 2,235.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,372.5 | 2,323.5 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,338.0 | 2,303.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,830.5 | 2,557.0 | 1.89× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,316.0 | 1,223.5 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,759.5 | 2,513.5 | 1.89× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,211.5 | 1,167.0 | 1.90× faster |
| var | 3 elements | 8,921.7 | 4,706.3 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,850.0 | 2,556.5 | 1.90× faster |
| rint | 3 elements | 359.3 | 189.2 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,871.5 | 2,564.5 | 1.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,654.5 | 2,450.0 | 1.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,376.5 | 723.5 | 1.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,791.5 | 3,569.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,422.0 | 746.5 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,599.5 | 2,412.5 | 1.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,962.5 | 2,599.5 | 1.91× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,174.2 | 614.8 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,911.0 | 10,417.0 | 1.91× faster |
| logical xor | 3 elements | 372.3 | 194.5 | 1.91× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,001.0 | 522.5 | 1.92× faster |
| integer add | 1,024 elements, int64 | 677.5 | 353.4 | 1.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,785.5 | 2,495.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,280.5 | 2,227.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,848.5 | 2,522.0 | 1.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,637.5 | 12,808.5 | 1.92× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,231.5 | 640.0 | 1.92× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 392.9 | 204.1 | 1.93× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 982.0 | 509.5 | 1.93× faster |
| log1p | 3 elements | 378.7 | 196.4 | 1.93× faster |
| sin out | 8 elements | 430.0 | 223.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,925.0 | 10,331.0 | 1.93× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 469.4 | 243.3 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,198.0 | 9,936.0 | 1.93× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,054.4 | 1,062.6 | 1.93× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,164.5 | 2,671.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,646.0 | 2,397.5 | 1.94× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,405.0 | 724.5 | 1.94× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,023.5 | 527.5 | 1.94× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,959.0 | 2,554.0 | 1.94× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,336.0 | 688.0 | 1.94× faster |
| Array method: all | 1,024 elements | 1,354.2 | 696.1 | 1.95× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,346.5 | 692.0 | 1.95× faster |
| logical or | 3 elements | 376.3 | 193.1 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,037.5 | 1,558.5 | 1.95× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,005.0 | 2,566.5 | 1.95× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,435.0 | 735.5 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,163.0 | 9,814.0 | 1.95× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,417.0 | 725.5 | 1.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,909.0 | 3,024.5 | 1.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,996.5 | 12,766.0 | 1.96× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,162.0 | 2,124.5 | 1.96× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,122.5 | 2,101.5 | 1.96× faster |
| expm1 | 3 elements | 373.9 | 190.6 | 1.96× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 4,346.0 | 2,215.0 | 1.96× faster |
| fmin.different | 3 elements | 389.8 | 198.5 | 1.96× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,390.0 | 707.0 | 1.97× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,962.5 | 2,015.0 | 1.97× faster |
| 2D vector subtraction | pre-existing rows | 395.4 | 201.0 | 1.97× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 476.8 | 242.2 | 1.97× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.2 | 202.2 | 1.97× faster |
| Output reuse: divide | 8 × 3, float64 | 644.9 | 327.2 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,220.5 | 1,631.5 | 1.97× faster |
| 3D vector addition | pre-existing rows | 398.7 | 201.9 | 1.97× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,142.0 | 578.0 | 1.98× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,131.0 | 571.5 | 1.98× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,046.0 | 528.3 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,648.5 | 2,347.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,666.5 | 4,879.5 | 1.98× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,357.0 | 1,694.5 | 1.98× faster |
| Array method: copy | 3 elements | 251.3 | 126.8 | 1.98× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,421.5 | 717.0 | 1.98× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,837.0 | 2,944.0 | 1.98× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,401.0 | 706.5 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 398.4 | 200.9 | 1.98× faster |
| integer operator.add | 1,024 elements, int64 | 681.0 | 343.3 | 1.98× faster |
| 3D vector subtraction | pre-existing rows | 396.0 | 199.6 | 1.98× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,381.0 | 696.0 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,428.5 | 2,231.0 | 1.98× faster |
| negative | 1,024 elements | 588.7 | 296.4 | 1.99× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,216.5 | 4,639.5 | 1.99× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,372.0 | 1,695.0 | 1.99× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,138.0 | 572.0 | 1.99× faster |
| nvarray | 1,024 elements | 330.8 | 166.2 | 1.99× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,831.5 | 2,929.0 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 292.7 | 147.0 | 1.99× faster |
| log10 | 3 elements | 385.3 | 193.3 | 1.99× faster |
| minimum | 1,024 elements | 1,616.9 | 809.6 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,138.5 | 569.5 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,414.5 | 707.5 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,426.0 | 11,715.0 | 2.00× faster |
| Array method: flatten | 3 elements | 256.0 | 127.9 | 2.00× faster |
| degrees | 3 elements | 328.9 | 164.3 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,625.0 | 811.5 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,392.0 | 695.0 | 2.00× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,924.1 | 2,457.9 | 2.00× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,849.0 | 14,396.3 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,759.5 | 1,375.5 | 2.01× faster |
| bincount | 3 elements | 382.6 | 190.7 | 2.01× faster |
| empty like | 1,024 elements | 312.3 | 155.5 | 2.01× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,155.5 | 575.0 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,350.5 | 11,617.0 | 2.01× faster |
| divide | 3 elements | 357.4 | 177.8 | 2.01× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,459.0 | 725.5 | 2.01× faster |
| log | 3 elements | 372.7 | 185.3 | 2.01× faster |
| array split | 1,024 elements | 5,801.4 | 2,883.8 | 2.01× faster |
| true divide | 3 elements | 357.3 | 177.5 | 2.01× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,108.5 | 550.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,263.5 | 1,618.0 | 2.02× faster |
| 2D vector addition | pre-existing rows | 398.6 | 197.6 | 2.02× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,997.5 | 2,467.0 | 2.03× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,521.9 | 1,738.4 | 2.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,210.5 | 3,558.0 | 2.03× faster |
| arctan | 3 elements | 372.9 | 183.9 | 2.03× faster |
| deg2rad | 3 elements | 329.2 | 162.3 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,658.0 | 2,787.5 | 2.03× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,334.0 | 1,149.5 | 2.03× faster |
| log2 | 3 elements | 377.7 | 186.0 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,630.5 | 801.5 | 2.03× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,511.3 | 2,709.0 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,373.5 | 2,148.5 | 2.04× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,361.0 | 668.5 | 2.04× faster |
| operator.xor | 1,024 elements | 729.0 | 357.8 | 2.04× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 459.5 | 225.5 | 2.04× faster |
| rad2deg | 3 elements | 334.2 | 163.9 | 2.04× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,918.5 | 1,430.0 | 2.04× faster |
| Output reuse: add | 8 × 3, float64 | 651.4 | 318.8 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,690.0 | 2,293.5 | 2.04× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,164.0 | 569.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,950.0 | 11,208.0 | 2.05× faster |
| radians | 3 elements | 334.5 | 163.3 | 2.05× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,376.0 | 671.0 | 2.05× faster |
| Arguments: bincount weights | 8 elements | 574.2 | 280.0 | 2.05× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,283.0 | 2,574.5 | 2.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,789.0 | 3,794.5 | 2.05× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,392.3 | 678.2 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,398.5 | 2,142.0 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,198.5 | 1,557.0 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,008.0 | 977.0 | 2.06× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,176.5 | 572.0 | 2.06× faster |
| arange | 1,024 elements | 677.3 | 329.1 | 2.06× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,430.0 | 693.2 | 2.06× faster |
| arcsin | 3 elements | 372.7 | 180.5 | 2.06× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,154.0 | 558.5 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,138.5 | 11,188.5 | 2.07× faster |
| Output reuse: subtract | 8 × 3, float64 | 652.3 | 315.4 | 2.07× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,163.5 | 562.5 | 2.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,436.8 | 693.2 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,450.5 | 1,664.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,731.5 | 1,799.0 | 2.07× faster |
| Output reuse: multiply | 8 × 3, float64 | 650.9 | 313.4 | 2.08× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,160.0 | 558.5 | 2.08× faster |
| cumprod | 1,024 elements | 5,257.7 | 2,528.9 | 2.08× faster |
| exp | 3 elements | 375.5 | 180.4 | 2.08× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 762.1 | 365.9 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,354.5 | 2,569.5 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,481.5 | 1,668.5 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,251.5 | 1,557.5 | 2.09× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 765.1 | 366.4 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,519.0 | 1,683.0 | 2.09× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 764.9 | 365.1 | 2.10× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,200.3 | 5,822.8 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,749.0 | 2,743.5 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,811.0 | 3,247.5 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,410.0 | 672.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,892.5 | 2,807.5 | 2.10× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,090.0 | 1,472.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,838.5 | 3,254.5 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,592.0 | 2,184.0 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,432.0 | 680.5 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,401.5 | 665.5 | 2.11× faster |
| integer pow | 3 elements, int64 | 363.6 | 172.6 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,864.0 | 2,307.5 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,997.5 | 947.5 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,959.0 | 1,403.5 | 2.11× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,578.0 | 1,696.0 | 2.11× faster |
| signbit | 3 elements | 370.0 | 175.1 | 2.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,917.0 | 3,746.5 | 2.11× faster |
| integer floor divide | 3 elements, int64 | 384.0 | 181.7 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,728.5 | 2,707.5 | 2.12× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,713.4 | 2,698.2 | 2.12× faster |
| Output reuse: concatenate | 8 × 3, float64 | 848.7 | 400.8 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,973.0 | 1,403.5 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,903.0 | 1,369.0 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,687.0 | 2,207.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,355.5 | 2,520.5 | 2.12× faster |
| where(condition): 2d | 8 × 2 | 703.0 | 330.8 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,224.5 | 10,921.0 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,199.0 | 563.5 | 2.13× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,197.5 | 562.5 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,813.0 | 851.0 | 2.13× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,389.5 | 2,060.0 | 2.13× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,189.5 | 558.0 | 2.13× faster |
| prod | 1,024 elements | 2,439.5 | 1,143.6 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,649.5 | 1,709.5 | 2.13× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,451.8 | 5,832.4 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,638.5 | 1,703.0 | 2.14× faster |
| operator.divmod | 3 elements | 1,057.1 | 494.7 | 2.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,589.0 | 1,679.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,567.0 | 2,135.5 | 2.14× faster |
| arange | 3 elements | 355.6 | 166.2 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,497.0 | 2,098.0 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,726.5 | 2,668.5 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,539.0 | 10,958.5 | 2.15× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,030.0 | 1,408.5 | 2.15× faster |
| Output reuse: sign | 8 × 3, float64 | 403.8 | 187.4 | 2.15× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,545.5 | 2,107.0 | 2.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,181.5 | 547.5 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,521.0 | 2,558.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,951.5 | 3,215.0 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,316.5 | 1,993.0 | 2.17× faster |
| Output reuse: ceil | 8 × 3, float64 | 385.4 | 177.8 | 2.17× faster |
| Output reuse: signbit | 8 × 3, float64 | 379.4 | 174.7 | 2.17× faster |
| split | 1,024 elements | 6,345.5 | 2,920.0 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.5 | 1,789.5 | 2.18× faster |
| Array method: copy | 1,024 elements | 423.4 | 194.2 | 2.18× faster |
| Output reuse: floor | 8 × 3, float64 | 385.9 | 176.9 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,589.5 | 2,103.5 | 2.18× faster |
| integer remainder | 3 elements, int64 | 387.4 | 177.5 | 2.18× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,196.0 | 1,922.5 | 2.18× faster |
| integer mod | 3 elements, int64 | 387.1 | 177.3 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,821.5 | 1,749.5 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,317.5 | 1,518.5 | 2.18× faster |
| copy | 3 elements | 428.0 | 195.9 | 2.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,898.0 | 1,326.0 | 2.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,181.5 | 540.0 | 2.19× faster |
| Output reuse: isfinite | 8 × 3, float64 | 399.0 | 182.3 | 2.19× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,934.0 | 12,297.6 | 2.19× faster |
| arcsinh | 1,024 elements | 16,990.9 | 7,755.7 | 2.19× faster |
| Output reuse: sqrt | 8 × 3, float64 | 375.6 | 171.3 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,231.0 | 10,593.5 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,139.0 | 10,550.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,880.0 | 3,592.0 | 2.19× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,167.5 | 531.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,123.0 | 1,419.5 | 2.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,492.5 | 2,039.5 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,439.0 | 652.5 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,589.5 | 1,626.5 | 2.21× faster |
| Output reuse: invert | 8 × 3, int64 | 375.1 | 169.8 | 2.21× faster |
| bitwise xor | 3 elements | 364.5 | 165.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,979.5 | 4,961.5 | 2.21× faster |
| right shift | 3 elements | 365.7 | 165.0 | 2.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,266.0 | 1,922.5 | 2.22× faster |
| sqrt out | 8 elements | 370.6 | 166.9 | 2.22× faster |
| Output reuse: isinf | 8 × 3, float64 | 394.9 | 177.8 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,114.5 | 22,559.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,432.5 | 644.0 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,013.5 | 1,354.5 | 2.22× faster |
| isinf | 3 elements | 377.8 | 169.7 | 2.23× faster |
| floor | 3 elements | 338.6 | 152.0 | 2.23× faster |
| bitwise or | 3 elements | 365.9 | 164.2 | 2.23× faster |
| bitwise and | 3 elements | 365.6 | 164.0 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,299.5 | 1,479.5 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,944.0 | 2,216.5 | 2.23× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,179.0 | 528.5 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,594.5 | 1,611.0 | 2.23× faster |
| Output reuse: isnan | 8 × 3, float64 | 393.4 | 176.3 | 2.23× faster |
| searchsorted | 1,024 elements | 13,740.0 | 6,156.4 | 2.23× faster |
| isnan | 3 elements | 379.3 | 169.9 | 2.23× faster |
| integer power | 3 elements, int64 | 364.1 | 162.8 | 2.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,585.5 | 1,603.0 | 2.24× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,960.0 | 2,216.0 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,746.0 | 780.0 | 2.24× faster |
| Arguments: interp period | 512 elements | 17,617.4 | 7,857.6 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,891.5 | 1,735.0 | 2.24× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,197.0 | 2,317.0 | 2.24× faster |
| Output reuse: rint | 8 × 3, float64 | 392.3 | 174.8 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,415.0 | 630.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,013.5 | 2,232.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,201.0 | 534.0 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,876.5 | 22,617.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,414.0 | 628.5 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,083.0 | 925.0 | 2.25× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,424.3 | 631.9 | 2.25× faster |
| integer equal | 3 elements, int64 | 365.0 | 161.8 | 2.26× faster |
| ceil | 3 elements | 339.3 | 150.3 | 2.26× faster |
| hypot | 3 elements | 376.8 | 166.8 | 2.26× faster |
| where(condition): 1d | 512 elements | 1,474.5 | 652.6 | 2.26× faster |
| Output reuse: positive | 8 × 3, float64 | 387.1 | 171.3 | 2.26× faster |
| integer not equal | 3 elements, int64 | 365.0 | 161.4 | 2.26× faster |
| isfinite | 3 elements | 382.7 | 169.2 | 2.26× faster |
| integer greater equal | 3 elements, int64 | 366.8 | 162.1 | 2.26× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,842.5 | 2,139.0 | 2.26× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,205.5 | 532.0 | 2.27× faster |
| array split | 3 elements | 5,131.3 | 2,264.4 | 2.27× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,158.5 | 511.0 | 2.27× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,167.0 | 514.5 | 2.27× faster |
| array equiv | 1,024 elements | 1,952.2 | 860.6 | 2.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,804.0 | 2,116.5 | 2.27× faster |
| integer less equal | 3 elements, int64 | 368.5 | 162.3 | 2.27× faster |
| integer greater | 3 elements, int64 | 366.5 | 161.4 | 2.27× faster |
| integer divmod | 3 elements, int64 | 1,004.3 | 441.9 | 2.27× faster |
| Output reuse: abs | 8 × 3, float64 | 390.7 | 171.9 | 2.27× faster |
| argmax | 1,024 elements | 1,178.9 | 518.2 | 2.27× faster |
| left shift | 3 elements | 372.8 | 163.7 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 720.0 | 315.5 | 2.28× faster |
| integer less | 3 elements, int64 | 368.9 | 161.4 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,210.0 | 529.0 | 2.29× faster |
| isneginf | 1,024 elements | 1,750.0 | 763.7 | 2.29× faster |
| tan | 3 elements | 346.2 | 151.0 | 2.29× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 828.6 | 361.4 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,945.0 | 1,720.5 | 2.29× faster |
| not equal | 3 elements | 377.1 | 164.3 | 2.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,824.0 | 5,581.5 | 2.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,940.0 | 2,148.5 | 2.30× faster |
| Output reuse: right shift | 8 × 3, int64 | 789.5 | 343.2 | 2.30× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,280.4 | 1,425.0 | 2.30× faster |
| squared distance | 1,024 elements | 1,703.1 | 739.7 | 2.30× faster |
| less equal | 3 elements | 376.8 | 163.5 | 2.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,587.5 | 688.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,970.0 | 1,720.5 | 2.31× faster |
| Output reuse: round | 8 × 3, float64 | 925.7 | 401.1 | 2.31× faster |
| Array method: min | 1,024 elements | 1,184.8 | 512.7 | 2.31× faster |
| array equal | 1,024 elements | 1,646.9 | 712.6 | 2.31× faster |
| less | 3 elements | 378.8 | 163.9 | 2.31× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,186.0 | 512.5 | 2.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,619.5 | 2,859.5 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,155.0 | 2,225.5 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 737.5 | 318.0 | 2.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,009.0 | 2,159.5 | 2.32× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,347.0 | 580.5 | 2.32× faster |
| greater equal | 3 elements | 379.1 | 163.2 | 2.32× faster |
| Array method: astype | 3 elements | 334.5 | 143.7 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,367.0 | 587.0 | 2.33× faster |
| integer power | 1,024 elements, int64 | 2,383.4 | 1,022.3 | 2.33× faster |
| integer pow | 1,024 elements, int64 | 2,382.9 | 1,021.9 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,365.5 | 585.0 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,493.4 | 11,349.6 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,530.0 | 654.0 | 2.34× faster |
| cos | 3 elements | 347.5 | 148.5 | 2.34× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,857.5 | 1,644.5 | 2.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,743.0 | 1,166.5 | 2.35× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,199.0 | 509.5 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,683.5 | 1,140.0 | 2.35× faster |
| integer multiply | 3 elements, int64 | 364.5 | 154.8 | 2.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,838.5 | 1,205.0 | 2.36× faster |
| integer add | 3 elements, int64 | 364.1 | 154.5 | 2.36× faster |
| minimum | 3 elements | 386.5 | 163.9 | 2.36× faster |
| maximum | 3 elements | 390.0 | 165.3 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,998.0 | 8,474.5 | 2.36× faster |
| split | 3 elements | 5,599.8 | 2,372.9 | 2.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,470.0 | 1,470.0 | 2.36× faster |
| Output reuse: fabs | 8 × 3, float64 | 401.6 | 170.1 | 2.36× faster |
| integer subtract | 3 elements, int64 | 366.0 | 154.8 | 2.36× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,379.4 | 1,851.9 | 2.36× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,344.5 | 568.5 | 2.36× faster |
| 3D vector component-wise division | pre-existing rows | 385.5 | 162.9 | 2.37× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,192.0 | 503.5 | 2.37× faster |
| greater | 3 elements | 384.7 | 162.3 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,321.5 | 556.0 | 2.38× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,339.5 | 563.5 | 2.38× faster |
| unravel index | 3 elements | 744.3 | 313.1 | 2.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,195.5 | 502.0 | 2.38× faster |
| sin | 3 elements | 347.3 | 145.7 | 2.38× faster |
| 2D vector component-wise division | pre-existing rows | 385.0 | 161.3 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,804.0 | 8,268.0 | 2.40× faster |
| Output reuse: negative | 8 × 3, float64 | 408.0 | 170.3 | 2.40× faster |
| operator.floordiv | 3 elements | 416.2 | 173.6 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 681.0 | 284.0 | 2.40× faster |
| unique: return counts | 512 elements | 13,116.2 | 5,469.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,910.5 | 2,047.0 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,288.5 | 537.0 | 2.40× faster |
| Array method: flatten | 1,024 elements | 445.4 | 185.5 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,130.0 | 2,136.5 | 2.40× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,358.5 | 565.5 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,306.0 | 8,034.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,928.5 | 11,204.0 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,407.5 | 585.5 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,347.0 | 560.0 | 2.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,180.0 | 490.5 | 2.41× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 758.0 | 315.0 | 2.41× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,371.0 | 569.5 | 2.41× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,964.0 | 2,476.5 | 2.41× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,428.5 | 593.0 | 2.41× faster |
| transpose | 16 × 64 | 366.1 | 151.9 | 2.41× faster |
| nonzero | 3 elements | 504.2 | 209.1 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,353.0 | 561.0 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 410.6 | 170.2 | 2.41× faster |
| logical and | 3 elements | 375.7 | 155.6 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,868.5 | 7,397.5 | 2.42× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 676.5 | 280.0 | 2.42× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,202.5 | 497.5 | 2.42× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,281.6 | 529.9 | 2.42× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,360.5 | 562.5 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,772.5 | 1,146.0 | 2.42× faster |
| copy | 1,024 elements | 663.0 | 273.7 | 2.42× faster |
| Output reuse: left shift | 8 × 3, int64 | 772.6 | 317.9 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,338.0 | 550.5 | 2.43× faster |
| integer operator.power | 1,024 elements, int64 | 2,387.5 | 981.8 | 2.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,802.5 | 738.0 | 2.44× faster |
| Array protocol: pickle | 3 int64 elements | 4,440.2 | 1,817.3 | 2.44× faster |
| transpose | 1 × 3 | 364.6 | 149.0 | 2.45× faster |
| shape | 1,024 elements | 203.7 | 83.2 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,364.0 | 557.0 | 2.45× faster |
| isscalar | 1,024 elements | 674.3 | 275.3 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,548.5 | 2,265.0 | 2.45× faster |
| shape | 3 elements | 203.9 | 83.2 | 2.45× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,403.0 | 5,050.0 | 2.46× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,357.5 | 552.5 | 2.46× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,613.4 | 1,062.6 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,413.5 | 7,882.0 | 2.46× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 683.5 | 277.5 | 2.46× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,420.0 | 576.5 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,462.0 | 592.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,446.5 | 11,109.5 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,863.0 | 1,158.5 | 2.47× faster |
| Array protocol: iter | 1,024 int64 elements | 28,756.1 | 11,634.5 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,566.5 | 2,248.5 | 2.48× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,948.5 | 1,189.5 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,314.0 | 10,604.0 | 2.48× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,365.5 | 549.5 | 2.48× faster |
| isscalar | 3 elements | 675.8 | 271.8 | 2.49× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,425.0 | 572.5 | 2.49× faster |
| Output reuse: vecdot | 8 × 3, float64 | 935.1 | 375.5 | 2.49× faster |
| arctan | 1,024 elements | 6,216.4 | 2,494.8 | 2.49× faster |
| operator.right shift | 3 elements | 394.5 | 158.3 | 2.49× faster |
| divmod | 3 elements | 955.3 | 383.2 | 2.49× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 574.6 | 230.2 | 2.50× faster |
| equal | 3 elements | 408.5 | 163.6 | 2.50× faster |
| result type | 3 elements | 183.9 | 73.6 | 2.50× faster |
| Output reuse: hypot | 8 × 3, float64 | 825.1 | 330.1 | 2.50× faster |
| reshape | 1,024 elements | 623.3 | 249.2 | 2.50× faster |
| log1p | 1,024 elements | 8,336.1 | 3,328.6 | 2.50× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,526.9 | 1,406.4 | 2.51× faster |
| arcsin | 1,024 elements | 6,205.7 | 2,474.1 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,332.0 | 531.0 | 2.51× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,396.9 | 955.5 | 2.51× faster |
| integer operator.bitwise or | 3 elements, int64 | 395.1 | 157.5 | 2.51× faster |
| integer operator.greater equal | 3 elements, int64 | 404.5 | 161.2 | 2.51× faster |
| result type | 1,024 elements | 184.0 | 73.3 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,973.0 | 10,720.0 | 2.52× faster |
| invert | 3 elements | 330.1 | 131.1 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,406.0 | 558.0 | 2.52× faster |
| integer operator.power | 3 elements, int64 | 386.5 | 153.3 | 2.52× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,419.5 | 563.0 | 2.52× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,311.0 | 519.5 | 2.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 792.5 | 2.52× faster |
| integer positive | 3 elements, int64 | 332.5 | 131.7 | 2.52× faster |
| bitwise invert | 3 elements | 330.7 | 130.9 | 2.53× faster |
| matmul | 1,024 elements | 852.3 | 337.1 | 2.53× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,817.5 | 1,113.5 | 2.53× faster |
| bitwise not | 3 elements | 331.3 | 130.8 | 2.53× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,913.2 | 3,519.0 | 2.53× faster |
| operator.xor | 3 elements | 397.8 | 156.6 | 2.54× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,832.5 | 1,507.5 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,629.0 | 1,820.0 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 659.0 | 259.0 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,373.0 | 539.5 | 2.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,057.5 | 3,166.0 | 2.55× faster |
| random.rand | 3 elements | 514.9 | 202.3 | 2.55× faster |
| round.decimals | 3 elements | 2,301.7 | 903.5 | 2.55× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,447.5 | 568.0 | 2.55× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,413.5 | 554.5 | 2.55× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,413.0 | 554.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,365.0 | 2,098.5 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 957.5 | 374.0 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 973.0 | 380.0 | 2.56× faster |
| integer operator.less equal | 3 elements, int64 | 397.3 | 155.1 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,632.0 | 1,808.0 | 2.56× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,435.5 | 560.0 | 2.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 688.5 | 268.5 | 2.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,341.0 | 1,690.5 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 311.5 | 2.57× faster |
| Arguments: tobytes order | 8 × 3, float64 | 385.4 | 150.0 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 889.0 | 346.0 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 691.5 | 269.0 | 2.57× faster |
| Output reuse: take | 512 × 3, float64 | 3,771.9 | 1,467.0 | 2.57× faster |
| positive | 3 elements | 339.4 | 131.8 | 2.58× faster |
| integer absolute | 3 elements, int64 | 330.6 | 128.3 | 2.58× faster |
| integer abs | 3 elements, int64 | 330.7 | 128.3 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,331.5 | 2,066.5 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,243.5 | 2,032.0 | 2.58× faster |
| integer negative | 3 elements, int64 | 337.9 | 130.9 | 2.58× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 763.0 | 295.5 | 2.58× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 713.0 | 276.0 | 2.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,461.0 | 565.5 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,510.5 | 584.5 | 2.58× faster |
| Array method: min | 3 elements | 563.9 | 218.1 | 2.59× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,944.0 | 1,138.5 | 2.59× faster |
| integer minimum | 3 elements, int64 | 371.7 | 143.7 | 2.59× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,580.4 | 997.3 | 2.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,571.5 | 2,146.5 | 2.60× faster |
| sign | 3 elements | 342.9 | 132.1 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 974.5 | 375.0 | 2.60× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,443.5 | 1,709.5 | 2.60× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,081.5 | 6,946.5 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,397.5 | 1,688.5 | 2.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 69,630.0 | 26,709.5 | 2.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,122.0 | 1,580.5 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 905.0 | 347.0 | 2.61× faster |
| where | 1,024 elements | 1,768.4 | 677.1 | 2.61× faster |
| integer maximum | 3 elements, int64 | 372.1 | 142.3 | 2.61× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 953.6 | 364.6 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,135.0 | 433.5 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,616.5 | 1,762.5 | 2.62× faster |
| log2 | 1,024 elements | 7,420.5 | 2,830.6 | 2.62× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 55,039.0 | 20,969.0 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,458.5 | 555.5 | 2.63× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,572.0 | 598.5 | 2.63× faster |
| interp.unordered | 3 elements | 825.5 | 313.8 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,269.5 | 9,597.0 | 2.63× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,314.0 | 499.0 | 2.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,976.5 | 1,510.0 | 2.63× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,492.0 | 1,705.0 | 2.63× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,438.5 | 546.0 | 2.63× faster |
| integer operator.greater | 3 elements, int64 | 424.2 | 161.0 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 971.5 | 368.5 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,925.5 | 9,446.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,272.0 | 9,569.5 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,453.0 | 1,686.0 | 2.64× faster |
| diff | 1,024 elements | 2,258.9 | 854.9 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,666.5 | 2,144.5 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,536.5 | 9,281.5 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,455.0 | 1,685.0 | 2.64× faster |
| integer operator.equal | 3 elements, int64 | 408.8 | 154.6 | 2.64× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 685.5 | 259.0 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,709.5 | 2,157.0 | 2.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,403.5 | 530.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,397.0 | 2,037.5 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,829.5 | 2,953.5 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,727.0 | 2,159.5 | 2.65× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,486.5 | 560.5 | 2.65× faster |
| frombuffer.offset | 1,024 elements | 490.2 | 184.4 | 2.66× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,410.5 | 1,659.0 | 2.66× faster |
| operator.left shift | 3 elements | 416.1 | 156.4 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,367.0 | 513.5 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 973.5 | 365.5 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,480.0 | 555.5 | 2.66× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,224.7 | 3,461.4 | 2.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,810.0 | 2,179.5 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,688.0 | 2,132.5 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,840.5 | 2,935.5 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,479.5 | 1,676.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,776.0 | 9,260.0 | 2.68× faster |
| interp | 3 elements | 821.6 | 307.0 | 2.68× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,399.0 | 1,643.5 | 2.68× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 905.0 | 338.0 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 396.1 | 147.9 | 2.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,794.2 | 4,028.1 | 2.68× faster |
| arccos | 3 elements | 378.6 | 141.2 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 783.0 | 292.0 | 2.68× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,768.5 | 6,996.0 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 689.5 | 257.0 | 2.68× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,414.0 | 526.5 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,419.5 | 528.5 | 2.69× faster |
| around.decimals | 3 elements | 2,304.1 | 857.3 | 2.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,264.5 | 1,214.5 | 2.69× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,877.1 | 4,782.8 | 2.69× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 856.5 | 318.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,210.0 | 1,191.5 | 2.69× faster |
| in-place right shift | 1,024 elements | 1,405.5 | 521.5 | 2.70× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,539.0 | 6,862.0 | 2.70× faster |
| vstack | 1,024 elements | 2,459.5 | 910.3 | 2.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,378.0 | 510.0 | 2.70× faster |
| frombuffer.offset | 3 elements | 483.5 | 178.9 | 2.70× faster |
| Output reuse: argmax | 512 × 3, float64 | 5,014.4 | 1,854.8 | 2.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 899.0 | 332.5 | 2.70× faster |
| integer operator.subtract | 3 elements, int64 | 393.7 | 145.6 | 2.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 955.0 | 353.0 | 2.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,363.5 | 503.5 | 2.71× faster |
| integer operator.add | 3 elements, int64 | 393.5 | 145.3 | 2.71× faster |
| count nonzero | 3 elements | 270.1 | 99.7 | 2.71× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,920.5 | 1,447.0 | 2.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,786.5 | 1,397.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,293.5 | 1,215.0 | 2.71× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 862.5 | 318.0 | 2.71× faster |
| logical not | 3 elements | 350.1 | 128.9 | 2.72× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,059.0 | 7,002.0 | 2.72× faster |
| integer operator.not equal | 3 elements, int64 | 420.0 | 154.2 | 2.72× faster |
| integer operator.multiply | 3 elements, int64 | 393.7 | 144.4 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,763.5 | 1,378.5 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,553.5 | 1,667.0 | 2.73× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,448.5 | 530.2 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,318.0 | 1,580.0 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,599.5 | 1,682.0 | 2.73× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,268.9 | 829.6 | 2.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,188.0 | 1,165.5 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,182.0 | 1,528.5 | 2.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,586.0 | 1,671.5 | 2.74× faster |
| where(condition): 2d | 512 × 2 | 5,703.3 | 2,077.6 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,020.0 | 3,282.5 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,290.5 | 468.5 | 2.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,419.0 | 515.0 | 2.76× faster |
| integer operator.less | 3 elements, int64 | 426.7 | 154.7 | 2.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,601.0 | 1,666.5 | 2.76× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,537.5 | 556.5 | 2.76× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,589.0 | 575.0 | 2.76× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,830.5 | 1,385.0 | 2.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,878.0 | 1,401.5 | 2.77× faster |
| arccos | 1,024 elements | 6,350.4 | 2,293.4 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,842.5 | 1,387.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,674.0 | 2,045.0 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,568.0 | 2,006.0 | 2.78× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,623.0 | 584.5 | 2.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,915.0 | 2,129.5 | 2.78× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,060.9 | 741.7 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,325.5 | 2,274.5 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,357.5 | 1,565.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,418.0 | 2,304.5 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,306.0 | 2,262.5 | 2.79× faster |
| diag | 3 elements | 988.9 | 354.8 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 920.5 | 329.5 | 2.79× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,410.0 | 9,809.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,443.0 | 2,305.5 | 2.79× faster |
| sort | 3 elements, non-monotonic | 781.1 | 279.0 | 2.80× faster |
| 3D vector absolute value | pre-existing rows | 342.3 | 122.2 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,921.0 | 1,399.5 | 2.80× faster |
| dot | 1,024 elements | 657.3 | 234.4 | 2.80× faster |
| sqrt | 3 elements | 332.2 | 118.4 | 2.81× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,518.5 | 540.5 | 2.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 944.0 | 336.0 | 2.81× faster |
| reshape | 3 elements | 652.8 | 231.9 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,528.0 | 1,959.5 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,995.0 | 1,415.5 | 2.82× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,362.0 | 482.5 | 2.82× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,159.5 | 6,780.0 | 2.83× faster |
| integer operator.invert | 3 elements, int64 | 349.9 | 123.8 | 2.83× faster |
| 2D vector absolute value | pre-existing rows | 342.0 | 121.0 | 2.83× faster |
| argmin | 1,024 elements | 1,161.4 | 410.9 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,338.5 | 472.5 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,462.5 | 515.0 | 2.84× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,580.4 | 3,359.1 | 2.85× faster |
| column stack | 3 elements | 1,627.2 | 570.0 | 2.85× faster |
| isposinf | 1,024 elements | 2,181.0 | 763.6 | 2.86× faster |
| 3D vector unary plus | pre-existing rows | 354.2 | 124.0 | 2.86× faster |
| fliplr | 1,024 elements | 347.4 | 121.6 | 2.86× faster |
| integer operator.positive | 3 elements, int64 | 352.4 | 123.3 | 2.86× faster |
| Arguments: index range | 512 × 3, float64 | 27,054.5 | 9,463.6 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,425.5 | 498.5 | 2.86× faster |
| fliplr | 3 elements | 346.1 | 121.0 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,655.0 | 1,625.5 | 2.86× faster |
| 2D vector unary plus | pre-existing rows | 353.6 | 123.4 | 2.87× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,574.0 | 1,595.5 | 2.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,557.5 | 1,589.5 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,560.5 | 1,937.5 | 2.87× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,377.5 | 1,176.5 | 2.87× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,493.0 | 519.5 | 2.87× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,498.0 | 521.0 | 2.88× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,493.5 | 519.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,425.5 | 1,189.5 | 2.88× faster |
| negative | 3 elements | 349.2 | 121.2 | 2.88× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,002.5 | 694.5 | 2.88× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,503.0 | 521.0 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,960.5 | 1,372.5 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,475.5 | 510.0 | 2.89× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,551.5 | 536.0 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,415.5 | 488.5 | 2.90× faster |
| integer operator.negative | 3 elements, int64 | 359.0 | 123.8 | 2.90× faster |
| diag | 32 elements | 1,289.8 | 444.6 | 2.90× faster |
| integer operator.absolute | 3 elements, int64 | 351.0 | 120.8 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,408.0 | 484.5 | 2.91× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,553.0 | 533.5 | 2.91× faster |
| abs | 3 elements | 348.1 | 119.5 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,362.0 | 467.5 | 2.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,527.5 | 4,631.5 | 2.92× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,590.0 | 544.0 | 2.92× faster |
| ptp | 1,024 elements | 2,432.4 | 830.4 | 2.93× faster |
| expm1 | 1,024 elements | 7,431.8 | 2,534.8 | 2.93× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,055.0 | 5,121.5 | 2.94× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,561.5 | 530.5 | 2.94× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,638.5 | 5,304.0 | 2.95× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,875.4 | 635.5 | 2.95× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 677.6 | 229.2 | 2.96× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,507.5 | 509.5 | 2.96× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 593.1 | 200.3 | 2.96× faster |
| integer positive | 1,024 elements, int64 | 595.0 | 200.8 | 2.96× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,035.0 | 348.7 | 2.97× faster |
| Array method: prod | 3 elements | 621.7 | 209.2 | 2.97× faster |
| vstack | 3 elements | 1,774.5 | 597.1 | 2.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,473.0 | 495.5 | 2.97× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,546.0 | 1,192.5 | 2.97× faster |
| operator.matmul | 1,024 elements | 883.5 | 297.1 | 2.97× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,520.0 | 510.5 | 2.98× faster |
| squared length | 1,024 elements | 683.7 | 229.5 | 2.98× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,592.5 | 1,198.5 | 3.00× faster |
| Output reuse: radians | 512 × 3, float64 | 2,426.6 | 808.9 | 3.00× faster |
| around | 1,024 elements | 1,331.8 | 443.8 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,412.0 | 470.5 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,579.0 | 525.0 | 3.01× faster |
| tan | 1,024 elements | 8,141.3 | 2,700.1 | 3.02× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,491.1 | 1,155.9 | 3.02× faster |
| inner | 1,024 elements | 866.4 | 286.6 | 3.02× faster |
| Output reuse: minimum | 8 × 3, float64 | 669.3 | 221.2 | 3.03× faster |
| array equiv | 3 elements | 1,465.6 | 484.2 | 3.03× faster |
| flatnonzero | 3 elements | 894.8 | 295.3 | 3.03× faster |
| broadcast arrays | 3 elements | 1,078.5 | 355.8 | 3.03× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,472.0 | 5,102.0 | 3.03× faster |
| Output reuse: maximum | 8 × 3, float64 | 667.2 | 219.0 | 3.05× faster |
| integer divide | 3 elements, int64 | 904.2 | 296.7 | 3.05× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,263.5 | 414.2 | 3.05× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,529.0 | 501.0 | 3.05× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,027.4 | 664.0 | 3.05× faster |
| bool | scalar 3 | 255.7 | 83.7 | 3.05× faster |
| broadcast arrays | 1,024 elements | 1,092.0 | 357.3 | 3.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,376.0 | 450.0 | 3.06× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,522.1 | 497.2 | 3.06× faster |
| bool | scalar 1,024 | 255.7 | 83.4 | 3.07× faster |
| in-place bitwise or | 1,024 elements | 1,253.5 | 407.5 | 3.08× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,784.8 | 3,180.1 | 3.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,593.0 | 6,994.0 | 3.09× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,096.0 | 4,884.0 | 3.09× faster |
| in-place mod | 3 elements | 1,027.0 | 332.0 | 3.09× faster |
| integer true divide | 3 elements, int64 | 919.2 | 296.6 | 3.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,389.0 | 448.0 | 3.10× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 367.6 | 118.5 | 3.10× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,680.0 | 9,552.5 | 3.11× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,969.0 | 2,239.5 | 3.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,473.5 | 473.0 | 3.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,410.5 | 451.5 | 3.12× faster |
| linspace: dtype=bool | 512 samples | 6,852.2 | 2,192.6 | 3.13× faster |
| eye | 2 × 2 | 1,044.9 | 333.8 | 3.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,488.5 | 4,307.5 | 3.13× faster |
| Output reuse: clip | 8 × 3, float64 | 1,914.3 | 610.5 | 3.14× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,084.1 | 4,486.9 | 3.14× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,411.5 | 6,812.0 | 3.14× faster |
| integer operator.true divide | 3 elements, int64 | 885.4 | 281.0 | 3.15× faster |
| linspace: dtype=float64 | 512 samples | 6,184.4 | 1,962.5 | 3.15× faster |
| 3D vector negation | pre-existing rows | 365.1 | 115.0 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,139.5 | 1,614.0 | 3.18× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,826.5 | 573.0 | 3.19× faster |
| linspace: dtype=int64 | 512 samples | 7,684.6 | 2,408.7 | 3.19× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,586.7 | 3,625.6 | 3.20× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,221.8 | 694.5 | 3.20× faster |
| 2D vector negation | pre-existing rows | 365.4 | 114.0 | 3.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,417.5 | 442.0 | 3.21× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,260.4 | 2,263.3 | 3.21× faster |
| integer operator.positive | 1,024 elements, int64 | 600.8 | 186.8 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,720.0 | 1,466.0 | 3.22× faster |
| in-place floor divide | 3 elements | 1,044.0 | 324.0 | 3.22× faster |
| full | 1,024 elements | 961.3 | 298.3 | 3.22× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,524.0 | 472.5 | 3.23× faster |
| Output reuse: fmin | 8 × 3, float64 | 679.9 | 210.6 | 3.23× faster |
| deg2rad | 1,024 elements | 1,736.0 | 537.7 | 3.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,409.5 | 436.5 | 3.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,632.0 | 1,432.0 | 3.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,372.0 | 424.0 | 3.24× faster |
| array equal | 3 elements | 1,280.5 | 395.7 | 3.24× faster |
| diff | 3 elements | 1,716.5 | 530.0 | 3.24× faster |
| radians | 1,024 elements | 1,746.8 | 539.3 | 3.24× faster |
| round | 1,024 elements | 1,300.3 | 401.1 | 3.24× faster |
| absolute | 3 elements | 408.2 | 125.8 | 3.24× faster |
| Output reuse: fmax | 8 × 3, float64 | 666.2 | 205.1 | 3.25× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,262.8 | 695.6 | 3.25× faster |
| trace | 32 × 32 | 1,016.2 | 311.0 | 3.27× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 671.3 | 204.9 | 3.28× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,576.5 | 481.0 | 3.28× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,416.2 | 736.5 | 3.28× faster |
| Array method: sum | 1,024 elements | 807.0 | 245.5 | 3.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,691.5 | 1,427.0 | 3.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,637.5 | 1,409.0 | 3.29× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,675.5 | 812.8 | 3.29× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,981.2 | 601.8 | 3.29× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,419.5 | 430.5 | 3.30× faster |
| moveaxis | 16 × 64 | 2,079.4 | 630.6 | 3.30× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,941.0 | 1,497.5 | 3.30× faster |
| moveaxis | 1 × 3 | 2,081.0 | 630.4 | 3.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,632.0 | 1,403.0 | 3.30× faster |
| linspace: retstep=True | 512 samples | 5,594.8 | 1,693.7 | 3.30× faster |
| log10 | 1,024 elements | 9,348.4 | 2,829.3 | 3.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,625.5 | 1,399.5 | 3.31× faster |
| full like | 1,024 elements | 1,131.2 | 341.6 | 3.31× faster |
| cumsum | 1,024 elements | 3,867.8 | 1,167.2 | 3.31× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,187.2 | 960.4 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,444.5 | 434.0 | 3.33× faster |
| Output reuse: not equal | 8 × 3, float64 | 655.0 | 196.7 | 3.33× faster |
| integer operator.bitwise and | 3 elements, int64 | 697.6 | 208.8 | 3.34× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,528.4 | 457.1 | 3.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,296.0 | 1,582.5 | 3.35× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,578.5 | 471.5 | 3.35× faster |
| all | 1,024 elements | 2,178.6 | 650.0 | 3.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,589.0 | 474.0 | 3.35× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,207.0 | 1,254.5 | 3.35× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,666.6 | 4,070.6 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,146.0 | 1,532.0 | 3.36× faster |
| distance | 1,024 elements | 2,552.5 | 759.0 | 3.36× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,906.3 | 566.4 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,219.5 | 1,250.5 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,899.0 | 1,451.5 | 3.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 696.8 | 206.3 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,129.5 | 1,218.5 | 3.39× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,144.3 | 927.5 | 3.39× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,735.5 | 1,691.5 | 3.39× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,715.5 | 1,389.5 | 3.39× faster |
| stack | 1,024 elements | 2,828.4 | 832.7 | 3.40× faster |
| rollaxis | 1 × 3 | 610.9 | 179.8 | 3.40× faster |
| trace | 1 × 3 | 998.9 | 293.2 | 3.41× faster |
| Output reuse: copysign | 8 × 3, float64 | 647.7 | 190.1 | 3.41× faster |
| Arguments: searchsorted right | 512 elements | 1,031.6 | 302.4 | 3.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,830.0 | 1,707.5 | 3.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,784.5 | 1,692.0 | 3.42× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,750.5 | 1,677.5 | 3.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,725.5 | 1,378.0 | 3.43× faster |
| Output reuse: equal | 8 × 3, float64 | 653.3 | 190.4 | 3.43× faster |
| Output reuse: stack | 8 × 3, float64 | 2,406.1 | 700.8 | 3.43× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,018.0 | 1,169.5 | 3.44× faster |
| Array method: max | 3 elements | 561.7 | 163.4 | 3.44× faster |
| rollaxis | 16 × 64 | 614.0 | 178.5 | 3.44× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,203.0 | 1,219.5 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,561.5 | 453.0 | 3.45× faster |
| Output reuse: positive | 512 × 3, float64 | 1,011.2 | 293.1 | 3.45× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 840.5 | 243.0 | 3.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,856.5 | 1,691.5 | 3.46× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,059.0 | 1,170.5 | 3.47× faster |
| eye | 32 × 32 | 1,498.0 | 431.5 | 3.47× faster |
| outer | 1,024 elements | 12,054.7 | 3,470.3 | 3.47× faster |
| Output reuse: less | 8 × 3, float64 | 654.2 | 188.2 | 3.48× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,029.5 | 6,037.0 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 13,406.0 | 3,846.5 | 3.49× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,547.3 | 443.2 | 3.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,862.0 | 1,392.5 | 3.49× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,213.8 | 1,777.8 | 3.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,644.0 | 5,608.0 | 3.50× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,400.9 | 684.1 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,794.0 | 3,644.0 | 3.51× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,560.4 | 444.0 | 3.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,202.5 | 1,192.5 | 3.52× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,394.0 | 395.5 | 3.52× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,673.0 | 1,323.0 | 3.53× faster |
| Output reuse: greater equal | 8 × 3, float64 | 666.6 | 188.5 | 3.54× faster |
| sin out | 512 elements | 4,018.8 | 1,136.3 | 3.54× faster |
| Arguments: index range | 8 × 3, float64 | 2,186.2 | 617.1 | 3.54× faster |
| in-place power | 3 elements | 489.0 | 138.0 | 3.54× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,189.0 | 335.0 | 3.55× faster |
| intp | scalar 3 | 289.7 | 81.4 | 3.56× faster |
| ravel multi index | 3 elements | 921.5 | 258.9 | 3.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,548.5 | 435.0 | 3.56× faster |
| take | 3 elements | 877.6 | 246.3 | 3.56× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,189.0 | 333.5 | 3.57× faster |
| in-place bitwise xor | 1,024 elements | 1,270.0 | 356.0 | 3.57× faster |
| int64 | scalar 3 | 289.4 | 81.1 | 3.57× faster |
| in-place bitwise and | 1,024 elements | 1,268.0 | 354.5 | 3.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,957.0 | 5,575.5 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,626.5 | 3,526.5 | 3.58× faster |
| Output reuse: cos | 512 × 3, float64 | 10,690.2 | 2,984.7 | 3.58× faster |
| sin | 1,024 elements | 6,796.8 | 1,897.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,763.0 | 3,839.5 | 3.58× faster |
| intp | scalar 1,024 | 291.9 | 81.4 | 3.59× faster |
| ix  | 1,024 elements | 1,925.2 | 536.6 | 3.59× faster |
| Arguments: unique equal nan | 512 elements | 11,876.5 | 3,309.1 | 3.59× faster |
| Array protocol: contains | 1,024 int64 elements | 1,971.7 | 548.5 | 3.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,073.0 | 6,130.5 | 3.60× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,574.0 | 5,984.5 | 3.60× faster |
| Output reuse: greater | 8 × 3, float64 | 678.3 | 188.1 | 3.61× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,521.0 | 421.5 | 3.61× faster |
| nanmin | 1,024 elements, finite/NaN | 2,906.7 | 803.9 | 3.62× faster |
| ix  | 3 elements | 1,883.6 | 520.4 | 3.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,134.6 | 866.0 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,460.0 | 3,715.5 | 3.62× faster |
| Output reuse: less equal | 8 × 3, float64 | 675.4 | 186.4 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,199.5 | 1,155.5 | 3.63× faster |
| nanmax | 1,024 elements, finite/NaN | 2,994.6 | 823.9 | 3.63× faster |
| int64 | scalar 1,024 | 294.2 | 80.9 | 3.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,497.0 | 1,786.5 | 3.64× faster |
| Array method: any | 3 elements | 1,194.3 | 327.7 | 3.64× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,005.0 | 549.1 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,596.0 | 3,449.0 | 3.65× faster |
| in-place left shift | 1,024 elements | 1,309.5 | 358.5 | 3.65× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,279.5 | 350.0 | 3.66× faster |
| cross | 1,024 × 3 | 23,524.9 | 6,431.2 | 3.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,910.0 | 3,799.0 | 3.66× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,480.5 | 404.0 | 3.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,890.5 | 3,776.0 | 3.68× faster |
| Output reuse: argmin | 8 × 3, float64 | 973.7 | 263.7 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,888.5 | 3,488.5 | 3.69× faster |
| Output reuse: sin | 512 × 3, float64 | 10,179.0 | 2,750.5 | 3.70× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,939.4 | 1,062.8 | 3.71× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,722.5 | 5,859.0 | 3.71× faster |
| cos | 1,024 elements | 7,592.7 | 2,042.2 | 3.72× faster |
| Output reuse: argmax | 8 × 3, float64 | 970.3 | 259.8 | 3.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 401.5 | 3.74× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,050.0 | 1,082.6 | 3.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,852.0 | 4,751.5 | 3.76× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,453.6 | 918.0 | 3.76× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 894.0 | 237.6 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,968.5 | 3,180.0 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 910.7 | 241.2 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,858.0 | 1,815.5 | 3.78× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,538.0 | 406.5 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,025.5 | 3,435.5 | 3.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,318.9 | 872.6 | 3.80× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,655.4 | 2,538.4 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,430.5 | 3,257.5 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,834.5 | 1,266.5 | 3.82× faster |
| expand dims | 1,024 elements | 1,250.6 | 327.2 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,342.0 | 3,479.0 | 3.84× faster |
| 2D vector addition | indexed row, tuple as right operand | 903.1 | 235.3 | 3.84× faster |
| amin | 1,024 elements | 1,523.1 | 395.2 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,214.0 | 3,162.0 | 3.86× faster |
| expand dims | 3 elements | 1,265.3 | 327.3 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,588.0 | 3,771.0 | 3.87× faster |
| Output reuse: tan | 512 × 3, float64 | 11,073.4 | 2,858.8 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,835.5 | 3,827.5 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,085.0 | 1,053.5 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,637.0 | 1,194.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,225.5 | 3,403.0 | 3.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,582.5 | 3,751.0 | 3.89× faster |
| degrees | 1,024 elements | 1,734.4 | 444.0 | 3.91× faster |
| argwhere | 1,024 elements | 5,321.1 | 1,360.8 | 3.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,590.5 | 3,219.0 | 3.91× faster |
| stack | 3 elements | 1,980.0 | 505.3 | 3.92× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,975.3 | 1,013.4 | 3.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,507.0 | 384.0 | 3.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,282.5 | 580.5 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,217.0 | 1,072.0 | 3.93× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,888.0 | 3,778.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,255.5 | 3,107.0 | 3.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,772.5 | 1,209.0 | 3.95× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 873.4 | 221.0 | 3.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,674.0 | 3,206.5 | 3.95× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,372.0 | 347.0 | 3.95× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,538.5 | 642.0 | 3.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,441.5 | 3,391.5 | 3.96× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,215.0 | 1,061.5 | 3.97× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 884.7 | 222.3 | 3.98× faster |
| rad2deg | 1,024 elements | 1,751.6 | 439.8 | 3.98× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,893.5 | 1,227.5 | 3.99× faster |
| broadcast shapes | 3 elements | 1,104.7 | 276.9 | 3.99× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,971.1 | 1,747.3 | 3.99× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,295.5 | 1,326.5 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,433.0 | 608.0 | 4.00× faster |
| identity | 2 × 2 | 1,412.2 | 352.6 | 4.01× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,144.5 | 1,034.0 | 4.01× faster |
| linspace: endpoint=False | 512 samples | 5,034.6 | 1,253.4 | 4.02× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 893.7 | 222.1 | 4.02× faster |
| broadcast shapes | 1,024 elements | 1,118.3 | 277.1 | 4.04× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,741.0 | 1,421.5 | 4.04× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,226.5 | 1,292.5 | 4.04× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 885.2 | 218.7 | 4.05× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,421.0 | 597.5 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,044.5 | 3,454.0 | 4.07× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,922.3 | 716.9 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,871.0 | 1,436.0 | 4.09× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,568.0 | 383.5 | 4.09× faster |
| Output reuse: sum | 512 × 3, float64 | 8,908.1 | 2,174.1 | 4.10× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,329.5 | 568.5 | 4.10× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,453.5 | 598.5 | 4.10× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,517.5 | 614.0 | 4.10× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 890.7 | 217.2 | 4.10× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,076.3 | 994.0 | 4.10× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 884.8 | 215.5 | 4.11× faster |
| 2D vector addition | indexed row, tuple as left operand | 913.8 | 222.4 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,080.0 | 3,425.0 | 4.11× faster |
| identity | 32 × 32 | 1,868.7 | 453.9 | 4.12× faster |
| full like | 3 elements | 871.3 | 211.5 | 4.12× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 915.8 | 222.3 | 4.12× faster |
| 3D vector addition | indexed row, tuple as right operand | 910.6 | 221.0 | 4.12× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 920.4 | 223.3 | 4.12× faster |
| broadcast to | 1,024 elements | 2,045.7 | 494.4 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,134.0 | 515.5 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,581.5 | 623.5 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,459.0 | 593.0 | 4.15× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,836.5 | 1,407.5 | 4.15× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,695.9 | 407.9 | 4.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,058.0 | 2,897.5 | 4.16× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,239.5 | 297.5 | 4.17× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 47,204.0 | 11,328.5 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,285.5 | 3,423.0 | 4.17× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,465.0 | 351.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,370.5 | 567.5 | 4.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,663.5 | 1,354.0 | 4.18× faster |
| broadcast to | 3 elements | 2,078.5 | 496.8 | 4.18× faster |
| full | 3 elements | 705.5 | 168.4 | 4.19× faster |
| fabs | 1,024 elements | 1,772.6 | 423.1 | 4.19× faster |
| 3D vector addition | indexed row, tuple as left operand | 938.3 | 223.6 | 4.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,541.5 | 604.5 | 4.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,478.5 | 589.0 | 4.21× faster |
| hstack | 1,024 elements | 2,149.5 | 510.6 | 4.21× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,263.5 | 537.5 | 4.21× faster |
| positive | 1,024 elements | 817.9 | 194.1 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,474.0 | 586.5 | 4.22× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,746.9 | 3,258.9 | 4.22× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 923.9 | 218.2 | 4.23× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,400.5 | 566.0 | 4.24× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,297.0 | 1,248.0 | 4.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,355.5 | 3,381.0 | 4.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,280.5 | 537.0 | 4.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,296.5 | 540.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,427.5 | 571.0 | 4.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,939.0 | 2,804.5 | 4.26× faster |
| repeat | 3 elements | 838.9 | 197.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,498.5 | 585.5 | 4.27× faster |
| Arguments: searchsorted right | 8 elements | 1,017.2 | 238.3 | 4.27× faster |
| clip | 1,024 elements | 2,480.3 | 580.2 | 4.27× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,262.0 | 529.0 | 4.28× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,741.8 | 407.1 | 4.28× faster |
| meshgrid | two 32-element vectors | 11,383.4 | 2,659.9 | 4.28× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 942.0 | 219.8 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,416.0 | 563.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,346.5 | 546.5 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,471.5 | 575.5 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,241.0 | 521.5 | 4.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,452.5 | 570.5 | 4.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,528.0 | 587.5 | 4.30× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,203.7 | 278.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,468.5 | 569.0 | 4.34× faster |
| amax | 1,024 elements | 1,521.5 | 350.4 | 4.34× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,288.5 | 1,215.0 | 4.35× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,343.0 | 537.5 | 4.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,631.5 | 603.5 | 4.36× faster |
| Array method: any | 1,024 elements | 1,438.3 | 329.4 | 4.37× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,486.0 | 1,711.9 | 4.37× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,252.6 | 286.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,367.5 | 539.5 | 4.39× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,605.5 | 593.5 | 4.39× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,998.5 | 683.0 | 4.39× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,104.5 | 478.0 | 4.40× faster |
| matmul | 3 elements | 748.9 | 169.4 | 4.42× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,630.5 | 593.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,247.0 | 505.5 | 4.45× faster |
| Array protocol: iter | 3 int64 elements | 681.3 | 153.1 | 4.45× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,380.0 | 534.0 | 4.46× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,365.0 | 529.0 | 4.47× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,299.0 | 514.0 | 4.47× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,404.5 | 536.8 | 4.48× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,753.5 | 391.4 | 4.48× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,404.0 | 536.5 | 4.48× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,430.0 | 540.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,379.0 | 529.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,386.5 | 530.5 | 4.50× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,249.4 | 277.7 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,406.0 | 534.0 | 4.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,132.5 | 1,360.0 | 4.51× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,555.0 | 566.5 | 4.51× faster |
| ravel multi index | 1,024 elements | 5,728.9 | 1,268.6 | 4.52× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,452.5 | 1,425.0 | 4.53× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,306.0 | 508.5 | 4.53× faster |
| vecdot | 3 elements | 706.7 | 155.7 | 4.54× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,430.5 | 314.5 | 4.55× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,272.0 | 499.5 | 4.55× faster |
| linalg.det | 32 × 32 | 9,666.1 | 2,121.6 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,207.5 | 484.0 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,214.5 | 484.5 | 4.57× faster |
| determinant | 32 × 32 | 9,608.8 | 2,098.7 | 4.58× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,506.0 | 547.0 | 4.58× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,425.5 | 310.5 | 4.59× faster |
| unique: return index | 512 elements | 14,812.7 | 3,224.1 | 4.59× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,424.0 | 527.0 | 4.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,403.0 | 522.0 | 4.60× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,728.0 | 592.5 | 4.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 16,267.5 | 3,531.5 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,896.0 | 1,061.5 | 4.61× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,902.5 | 6,264.5 | 4.61× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 937.7 | 203.1 | 4.62× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,932.0 | 6,263.5 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,691.5 | 582.5 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,826.0 | 1,259.5 | 4.63× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,923.2 | 415.5 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,599.5 | 561.5 | 4.63× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,239.5 | 483.5 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,594.0 | 559.0 | 4.64× faster |
| sinh | 1,024 elements | 13,901.6 | 2,993.7 | 4.64× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,386.0 | 513.5 | 4.65× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,558.5 | 550.0 | 4.65× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,431.5 | 522.5 | 4.65× faster |
| ones | 1,024 elements | 1,199.7 | 257.8 | 4.65× faster |
| Output reuse: std | 512 × 3, float64 | 30,633.5 | 6,581.1 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,419.0 | 519.5 | 4.66× faster |
| ones like | 1,024 elements | 1,380.5 | 296.2 | 4.66× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,747.5 | 1,017.5 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,347.5 | 502.0 | 4.68× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 680.6 | 145.2 | 4.69× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,945.3 | 414.8 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,801.5 | 2,515.0 | 4.69× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,349.0 | 500.5 | 4.69× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,660.0 | 565.5 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,001.5 | 1,273.0 | 4.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,305.2 | 699.6 | 4.72× faster |
| Output reuse: var | 512 × 3, float64 | 29,658.1 | 6,267.2 | 4.73× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,526.5 | 533.0 | 4.74× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,207.0 | 465.5 | 4.74× faster |
| interp.unordered | 1,024 elements | 61,313.8 | 12,899.4 | 4.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,496.0 | 525.0 | 4.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 703.0 | 147.7 | 4.76× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,629.5 | 552.0 | 4.76× faster |
| 2D vector subtraction | existing row, tuple as left operand | 701.4 | 147.2 | 4.76× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,578.0 | 539.5 | 4.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,109.5 | 650.5 | 4.78× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,292.2 | 1,107.0 | 4.78× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,594.0 | 542.5 | 4.78× faster |
| 2D vector addition | existing row, tuple as left operand | 701.0 | 146.5 | 4.78× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,789.0 | 582.5 | 4.79× faster |
| 2D vector addition | existing row, tuple as right operand | 693.9 | 144.9 | 4.79× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,502.0 | 522.0 | 4.79× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,335.6 | 2,154.5 | 4.80× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,492.5 | 519.5 | 4.80× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,162.5 | 242.0 | 4.80× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,568.3 | 6,348.3 | 4.82× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,641.2 | 2,001.9 | 4.82× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,307.0 | 479.0 | 4.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,573.5 | 1,364.5 | 4.82× faster |
| where | 3 elements | 833.5 | 172.9 | 4.82× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,837.0 | 588.5 | 4.82× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,092.0 | 5,199.5 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 518.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,728.5 | 565.0 | 4.83× faster |
| 2D vector subtraction | existing row, tuple as right operand | 690.8 | 142.9 | 4.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 698.2 | 144.4 | 4.84× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,599.5 | 537.5 | 4.84× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,372.5 | 489.5 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,649.0 | 545.5 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,148.0 | 1,266.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,372.5 | 488.0 | 4.86× faster |
| Arguments: std correction | 512 × 3, float64 | 30,820.6 | 6,337.9 | 4.86× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 716.5 | 147.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,515.0 | 515.5 | 4.88× faster |
| std | 1,024 elements | 10,905.4 | 2,233.6 | 4.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,483.0 | 508.5 | 4.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,592.5 | 530.5 | 4.89× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,698.0 | 756.2 | 4.89× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,938.0 | 600.0 | 4.90× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,766.7 | 6,068.3 | 4.91× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,164.7 | 6,352.4 | 4.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,262.0 | 1,072.5 | 4.91× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,236.5 | 455.5 | 4.91× faster |
| Arguments: var correction | 512 × 3, float64 | 29,849.0 | 6,076.7 | 4.91× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,343.5 | 273.5 | 4.91× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,391.3 | 1,097.0 | 4.91× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 684.5 | 139.2 | 4.92× faster |
| 3D vector subtraction | existing row, tuple as left operand | 728.9 | 148.2 | 4.92× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,114.9 | 6,118.8 | 4.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,624.5 | 1,140.5 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,843.0 | 576.0 | 4.94× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,032.0 | 614.0 | 4.94× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,686.5 | 544.0 | 4.94× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,519.5 | 510.0 | 4.94× faster |
| 3D vector addition | existing row, tuple as left operand | 732.5 | 147.8 | 4.96× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,508.5 | 506.0 | 4.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 735.7 | 148.4 | 4.96× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,890.4 | 583.0 | 4.96× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,541.5 | 512.5 | 4.96× faster |
| 3D vector subtraction | existing row, tuple as right operand | 724.4 | 146.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,190.5 | 1,247.5 | 4.96× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,717.0 | 547.0 | 4.97× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,049.0 | 1,215.5 | 4.98× faster |
| 3D vector addition | existing row, tuple as right operand | 729.1 | 146.4 | 4.98× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,133.7 | 628.4 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,324.5 | 464.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,672.0 | 533.5 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 730.1 | 145.5 | 5.02× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,753.0 | 548.5 | 5.02× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,201.8 | 637.9 | 5.02× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,865.1 | 769.9 | 5.02× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,668.0 | 1,725.4 | 5.02× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,391.5 | 476.0 | 5.02× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,076.0 | 611.5 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,319.0 | 1,255.5 | 5.03× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,597.0 | 514.5 | 5.05× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,251.0 | 1,040.0 | 5.05× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,432.0 | 481.5 | 5.05× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 710.3 | 140.4 | 5.06× faster |
| outer | 3 elements | 1,772.8 | 350.0 | 5.07× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,743.5 | 541.5 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,747.0 | 542.0 | 5.07× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,379.5 | 272.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,440.0 | 480.5 | 5.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,413.0 | 475.0 | 5.08× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,653.2 | 718.9 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,047.0 | 1,189.5 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,666.5 | 523.5 | 5.09× faster |
| Array method: mean | 1,024 elements | 2,269.3 | 444.6 | 5.10× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,978.0 | 1,170.5 | 5.11× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,745.7 | 537.2 | 5.11× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,191.5 | 233.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,164.5 | 1,205.0 | 5.12× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,596.5 | 507.5 | 5.12× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,183.0 | 231.0 | 5.12× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,128.4 | 801.4 | 5.15× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,206.5 | 234.0 | 5.16× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,438.5 | 472.5 | 5.16× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,537.5 | 491.5 | 5.16× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,335.5 | 4,706.0 | 5.17× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,111.3 | 795.0 | 5.17× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,731.2 | 528.1 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,519.0 | 486.5 | 5.18× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,383.5 | 460.0 | 5.18× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,528.0 | 487.5 | 5.19× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,771.6 | 534.4 | 5.19× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,192.5 | 228.5 | 5.22× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,701.5 | 517.5 | 5.22× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,605.5 | 499.0 | 5.22× faster |
| array | 1,024 elements | 29,422.1 | 5,624.9 | 5.23× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,615.5 | 499.5 | 5.24× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,784.5 | 529.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,122.0 | 1,162.0 | 5.27× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,686.0 | 509.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,083.0 | 1,151.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,589.0 | 1,057.0 | 5.29× faster |
| Array method: sum | 3 elements | 550.1 | 103.8 | 5.30× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,654.3 | 1,821.4 | 5.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,153.5 | 972.0 | 5.30× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,709.5 | 511.0 | 5.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,695.0 | 507.5 | 5.31× faster |
| arctan2 | 1,024 elements | 16,648.9 | 3,133.9 | 5.31× faster |
| meshgrid | two 3-element vectors | 10,280.3 | 1,926.4 | 5.34× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,310.5 | 245.5 | 5.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,261.0 | 1,172.5 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,197.0 | 224.0 | 5.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,295.0 | 7,724.0 | 5.35× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 963.0 | 180.0 | 5.35× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,718.5 | 508.0 | 5.35× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,531.5 | 473.0 | 5.35× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,572.0 | 480.0 | 5.36× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,787.5 | 518.5 | 5.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,221.5 | 227.0 | 5.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,672.5 | 496.5 | 5.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,195.0 | 592.0 | 5.40× faster |
| searchsorted | 3 elements | 884.9 | 163.7 | 5.41× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,412.1 | 261.2 | 5.41× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,181.5 | 587.0 | 5.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,624.5 | 483.5 | 5.43× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 977.5 | 179.0 | 5.46× faster |
| Output reuse: mean | 512 × 3, float64 | 11,919.2 | 2,181.6 | 5.46× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,831.5 | 518.0 | 5.47× faster |
| zeros like: dtype=bool | 8 elements | 1,119.6 | 204.8 | 5.47× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,668.0 | 5,055.8 | 5.47× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,671.5 | 485.0 | 5.51× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,240.0 | 225.0 | 5.51× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,234.5 | 224.0 | 5.51× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,678.5 | 486.0 | 5.51× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,407.1 | 436.7 | 5.51× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,053.0 | 191.0 | 5.51× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,879.1 | 703.6 | 5.51× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,313.5 | 238.0 | 5.52× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,645.0 | 477.5 | 5.54× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,759.0 | 497.5 | 5.55× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,034.0 | 186.0 | 5.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,724.5 | 489.0 | 5.57× faster |
| argsort | 3 elements, non-monotonic | 1,133.0 | 202.6 | 5.59× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,015.0 | 181.0 | 5.61× faster |
| around | 3 elements | 979.1 | 174.1 | 5.62× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,007.0 | 179.0 | 5.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,687.5 | 476.0 | 5.65× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,485.5 | 967.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,765.5 | 487.5 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,406.0 | 421.0 | 5.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,536.5 | 442.5 | 5.73× faster |
| zeros like: dtype=int | 8 elements | 1,075.9 | 186.5 | 5.77× faster |
| zeros like: dtype=bool | 512 elements | 1,156.5 | 200.2 | 5.78× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 41,565.5 | 7,187.5 | 5.78× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,576.5 | 445.5 | 5.78× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,558.0 | 960.5 | 5.79× faster |
| operator.matmul | 3 elements | 766.7 | 132.0 | 5.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,048.0 | 1,899.0 | 5.82× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,968.1 | 510.1 | 5.82× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,082.4 | 3,616.4 | 5.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,933.0 | 1,186.0 | 5.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,739.0 | 467.0 | 5.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,449.5 | 416.0 | 5.89× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,008.7 | 1,013.3 | 5.93× faster |
| zeros like: dtype=float | 512 elements | 1,324.5 | 222.7 | 5.95× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,629.5 | 441.0 | 5.96× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,635.5 | 441.0 | 5.98× faster |
| zeros like: dtype=float | 8 elements | 1,110.9 | 185.5 | 5.99× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,471.5 | 1,414.2 | 5.99× faster |
| interp.periodic | 3 elements | 8,943.3 | 1,486.2 | 6.02× faster |
| inner | 3 elements | 726.3 | 120.6 | 6.02× faster |
| isclose | 1,024 elements | 17,077.7 | 2,826.2 | 6.04× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,078.4 | 11,255.1 | 6.05× faster |
| argmax | 3 elements | 934.2 | 154.3 | 6.05× faster |
| 2D vector cross product | pre-existing rows | 444.7 | 73.4 | 6.06× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,096.5 | 11,314.4 | 6.11× faster |
| argmin | 3 elements | 926.6 | 151.3 | 6.12× faster |
| zeros like: dtype=int | 512 elements | 1,323.8 | 215.6 | 6.14× faster |
| sum | 1,024 elements | 1,587.4 | 255.1 | 6.22× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,586.5 | 893.4 | 6.25× faster |
| Array method: all | 3 elements | 1,097.2 | 175.2 | 6.26× faster |
| Array method: mean | 3 elements | 1,897.8 | 301.9 | 6.29× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,642.1 | 3,897.2 | 6.32× faster |
| Arguments: interp period | 8 elements | 10,289.5 | 1,626.9 | 6.32× faster |
| ones like | 3 elements | 1,039.0 | 163.1 | 6.37× faster |
| Array protocol: repr | 1,024 int64 elements | 30,377.4 | 4,737.0 | 6.41× faster |
| in-place bitwise xor | 3 elements | 980.5 | 151.0 | 6.49× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,349.0 | 2,048.3 | 6.52× faster |
| tile | 1,024 elements | 2,883.2 | 439.9 | 6.55× faster |
| ptp | 3 elements | 2,048.2 | 311.3 | 6.58× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 62,937.2 | 9,542.6 | 6.60× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,042.7 | 9,490.5 | 6.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 10,434.5 | 1,560.5 | 6.69× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,797.8 | 267.8 | 6.71× faster |
| random.uniform | 3 elements | 1,657.5 | 246.0 | 6.74× faster |
| round | 3 elements | 881.9 | 130.0 | 6.78× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,344.3 | 345.2 | 6.79× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,517.2 | 652.2 | 6.93× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,699.2 | 962.1 | 6.96× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,188.5 | 599.0 | 6.99× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,787.8 | 255.4 | 7.00× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,793.8 | 5,223.7 | 7.04× faster |
| in-place right shift | 3 elements | 1,012.5 | 142.5 | 7.11× faster |
| Output reuse: all | 512 × 3, float64 | 8,770.6 | 1,233.3 | 7.11× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,265.9 | 177.8 | 7.12× faster |
| indices | 2 × 2 | 2,223.8 | 311.3 | 7.14× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 139.0 | 7.19× faster |
| integer operator.matmul | 3 elements, int64 | 1,052.8 | 146.3 | 7.20× faster |
| in-place bitwise or | 3 elements | 1,002.0 | 139.0 | 7.21× faster |
| hstack | 3 elements | 1,361.7 | 187.9 | 7.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,202.5 | 579.0 | 7.26× faster |
| in-place left shift | 3 elements | 1,016.5 | 140.0 | 7.26× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,768.0 | 378.0 | 7.32× faster |
| cumsum | 3 elements | 1,326.9 | 181.0 | 7.33× faster |
| Output reuse: sum | 8 × 3, float64 | 1,939.8 | 264.0 | 7.35× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,408.5 | 326.5 | 7.38× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,965.8 | 398.7 | 7.44× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,816.6 | 244.1 | 7.44× faster |
| isneginf | 3 elements | 1,241.5 | 166.8 | 7.44× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,245.5 | 568.5 | 7.47× faster |
| zeros like | 1,024 elements | 1,327.7 | 176.8 | 7.51× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,227.3 | 1,223.3 | 7.54× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,532.5 | 333.0 | 7.61× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,381.5 | 312.5 | 7.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,045.5 | 398.0 | 7.65× faster |
| linspace | 1,024 elements | 5,755.8 | 751.8 | 7.66× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,887.1 | 243.9 | 7.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,832.0 | 1,524.0 | 7.76× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,688.6 | 217.3 | 7.77× faster |
| diagflat | 32 elements | 4,162.0 | 535.5 | 7.77× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,452.5 | 315.5 | 7.77× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,622.0 | 336.5 | 7.79× faster |
| mean | 1,024 elements | 2,569.8 | 329.2 | 7.81× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,909.5 | 627.1 | 7.83× faster |
| Output reuse: prod | 8 × 3, float64 | 1,881.0 | 238.3 | 7.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,722.0 | 1,977.0 | 7.95× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,920.6 | 618.7 | 7.95× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,630.4 | 205.0 | 7.95× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,587.5 | 325.0 | 7.96× faster |
| Arguments: unique options | 512 elements | 32,323.7 | 4,053.2 | 7.97× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,751.0 | 594.3 | 7.99× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,134.5 | 3,511.0 | 8.01× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,402.0 | 1,916.0 | 8.04× faster |
| clip | 3 elements | 1,792.4 | 222.6 | 8.05× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,965.2 | 2,473.3 | 8.07× faster |
| dot | 3 elements | 551.8 | 68.3 | 8.08× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,381.0 | 1,901.0 | 8.09× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,739.0 | 4,161.6 | 8.11× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,507.5 | 308.5 | 8.13× faster |
| Output reuse: amax | 8 × 3, float64 | 2,131.9 | 262.0 | 8.14× faster |
| nansum | 1,024 elements, finite/NaN | 7,322.5 | 897.2 | 8.16× faster |
| ones | 3 elements | 873.8 | 107.0 | 8.17× faster |
| Output reuse: amax | 512 × 3, float64 | 18,916.4 | 2,313.6 | 8.18× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,405.0 | 3,711.5 | 8.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,387.5 | 291.0 | 8.20× faster |
| 3D vector dot product | pre-existing rows | 564.1 | 68.6 | 8.22× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,345.5 | 285.0 | 8.23× faster |
| Output reuse: amin | 8 × 3, float64 | 2,180.1 | 264.5 | 8.24× faster |
| 2D vector dot product | pre-existing rows | 563.8 | 68.4 | 8.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,321.5 | 281.5 | 8.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,043.5 | 1,821.0 | 8.26× faster |
| any | 3 elements | 1,778.6 | 214.8 | 8.28× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,202.6 | 621.4 | 8.37× faster |
| diagflat | 3 elements | 3,676.2 | 438.4 | 8.39× faster |
| linspace: dtype=int64 | 8 samples | 6,287.9 | 747.9 | 8.41× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,336.0 | 1,823.0 | 8.41× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,648.0 | 314.5 | 8.42× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,335.0 | 395.5 | 8.43× faster |
| Output reuse: amin | 512 × 3, float64 | 18,912.8 | 2,242.7 | 8.43× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,779.0 | 1,037.9 | 8.46× faster |
| Output reuse: all | 8 × 3, float64 | 2,051.1 | 241.9 | 8.48× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,160.0 | 606.5 | 8.51× faster |
| prod | 3 elements | 1,319.2 | 154.9 | 8.52× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,573.0 | 301.0 | 8.55× faster |
| zeros like | 3 elements | 1,003.8 | 116.3 | 8.63× faster |
| Output reuse: prod | 512 × 3, float64 | 8,625.8 | 984.7 | 8.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 10,844.0 | 1,226.0 | 8.85× faster |
| unique: return index | 8 elements | 4,940.1 | 556.9 | 8.87× faster |
| determinant | 3 × 3 | 2,419.9 | 266.0 | 9.10× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,626.1 | 178.0 | 9.14× faster |
| Output reuse: any | 8 × 3, float64 | 2,108.1 | 230.4 | 9.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,405.0 | 1,677.0 | 9.19× faster |
| linalg.det | 3 × 3 | 2,450.1 | 265.9 | 9.21× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,614.9 | 174.9 | 9.23× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,715.2 | 2,239.4 | 9.25× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,456.8 | 588.3 | 9.28× faster |
| isposinf | 3 elements | 1,554.3 | 166.1 | 9.36× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,457.4 | 582.0 | 9.38× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,245.9 | 557.6 | 9.41× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,095.4 | 2,131.6 | 9.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,622.0 | 278.0 | 9.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,714.0 | 2,184.6 | 9.48× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,629.4 | 171.1 | 9.52× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,778.2 | 2,276.1 | 9.57× faster |
| 2D vector squared length | pre-existing rows | 618.0 | 64.2 | 9.63× faster |
| 3D vector squared length | pre-existing rows | 630.0 | 65.3 | 9.65× faster |
| squared length | 3 elements | 632.1 | 65.2 | 9.69× faster |
| cumprod | 3 elements | 1,343.2 | 137.1 | 9.80× faster |
| any | 1,024 elements | 2,125.3 | 213.9 | 9.94× faster |
| allclose | 1,024 elements | 18,891.3 | 1,864.6 | 10.13× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,048.5 | 201.4 | 10.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 9,951.0 | 955.0 | 10.42× faster |
| linspace: dtype=float64 | 8 samples | 5,359.9 | 513.2 | 10.44× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,999.6 | 188.1 | 10.63× faster |
| linspace: dtype=bool | 8 samples | 5,982.4 | 537.7 | 11.13× faster |
| linspace: endpoint=False | 8 samples | 4,295.0 | 382.4 | 11.23× faster |
| amin | 3 elements | 1,300.2 | 113.7 | 11.44× faster |
| sum | 3 elements | 1,297.4 | 113.4 | 11.44× faster |
| amax | 3 elements | 1,278.1 | 111.1 | 11.50× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,062.4 | 265.7 | 11.53× faster |
| mean | 3 elements | 2,168.0 | 186.5 | 11.62× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,096.7 | 265.1 | 11.68× faster |
| linspace: retstep=True | 8 samples | 4,843.4 | 410.4 | 11.80× faster |
| tile | 3 elements | 2,289.8 | 191.6 | 11.95× faster |
| roll | 1,024 elements | 6,255.0 | 522.0 | 11.98× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,193.9 | 349.2 | 12.01× faster |
| nansum | 3 elements, finite/NaN | 3,632.3 | 299.8 | 12.12× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,256.0 | 342.1 | 12.44× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,412.6 | 192.6 | 12.53× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,211.2 | 251.1 | 12.79× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,531.8 | 4,714.4 | 12.84× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,635.4 | 4,692.7 | 12.92× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,449.7 | 4,687.5 | 13.11× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,490.3 | 4,752.1 | 13.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,606.5 | 1,017.0 | 13.38× faster |
| unique: axis=0, return counts | 512 × 2 | 198,454.6 | 14,739.1 | 13.46× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,011.7 | 4,753.5 | 13.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,350.5 | 987.0 | 13.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,784.5 | 1,314.2 | 13.53× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,053.0 | 4,685.2 | 13.67× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,982.5 | 217.4 | 13.72× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,531.8 | 4,679.5 | 13.79× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 287,681.2 | 20,834.4 | 13.81× faster |
| 3D vector squared distance | pre-existing rows | 1,039.0 | 75.2 | 13.82× faster |
| squared distance | 3 elements | 1,039.6 | 75.0 | 13.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,680.0 | 986.0 | 13.87× faster |
| 2D vector squared distance | pre-existing rows | 1,038.6 | 74.7 | 13.90× faster |
| argwhere | 3 elements | 1,977.6 | 142.1 | 13.92× faster |
| Output reuse: any | 512 × 3, float64 | 7,887.4 | 562.5 | 14.02× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,576.5 | 953.0 | 14.25× faster |
| 3D vector distance | pre-existing rows | 1,677.1 | 117.6 | 14.26× faster |
| unique: axis=0, return index | 512 × 2 | 208,315.8 | 14,489.7 | 14.38× faster |
| 2D vector distance | pre-existing rows | 1,687.0 | 116.8 | 14.44× faster |
| distance | 3 elements | 1,702.0 | 117.7 | 14.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,578.0 | 1,001.5 | 14.56× faster |
| unravel index | 1,024 elements | 15,365.5 | 1,042.0 | 14.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,747.0 | 994.5 | 14.83× faster |
| all | 3 elements | 1,855.6 | 124.9 | 14.86× faster |
| 3D vector length (norm) | pre-existing rows | 1,191.6 | 78.9 | 15.10× faster |
| roll | 3 elements | 5,691.5 | 376.1 | 15.13× faster |
| random.randint | 3 elements | 4,334.7 | 285.5 | 15.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,360.0 | 933.0 | 15.39× faster |
| linalg.norm | 3 elements | 1,215.8 | 78.9 | 15.41× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,704.5 | 944.0 | 15.58× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 232,379.9 | 14,911.9 | 15.58× faster |
| 2D vector length (norm) | pre-existing rows | 1,213.4 | 77.7 | 15.62× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 75,792.4 | 4,760.2 | 15.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,448.5 | 334.5 | 16.29× faster |
| normalize | 3 elements | 1,964.1 | 117.5 | 16.72× faster |
| Output reuse: mean | 8 × 3, float64 | 4,513.6 | 267.7 | 16.86× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,858.5 | 166.6 | 17.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,194.0 | 300.5 | 17.28× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,000.1 | 3,579.0 | 17.32× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,855.5 | 3,557.9 | 17.39× faster |
| 3D vector normalization | pre-existing rows | 2,073.0 | 117.9 | 17.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,209.5 | 749.0 | 17.64× faster |
| 2D vector normalization | pre-existing rows | 2,064.6 | 116.4 | 17.74× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,797.2 | 3,539.9 | 17.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,793.5 | 720.5 | 17.76× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,632.4 | 3,526.6 | 17.76× faster |
| nanmax | 3 elements, finite/NaN | 2,475.0 | 139.2 | 17.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,795.0 | 715.0 | 17.90× faster |
| nanmin | 3 elements, finite/NaN | 2,525.7 | 139.2 | 18.14× faster |
| linspace | 3 elements | 4,536.8 | 249.6 | 18.18× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,504.3 | 190.5 | 18.40× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,003.8 | 846.6 | 18.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,018.5 | 677.5 | 19.22× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,009.5 | 726.0 | 19.30× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,110.1 | 262.2 | 19.49× faster |
| Output reuse: var | 8 × 3, float64 | 10,917.7 | 558.5 | 19.55× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,244.0 | 2,946.7 | 19.77× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,963.0 | 701.5 | 19.90× faster |
| unique: return counts | 8 elements | 9,760.0 | 488.7 | 19.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,883.5 | 691.0 | 20.09× faster |
| Output reuse: std | 8 × 3, float64 | 11,299.4 | 561.6 | 20.12× faster |
| Arguments: unique equal nan | 8 elements | 9,303.0 | 451.0 | 20.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,165.0 | 671.0 | 21.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,796.5 | 510.5 | 23.11× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,483.9 | 469.2 | 24.48× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,292.6 | 785.6 | 24.56× faster |
| Array protocol: contains | 3 int64 elements | 1,601.9 | 64.9 | 24.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,498.0 | 502.5 | 24.87× faster |
| Arguments: var correction | 8 × 3, float64 | 11,051.8 | 438.4 | 25.21× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,840.3 | 468.2 | 25.29× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,175.0 | 512.5 | 25.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,979.5 | 459.0 | 26.10× faster |
| isclose | 3 elements | 13,394.9 | 510.4 | 26.24× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,072.1 | 414.0 | 26.74× faster |
| Arguments: unique options | 8 elements | 19,735.6 | 734.1 | 26.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,385.0 | 458.5 | 27.01× faster |
| Arguments: std correction | 8 × 3, float64 | 11,553.5 | 424.8 | 27.20× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,408.3 | 417.2 | 27.34× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,899.4 | 2,075.9 | 27.89× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,283.0 | 472.5 | 28.11× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,365.0 | 2,049.5 | 28.48× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,858.8 | 1,983.9 | 29.67× faster |
| unique | 3 elements | 7,952.0 | 261.9 | 30.36× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,964.0 | 488.0 | 30.66× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,408.5 | 493.5 | 31.22× faster |
| std | 3 elements | 9,430.5 | 288.5 | 32.69× faster |
| allclose | 3 elements | 15,370.5 | 349.8 | 43.94× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,784.1 | 844.5 | 53.03× faster |
| unique: axis=0, return index | 8 × 2 | 35,147.5 | 642.2 | 54.73× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 54,875.7 | 871.8 | 62.95× faster |
| unique: axis=0, return counts | 8 × 2 | 42,059.5 | 662.8 | 63.46× faster |
| cross | 3 elements | 15,152.5 | 125.0 | 121.22× faster |
| 3D vector cross product | pre-existing rows | 15,221.7 | 124.3 | 122.46× faster |
| Array protocol: repr | 3 int64 elements | 19,403.2 | 101.4 | 191.35× faster |
| coplanar | 4 points | 20,062.1 | 69.1 | 290.33× faster |
| coplanar | 1,024 points | 1,141,840.5 | 1,694.6 | 673.81× faster |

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

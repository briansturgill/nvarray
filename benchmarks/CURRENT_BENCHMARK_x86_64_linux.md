# nvarray full benchmark (x86_64, linux)

**2026-12-16 17:10 MST** · **4226 benchmark measurements** · **2113 NumPy comparisons**

nvarray faster than NumPy: **2080/2113**
Median nvarray vs NumPy: **3.28× faster** · Average nvarray vs NumPy: **5.26× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 15,904.2 | 29,215.3 | 1.84× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 525.9 | 743.3 | 1.41× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 9,750.0 | 13,252.1 | 1.36× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 12,268.8 | 16,656.6 | 1.36× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 222.7 | 274.2 | 1.23× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 9,167.1 | 11,218.1 | 1.22× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 9,149.8 | 11,195.9 | 1.22× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 9,168.1 | 11,190.3 | 1.22× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 9,166.3 | 11,172.5 | 1.22× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 9,216.9 | 11,224.4 | 1.22× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 9,205.8 | 11,190.1 | 1.22× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 11,026.6 | 13,066.6 | 1.19× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 614.9 | 721.5 | 1.17× slower |
| Strided predicates: isnan **NumPy wins** | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,297.2 | 3,843.0 | 1.17× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 9,744.8 | 10,871.4 | 1.12× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 627.5 | 698.4 | 1.11× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 467.4 | 509.9 | 1.09× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 627.1 | 675.9 | 1.08× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 454.1 | 487.7 | 1.07× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 473.7 | 508.5 | 1.07× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 500.3 | 536.6 | 1.07× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 10,038.5 | 10,747.1 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 82.3 | 87.2 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 82.7 | 87.4 | 1.06× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 22,101.0 | 23,094.1 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.0 | 86.5 | 1.04× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 13,642.7 | 14,182.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.1 | 86.2 | 1.04× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 10,418.1 | 10,738.9 | 1.03× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 468.6 | 480.8 | 1.03× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 10,535.6 | 10,692.3 | 1.01× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 9,630.1 | 9,756.9 | 1.01× slower |
| divmod **NumPy wins** | 1,024 elements | 10,270.5 | 10,274.2 | 1.00× slower |
| Column-major output: sqrt | 16 × 8, float64, transposed | 518.8 | 516.5 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 47.4 | 47.0 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 47.5 | 47.0 | 1.01× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,078.2 | 24,794.6 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 25,100.9 | 24,777.6 | 1.01× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,356.0 | 70,198.1 | 1.02× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 13,623.3 | 13,402.0 | 1.02× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 13,647.9 | 13,394.7 | 1.02× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 13,625.3 | 13,362.3 | 1.02× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 18,138.7 | 17,419.5 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,143.4 | 60,165.5 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,711.6 | 21,559.0 | 1.05× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 9,381.7 | 8,766.6 | 1.07× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,358.1 | 8,660.1 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,816.5 | 12,641.2 | 1.09× faster |
| Array method: tolist | 3 elements | 124.6 | 113.6 | 1.10× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,884.4 | 4,416.2 | 1.11× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 497.8 | 445.5 | 1.12× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 498.4 | 445.2 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 135.9 | 120.5 | 1.13× faster |
| Array method: transpose | 1,024 elements | 236.3 | 209.1 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.0 | 121.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,705.5 | 2,383.0 | 1.14× faster |
| Array method: transpose | 3 elements | 236.3 | 207.6 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 139.2 | 121.8 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 139.7 | 122.1 | 1.14× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.3 | 121.6 | 1.15× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,225.8 | 7,117.3 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 287.4 | 248.1 | 1.16× faster |
| Column-major output: add | 16 × 8, float64, transposed | 505.5 | 435.7 | 1.16× faster |
| Array method: reshape | 1,024 elements | 209.1 | 176.7 | 1.18× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 21,424.9 | 17,835.1 | 1.20× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 18,687.6 | 15,487.2 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,589.1 | 1,315.0 | 1.21× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 18,699.3 | 15,441.7 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.4 | 145.1 | 1.22× faster |
| Array method: tobytes | 3 elements | 106.8 | 86.7 | 1.23× faster |
| Column-major output: add | 128 × 256, float64, transposed | 19,267.0 | 15,604.9 | 1.23× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 22,914.6 | 18,525.7 | 1.24× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,465.9 | 51,543.7 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,262.5 | 45,698.6 | 1.27× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,593.3 | 2,809.6 | 1.28× faster |
| square | 3 elements | 377.6 | 290.4 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,222.1 | 2,469.7 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.2 | 120.0 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,713.1 | 9,594.2 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.9 | 118.7 | 1.33× faster |
| subtract | 1,024 elements | 641.3 | 481.8 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,661.3 | 9,473.6 | 1.34× faster |
| sqrt | 1,024 elements | 1,153.5 | 861.8 | 1.34× faster |
| Array method: reshape | 3 elements | 208.8 | 155.6 | 1.34× faster |
| Arguments: bincount weights | 512 elements | 1,008.2 | 748.2 | 1.35× faster |
| operator.left shift | 3 elements | 529.6 | 391.7 | 1.35× faster |
| floor | 1,024 elements | 588.3 | 433.2 | 1.36× faster |
| Output reuse: divide | 512 × 3, float64 | 1,432.3 | 1,051.6 | 1.36× faster |
| Output reuse: square | 8 × 3, float64 | 403.7 | 296.3 | 1.36× faster |
| Output reuse: ceil | 512 × 3, float64 | 769.7 | 564.8 | 1.36× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,609.5 | 1,178.5 | 1.37× faster |
| Output reuse: floor | 512 × 3, float64 | 790.9 | 572.6 | 1.38× faster |
| negative | 1,024 elements | 539.4 | 387.9 | 1.39× faster |
| Output reuse: trunc | 8 × 3, float64 | 401.6 | 287.9 | 1.39× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 9,523.1 | 6,769.2 | 1.41× faster |
| Array method: ravel | 1,024 elements | 139.7 | 98.7 | 1.42× faster |
| Output reuse: negative | 512 × 3, float64 | 717.4 | 506.4 | 1.42× faster |
| ceil | 1,024 elements | 605.6 | 426.6 | 1.42× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 833.7 | 585.0 | 1.43× faster |
| Array method: ravel | 3 elements | 139.9 | 98.1 | 1.43× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 57,404.0 | 39,847.9 | 1.44× faster |
| log | 1,024 elements | 6,095.1 | 4,217.3 | 1.45× faster |
| float64 | scalar 3 | 132.1 | 90.6 | 1.46× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 41,384.8 | 28,382.7 | 1.46× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,273.0 | 872.0 | 1.46× faster |
| float64 | scalar 1,024 | 132.3 | 90.5 | 1.46× faster |
| Array method: all | 1,024 elements | 1,362.4 | 929.2 | 1.47× faster |
| exp | 1,024 elements | 6,006.2 | 4,096.2 | 1.47× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,383.0 | 942.5 | 1.47× faster |
| integer subtract | 1,024 elements, int64 | 670.4 | 456.8 | 1.47× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,362.7 | 919.7 | 1.48× faster |
| Output reuse: cos | 8 × 3, float64 | 537.5 | 360.8 | 1.49× faster |
| Output reuse: sinh | 8 × 3, float64 | 748.0 | 502.0 | 1.49× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,262.1 | 2,182.5 | 1.49× faster |
| isfinite | 1,024 elements | 636.5 | 424.9 | 1.50× faster |
| Output reuse: floor divide | 8 × 3, float64 | 829.2 | 552.8 | 1.50× faster |
| sqrt out | 512 elements | 796.2 | 529.4 | 1.50× faster |
| normalize | 1,024 elements | 2,624.6 | 1,743.4 | 1.51× faster |
| Output reuse: arccos | 8 × 3, float64 | 557.6 | 369.9 | 1.51× faster |
| Output reuse: abs | 512 × 3, float64 | 812.2 | 538.7 | 1.51× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 491.8 | 325.8 | 1.51× faster |
| zeros | 1,024 elements | 284.5 | 188.4 | 1.51× faster |
| Output reuse: isinf | 512 × 3, float64 | 667.7 | 440.3 | 1.52× faster |
| Output reuse: tan | 8 × 3, float64 | 554.2 | 364.4 | 1.52× faster |
| true divide | 1,024 elements | 953.3 | 625.5 | 1.52× faster |
| Output reuse: sin | 8 × 3, float64 | 551.0 | 359.1 | 1.53× faster |
| Output reuse: power | 8 × 3, float64 | 1,048.8 | 682.5 | 1.54× faster |
| iterable | 3 elements | 127.4 | 82.8 | 1.54× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 828.1 | 536.9 | 1.54× faster |
| divide | 1,024 elements | 962.1 | 623.7 | 1.54× faster |
| Output reuse: add | 512 × 3, float64 | 1,056.4 | 681.7 | 1.55× faster |
| Output reuse: isfinite | 512 × 3, float64 | 687.0 | 442.2 | 1.55× faster |
| iterable | 1,024 elements | 128.3 | 82.5 | 1.56× faster |
| integer negative | 1,024 elements, int64 | 514.4 | 329.9 | 1.56× faster |
| integer divide | 1,024 elements, int64 | 2,445.8 | 1,566.4 | 1.56× faster |
| less equal | 1,024 elements | 546.4 | 349.3 | 1.56× faster |
| Column-major output: add | 16 × 8, int64, transposed | 491.3 | 313.8 | 1.57× faster |
| integer true divide | 1,024 elements, int64 | 2,454.4 | 1,565.6 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 386.2 | 246.0 | 1.57× faster |
| equal | 1,024 elements | 561.1 | 350.9 | 1.60× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,823.5 | 1,140.0 | 1.60× faster |
| in-place floor divide | 1,024 elements | 2,030.5 | 1,268.0 | 1.60× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,297.1 | 1,419.1 | 1.62× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,312.6 | 8,841.3 | 1.62× faster |
| Output reuse: remainder | 8 × 3, float64 | 809.5 | 498.8 | 1.62× faster |
| zeros | 3 elements | 168.9 | 104.0 | 1.62× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 490.8 | 301.9 | 1.63× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 492.6 | 302.4 | 1.63× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 491.6 | 301.4 | 1.63× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,521.7 | 1,536.2 | 1.64× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,604.2 | 2,192.3 | 1.64× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 500.9 | 304.1 | 1.65× faster |
| trunc | 1,024 elements | 655.6 | 397.6 | 1.65× faster |
| Output reuse: trunc | 512 × 3, float64 | 783.6 | 473.4 | 1.66× faster |
| empty | 1,024 elements | 197.5 | 119.2 | 1.66× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 490.7 | 296.1 | 1.66× faster |
| Output reuse: exp | 8 × 3, float64 | 510.2 | 306.3 | 1.67× faster |
| empty | 3 elements | 167.2 | 100.3 | 1.67× faster |
| less | 1,024 elements | 545.0 | 326.9 | 1.67× faster |
| ndim | 1,024 elements | 179.6 | 107.6 | 1.67× faster |
| ndim | 3 elements | 179.4 | 107.4 | 1.67× faster |
| Column-major output: less | 16 × 8, float64, transposed | 505.6 | 302.6 | 1.67× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 509.7 | 304.1 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 8,834.1 | 5,264.5 | 1.68× faster |
| greater equal | 1,024 elements | 543.6 | 322.6 | 1.69× faster |
| nvarray | 3 elements | 179.0 | 106.1 | 1.69× faster |
| nvarray | 1,024 elements | 290.0 | 171.7 | 1.69× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,234.9 | 1,320.4 | 1.69× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 874.0 | 515.5 | 1.70× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 511.9 | 301.8 | 1.70× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,423.1 | 838.7 | 1.70× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,168.0 | 10,101.5 | 1.70× faster |
| Output reuse: rint | 512 × 3, float64 | 745.0 | 437.3 | 1.70× faster |
| add | 3 elements | 379.3 | 222.5 | 1.70× faster |
| Array protocol: unpickle | 3 int64 elements | 2,809.4 | 1,643.9 | 1.71× faster |
| Output reuse: log | 8 × 3, float64 | 536.1 | 313.5 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,568.5 | 915.0 | 1.71× faster |
| not equal | 1,024 elements | 555.2 | 322.9 | 1.72× faster |
| array | 3 elements | 318.7 | 184.7 | 1.73× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,401.0 | 811.0 | 1.73× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,195.0 | 1,269.0 | 1.73× faster |
| greater | 1,024 elements | 560.4 | 323.7 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,573.5 | 908.0 | 1.73× faster |
| random.rand | 1,024 elements | 6,306.1 | 3,621.5 | 1.74× faster |
| abs | 1,024 elements | 600.6 | 344.7 | 1.74× faster |
| Array method: astype | 1,024 elements | 813.9 | 466.9 | 1.74× faster |
| Output reuse: clip | 512 × 3, float64 | 2,513.8 | 1,441.8 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,625.0 | 930.0 | 1.75× faster |
| Array method: min | 1,024 elements | 725.2 | 413.6 | 1.75× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 955.0 | 544.0 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,658.2 | 4,905.5 | 1.76× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,361.5 | 770.0 | 1.77× faster |
| Output reuse: signbit | 512 × 3, float64 | 605.5 | 341.7 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,632.5 | 921.0 | 1.77× faster |
| multiply | 3 elements | 379.1 | 213.3 | 1.78× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 864.0 | 486.0 | 1.78× faster |
| empty like | 3 elements | 280.8 | 157.9 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,433.0 | 805.5 | 1.78× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 529.2 | 297.0 | 1.78× faster |
| size | 1,024 elements | 217.4 | 122.0 | 1.78× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,986.5 | 9,529.0 | 1.78× faster |
| size | 3 elements | 217.5 | 121.9 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,366.0 | 765.0 | 1.79× faster |
| fabs | 3 elements | 363.2 | 203.3 | 1.79× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,545.8 | 20,971.6 | 1.79× faster |
| integer maximum | 1,024 elements, int64 | 648.2 | 362.0 | 1.79× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,379.5 | 770.0 | 1.79× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,053.8 | 583.3 | 1.81× faster |
| arcsinh | 3 elements | 402.5 | 221.6 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,379.0 | 759.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,496.5 | 822.0 | 1.82× faster |
| fromiter | 3 elements | 533.0 | 292.6 | 1.82× faster |
| Arguments: empty like shape | 512 × 3, float64 | 446.7 | 244.5 | 1.83× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,273.6 | 696.3 | 1.83× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,264.1 | 689.7 | 1.83× faster |
| Array method: max | 1,024 elements | 740.0 | 403.4 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,689.0 | 2,009.0 | 1.84× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,172.7 | 1,181.6 | 1.84× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.8 | 283.1 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,494.5 | 811.5 | 1.84× faster |
| isinf | 1,024 elements | 598.7 | 325.0 | 1.84× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,755.5 | 2,577.0 | 1.85× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,033.1 | 559.5 | 1.85× faster |
| subtract | 3 elements | 377.0 | 203.8 | 1.85× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,049.4 | 566.6 | 1.85× faster |
| signbit | 1,024 elements | 547.8 | 295.7 | 1.85× faster |
| sinh | 3 elements | 404.2 | 217.9 | 1.85× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,394.5 | 9,364.0 | 1.86× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,415.5 | 762.0 | 1.86× faster |
| integer operator.negative | 1,024 elements, int64 | 594.6 | 319.5 | 1.86× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,171.5 | 13,469.9 | 1.87× faster |
| frombuffer.writable | 1,024 elements | 241.3 | 129.1 | 1.87× faster |
| Arguments: fromiter count | 8 Python integers | 682.1 | 364.8 | 1.87× faster |
| frombuffer.writable | 3 elements | 242.1 | 129.2 | 1.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,571.5 | 838.5 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,131.5 | 1,662.0 | 1.88× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,846.5 | 2,040.5 | 1.89× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,391.2 | 13,458.5 | 1.89× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,209.0 | 1,170.5 | 1.89× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,255.0 | 664.5 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,443.5 | 763.5 | 1.89× faster |
| integer minimum | 1,024 elements, int64 | 643.6 | 339.9 | 1.89× faster |
| rint | 1,024 elements | 666.5 | 351.9 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,445.5 | 762.5 | 1.90× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,229.5 | 1,174.5 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,599.5 | 841.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,456.0 | 763.0 | 1.91× faster |
| Output reuse: log1p | 8 × 3, float64 | 579.0 | 303.4 | 1.91× faster |
| squeeze | 1 × 16 × 64 | 282.7 | 148.1 | 1.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,054.2 | 13,584.9 | 1.92× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,311.1 | 682.1 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,928.0 | 2,037.0 | 1.93× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 789.5 | 409.2 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,875.5 | 2,007.5 | 1.93× faster |
| column stack | 1,024 elements | 2,650.3 | 1,368.1 | 1.94× faster |
| Output reuse: arcsin | 8 × 3, float64 | 557.0 | 286.0 | 1.95× faster |
| log1p | 3 elements | 380.1 | 195.0 | 1.95× faster |
| expm1 | 3 elements | 376.1 | 192.9 | 1.95× faster |
| Arguments: tobytes order | 512 × 3, float64 | 952.1 | 487.7 | 1.95× faster |
| 3D vector addition | pre-existing rows | 411.2 | 210.6 | 1.95× faster |
| 2D vector addition | pre-existing rows | 409.8 | 209.3 | 1.96× faster |
| log10 | 3 elements | 385.5 | 196.7 | 1.96× faster |
| Output reuse: log2 | 8 × 3, float64 | 569.0 | 290.1 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,362.5 | 694.0 | 1.96× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,939.5 | 2,006.5 | 1.96× faster |
| integer multiply | 1,024 elements, int64 | 742.2 | 378.0 | 1.96× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 994.7 | 505.1 | 1.97× faster |
| integer divmod | 3 elements, int64 | 946.5 | 480.1 | 1.97× faster |
| integer less | 1,024 elements, int64 | 664.7 | 337.1 | 1.97× faster |
| log2 | 3 elements | 377.6 | 191.4 | 1.97× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,239.7 | 31,528.7 | 1.97× faster |
| logical xor | 3 elements | 385.2 | 194.6 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,164.5 | 1,598.5 | 1.98× faster |
| log | 3 elements | 371.6 | 187.6 | 1.98× faster |
| integer greater | 1,024 elements, int64 | 666.3 | 335.8 | 1.98× faster |
| integer less equal | 1,024 elements, int64 | 666.7 | 335.8 | 1.99× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 35,184.8 | 17,694.6 | 1.99× faster |
| Output reuse: expm1 | 8 × 3, float64 | 564.0 | 283.4 | 1.99× faster |
| arcsin | 3 elements | 373.1 | 187.1 | 1.99× faster |
| arctan | 3 elements | 374.5 | 187.7 | 2.00× faster |
| exp | 3 elements | 374.2 | 187.4 | 2.00× faster |
| logical or | 3 elements | 384.2 | 192.0 | 2.00× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 511.7 | 255.4 | 2.00× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,411.0 | 18,669.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,141.0 | 2,066.0 | 2.00× faster |
| Output reuse: divide | 8 × 3, float64 | 623.6 | 310.8 | 2.01× faster |
| cumprod | 1,024 elements | 5,196.0 | 2,589.1 | 2.01× faster |
| integer greater equal | 1,024 elements, int64 | 672.0 | 334.7 | 2.01× faster |
| concatenate | 1,024 elements | 1,069.9 | 532.4 | 2.01× faster |
| integer add | 3 elements, int64 | 373.5 | 185.6 | 2.01× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,162.0 | 2,068.0 | 2.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,418.0 | 704.5 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,198.5 | 594.0 | 2.02× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,150.0 | 2,055.5 | 2.02× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,140.0 | 2,050.5 | 2.02× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,168.0 | 2,062.0 | 2.02× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,555.5 | 769.5 | 2.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,417.5 | 701.2 | 2.02× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,110.5 | 2,032.0 | 2.02× faster |
| absolute | 1,024 elements | 611.6 | 302.3 | 2.02× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 508.9 | 251.4 | 2.02× faster |
| Output reuse: greater equal | 512 × 3, float64 | 831.0 | 410.3 | 2.03× faster |
| Array method: copy | 3 elements | 242.6 | 119.7 | 2.03× faster |
| integer operator.add | 1,024 elements, int64 | 743.8 | 366.7 | 2.03× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 438.9 | 216.3 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,918.5 | 4,395.0 | 2.03× faster |
| integer operator.subtract | 1,024 elements, int64 | 734.9 | 361.8 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 775.6 | 381.1 | 2.04× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,050.5 | 1,007.0 | 2.04× faster |
| operator.divmod | 3 elements | 1,000.0 | 489.9 | 2.04× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 907.0 | 443.5 | 2.05× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 444.5 | 217.2 | 2.05× faster |
| integer multiply | 3 elements, int64 | 374.0 | 182.7 | 2.05× faster |
| 3D vector component-wise multiplication | pre-existing rows | 410.6 | 200.3 | 2.05× faster |
| Output reuse: degrees | 8 × 3, float64 | 416.0 | 202.5 | 2.05× faster |
| empty like | 1,024 elements | 321.4 | 156.4 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,164.0 | 565.5 | 2.06× faster |
| radians | 3 elements | 335.7 | 162.6 | 2.06× faster |
| 2D vector component-wise multiplication | pre-existing rows | 408.3 | 197.7 | 2.07× faster |
| Array method: flatten | 3 elements | 247.4 | 119.6 | 2.07× faster |
| deg2rad | 3 elements | 337.4 | 163.1 | 2.07× faster |
| Arguments: interp period | 512 elements | 16,566.5 | 7,997.2 | 2.07× faster |
| sin out | 8 elements | 447.8 | 216.0 | 2.07× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,014.0 | 489.0 | 2.07× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,468.7 | 30,108.2 | 2.07× faster |
| floor divide | 1,024 elements | 9,004.6 | 4,330.8 | 2.08× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 988.0 | 475.0 | 2.08× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,179.5 | 567.0 | 2.08× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,126.5 | 539.5 | 2.09× faster |
| Output reuse: log10 | 8 × 3, float64 | 607.6 | 290.4 | 2.09× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,187.0 | 567.0 | 2.09× faster |
| 3D vector subtraction | pre-existing rows | 406.2 | 193.7 | 2.10× faster |
| random.uniform | 1,024 elements | 7,844.9 | 3,740.3 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,222.0 | 4,396.0 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,636.0 | 1,731.5 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,190.5 | 1,519.0 | 2.10× faster |
| Output reuse: square | 512 × 3, float64 | 766.5 | 364.5 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,185.0 | 563.0 | 2.10× faster |
| Output reuse: add | 8 × 3, float64 | 641.7 | 304.8 | 2.11× faster |
| integer remainder | 3 elements, int64 | 393.6 | 186.9 | 2.11× faster |
| integer floor divide | 3 elements, int64 | 393.9 | 187.0 | 2.11× faster |
| integer mod | 3 elements, int64 | 395.4 | 187.5 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 859.5 | 407.5 | 2.11× faster |
| hypot | 3 elements | 386.7 | 183.0 | 2.11× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,053.5 | 497.5 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 832.5 | 393.0 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 787.0 | 371.5 | 2.12× faster |
| arctan2 | 3 elements | 416.8 | 196.6 | 2.12× faster |
| 2D vector subtraction | pre-existing rows | 407.2 | 191.9 | 2.12× faster |
| Array method: astype | 3 elements | 309.0 | 145.6 | 2.12× faster |
| Output reuse: greater | 512 × 3, float64 | 869.7 | 409.5 | 2.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,401.7 | 659.5 | 2.13× faster |
| integer equal | 1,024 elements, int64 | 592.4 | 278.7 | 2.13× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,208.0 | 568.0 | 2.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,323.5 | 622.0 | 2.13× faster |
| Output reuse: subtract | 8 × 3, float64 | 632.3 | 297.1 | 2.13× faster |
| Output reuse: radians | 8 × 3, float64 | 415.6 | 195.2 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 801.0 | 376.0 | 2.13× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,007.5 | 4,227.8 | 2.13× faster |
| frombuffer | 1,024 elements | 252.6 | 118.5 | 2.13× faster |
| fmin | 1,024 elements | 802.3 | 375.8 | 2.13× faster |
| where(condition): 1d | 8 elements | 370.3 | 173.3 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,232.5 | 576.0 | 2.14× faster |
| interp.periodic | 1,024 elements | 37,865.8 | 17,648.4 | 2.15× faster |
| Arguments: bincount weights | 8 elements | 499.0 | 232.4 | 2.15× faster |
| Array method: copy | 1,024 elements | 409.6 | 190.6 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,330.0 | 1,548.0 | 2.15× faster |
| integer subtract | 3 elements, int64 | 372.4 | 173.0 | 2.15× faster |
| pow | 1,024 elements | 16,721.5 | 7,763.2 | 2.15× faster |
| power | 1,024 elements | 16,725.7 | 7,753.9 | 2.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,090.0 | 505.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 855.0 | 396.0 | 2.16× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,215.0 | 562.5 | 2.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,240.0 | 573.5 | 2.16× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,318.0 | 609.5 | 2.16× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,135.5 | 525.0 | 2.16× faster |
| signbit | 3 elements | 367.8 | 169.9 | 2.16× faster |
| integer add | 1,024 elements, int64 | 686.4 | 316.9 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,196.0 | 551.0 | 2.17× faster |
| argmax | 1,024 elements | 1,129.7 | 520.0 | 2.17× faster |
| searchsorted | 1,024 elements | 13,594.7 | 6,250.9 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,374.5 | 1,551.5 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,189.0 | 546.5 | 2.18× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,188.0 | 546.0 | 2.18× faster |
| frombuffer | 3 elements | 254.4 | 116.9 | 2.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,030.0 | 473.0 | 2.18× faster |
| rad2deg | 3 elements | 335.4 | 153.8 | 2.18× faster |
| concatenate | 3 elements | 582.7 | 267.0 | 2.18× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,249.5 | 572.5 | 2.18× faster |
| where(condition): 2d | 8 × 2 | 643.1 | 294.5 | 2.18× faster |
| integer operator.less | 1,024 elements, int64 | 721.3 | 330.3 | 2.18× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,247.5 | 571.0 | 2.18× faster |
| rint | 3 elements | 358.5 | 164.0 | 2.19× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,184.5 | 541.5 | 2.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 476.0 | 217.6 | 2.19× faster |
| Array protocol: pickle | 3 int64 elements | 4,127.8 | 1,886.2 | 2.19× faster |
| degrees | 3 elements | 335.8 | 153.4 | 2.19× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,932.9 | 881.1 | 2.19× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,477.0 | 673.0 | 2.19× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 960.0 | 436.5 | 2.20× faster |
| right shift | 3 elements | 373.1 | 169.4 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,261.0 | 572.0 | 2.20× faster |
| integer operator.greater | 1,024 elements, int64 | 723.4 | 327.8 | 2.21× faster |
| Arguments: transpose axes | 8 × 3, float64 | 481.6 | 218.2 | 2.21× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,319.5 | 1,050.7 | 2.21× faster |
| arcsinh | 1,024 elements | 17,072.1 | 7,725.2 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,371.5 | 1,525.5 | 2.21× faster |
| left shift | 3 elements | 378.0 | 171.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,799.0 | 1,716.5 | 2.21× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 432.0 | 195.0 | 2.22× faster |
| integer operator.less equal | 1,024 elements, int64 | 728.1 | 328.6 | 2.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 978.0 | 441.0 | 2.22× faster |
| Array method: flatten | 1,024 elements | 425.6 | 191.8 | 2.22× faster |
| integer not equal | 1,024 elements, int64 | 617.5 | 278.2 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,055.5 | 22,549.5 | 2.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,927.5 | 1,767.5 | 2.22× faster |
| Output reuse: invert | 512 × 3, int64 | 720.2 | 324.1 | 2.22× faster |
| copy | 3 elements | 431.9 | 194.2 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 656.0 | 294.5 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,407.0 | 1,529.5 | 2.23× faster |
| integer operator.greater equal | 1,024 elements, int64 | 729.9 | 326.6 | 2.23× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,284.5 | 574.5 | 2.24× faster |
| isfinite | 3 elements | 377.2 | 168.6 | 2.24× faster |
| bitwise xor | 1,024 elements | 688.9 | 307.7 | 2.24× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 869.8 | 388.4 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 783.0 | 349.5 | 2.24× faster |
| Output reuse: vecdot | 8 × 3, float64 | 906.1 | 404.2 | 2.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,776.0 | 1,238.0 | 2.24× faster |
| fmax | 1,024 elements | 842.7 | 375.7 | 2.24× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,289.5 | 574.5 | 2.24× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 387.7 | 172.5 | 2.25× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 31,581.4 | 14,049.4 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,375.5 | 611.5 | 2.25× faster |
| floor | 3 elements | 349.5 | 155.1 | 2.25× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,144.4 | 507.7 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,234.0 | 1,434.0 | 2.26× faster |
| integer power | 3 elements, int64 | 373.1 | 165.2 | 2.26× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,525.7 | 2,445.9 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 665.6 | 294.4 | 2.26× faster |
| integer pow | 3 elements, int64 | 373.6 | 165.2 | 2.26× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 31,702.5 | 14,008.8 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 831.0 | 367.0 | 2.26× faster |
| bitwise xor | 3 elements | 373.6 | 164.7 | 2.27× faster |
| squared distance | 1,024 elements | 1,471.4 | 648.4 | 2.27× faster |
| integer abs | 1,024 elements, int64 | 603.1 | 265.6 | 2.27× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,280.2 | 1,442.2 | 2.27× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 566.0 | 248.8 | 2.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,304.5 | 22,547.5 | 2.28× faster |
| ceil | 3 elements | 347.7 | 152.8 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,550.5 | 1,997.5 | 2.28× faster |
| Output reuse: isnan | 512 × 3, float64 | 637.6 | 279.7 | 2.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 414.0 | 181.5 | 2.28× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,737.5 | 7,776.0 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,370.0 | 598.5 | 2.29× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,002.5 | 7,420.0 | 2.29× faster |
| bitwise and | 1,024 elements | 702.4 | 306.2 | 2.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,350.5 | 588.5 | 2.29× faster |
| integer operator.multiply | 1,024 elements, int64 | 840.2 | 365.1 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,564.0 | 1,981.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 779.0 | 338.0 | 2.30× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 728.6 | 316.0 | 2.31× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,373.7 | 1,029.3 | 2.31× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 421.0 | 182.5 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,359.5 | 589.0 | 2.31× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,299.0 | 562.0 | 2.31× faster |
| Output reuse: not equal | 512 × 3, float64 | 854.4 | 369.6 | 2.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,163.0 | 7,420.0 | 2.31× faster |
| isinf | 3 elements | 380.8 | 164.5 | 2.31× faster |
| atleast 1d | 3 elements | 243.2 | 105.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,996.5 | 8,201.5 | 2.32× faster |
| nanmax | 1,024 elements, finite/NaN | 2,820.7 | 1,217.6 | 2.32× faster |
| Output reuse: less | 512 × 3, float64 | 856.6 | 369.4 | 2.32× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,385.0 | 596.5 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,187.5 | 1,372.5 | 2.32× faster |
| atleast 1d | 1,024 elements | 243.0 | 104.6 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,109.0 | 8,225.0 | 2.32× faster |
| integer absolute | 1,024 elements, int64 | 617.6 | 265.7 | 2.32× faster |
| Arguments: take clip | 512 × 3, float64 | 2,462.2 | 1,058.8 | 2.33× faster |
| isscalar | 1,024 elements | 677.8 | 291.2 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,256.5 | 539.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 855.0 | 367.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,263.0 | 542.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,258.5 | 540.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,874.0 | 803.5 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,217.0 | 7,808.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 420.0 | 180.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,248.5 | 535.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,270.0 | 544.0 | 2.33× faster |
| operator.right shift | 3 elements | 435.5 | 186.4 | 2.34× faster |
| Output reuse: less equal | 512 × 3, float64 | 865.8 | 370.5 | 2.34× faster |
| logical and | 3 elements | 388.4 | 166.2 | 2.34× faster |
| Output reuse: equal | 512 × 3, float64 | 862.8 | 369.1 | 2.34× faster |
| integer operator.remainder | 3 elements, int64 | 419.9 | 179.6 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,239.5 | 529.5 | 2.34× faster |
| sqrt out | 8 elements | 387.4 | 165.4 | 2.34× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,352.5 | 1,430.0 | 2.34× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,758.0 | 7,148.0 | 2.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,957.0 | 834.5 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,945.5 | 829.5 | 2.35× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,654.0 | 705.0 | 2.35× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,051.7 | 1,726.6 | 2.35× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,545.3 | 11,305.2 | 2.35× faster |
| transpose | 16 × 64 | 363.3 | 154.4 | 2.35× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,217.0 | 517.0 | 2.35× faster |
| 3D vector component-wise division | pre-existing rows | 395.3 | 167.9 | 2.35× faster |
| copysign | 3 elements | 395.8 | 168.0 | 2.36× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,352.5 | 574.0 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,290.5 | 547.5 | 2.36× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 420.0 | 178.0 | 2.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,243.0 | 526.5 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,345.0 | 569.5 | 2.36× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 905.5 | 382.0 | 2.37× faster |
| bitwise or | 1,024 elements | 703.8 | 296.9 | 2.37× faster |
| bitwise and | 3 elements | 391.1 | 164.9 | 2.37× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,033.8 | 435.4 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,046.0 | 1,704.0 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,842.0 | 2,037.5 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.5 | 460.0 | 2.38× faster |
| integer operator.add | 3 elements, int64 | 403.2 | 169.6 | 2.38× faster |
| trunc | 3 elements | 372.5 | 156.5 | 2.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,273.5 | 534.5 | 2.38× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,012.0 | 7,135.5 | 2.38× faster |
| tan | 3 elements | 351.3 | 147.3 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,864.5 | 2,035.5 | 2.39× faster |
| Arguments: astype dtype | 8 × 3, float64 | 374.7 | 156.6 | 2.39× faster |
| all | 1,024 elements | 2,093.1 | 874.7 | 2.39× faster |
| isscalar | 3 elements | 681.7 | 284.7 | 2.39× faster |
| isnan | 1,024 elements | 575.9 | 240.5 | 2.39× faster |
| integer not equal | 3 elements, int64 | 379.8 | 158.3 | 2.40× faster |
| atleast 2d | 1,024 elements | 469.8 | 195.7 | 2.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,889.5 | 5,364.5 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,600.5 | 7,740.5 | 2.40× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,249.5 | 935.7 | 2.40× faster |
| bitwise or | 3 elements | 394.4 | 164.0 | 2.40× faster |
| operator.floordiv | 3 elements | 426.0 | 177.0 | 2.41× faster |
| sin | 3 elements | 351.0 | 145.8 | 2.41× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,178.6 | 2,150.4 | 2.41× faster |
| shape | 3 elements | 203.5 | 84.5 | 2.41× faster |
| shape | 1,024 elements | 202.8 | 84.2 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,898.0 | 2,033.0 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,421.5 | 1,418.5 | 2.41× faster |
| outer | 1,024 elements | 11,335.6 | 4,697.6 | 2.41× faster |
| transpose | 1 × 3 | 360.4 | 149.3 | 2.41× faster |
| integer operator.equal | 1,024 elements, int64 | 647.4 | 268.1 | 2.41× faster |
| cos | 3 elements | 351.2 | 145.4 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,909.0 | 2,030.0 | 2.42× faster |
| integer less | 3 elements, int64 | 378.8 | 156.6 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,043.5 | 2,085.0 | 2.42× faster |
| unique: return counts | 512 elements | 12,800.0 | 5,289.7 | 2.42× faster |
| isnan | 3 elements | 402.6 | 166.3 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,685.0 | 7,304.5 | 2.42× faster |
| atleast 2d | 3 elements | 473.6 | 195.4 | 2.42× faster |
| integer operator.multiply | 3 elements, int64 | 405.5 | 167.3 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,938.0 | 2,037.0 | 2.42× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,498.9 | 618.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,913.5 | 2,024.5 | 2.43× faster |
| fmin.different | 1,024 elements | 722.3 | 297.6 | 2.43× faster |
| integer equal | 3 elements, int64 | 380.2 | 156.6 | 2.43× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,015.5 | 829.2 | 2.43× faster |
| integer greater | 3 elements, int64 | 381.9 | 156.8 | 2.44× faster |
| integer greater equal | 3 elements, int64 | 380.2 | 156.1 | 2.44× faster |
| integer less equal | 3 elements, int64 | 378.5 | 155.3 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,773.0 | 1,546.5 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,911.5 | 7,744.5 | 2.44× faster |
| equal | 3 elements | 389.9 | 159.6 | 2.44× faster |
| reshape | 1,024 elements | 668.0 | 273.4 | 2.44× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 442.5 | 181.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,387.0 | 7,922.0 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,227.5 | 501.5 | 2.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 441.7 | 180.3 | 2.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,850.0 | 1,162.0 | 2.45× faster |
| where(condition): 1d | 512 elements | 1,484.3 | 605.0 | 2.45× faster |
| less equal | 3 elements | 387.8 | 158.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,305.0 | 9,902.5 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,320.5 | 7,869.0 | 2.46× faster |
| not equal | 3 elements | 392.6 | 159.9 | 2.46× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,849.5 | 1,567.5 | 2.46× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,090.5 | 444.0 | 2.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,910.5 | 1,592.0 | 2.46× faster |
| arccos | 3 elements | 345.9 | 140.8 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 378.6 | 154.1 | 2.46× faster |
| where(condition): 2d | 512 × 2 | 5,513.9 | 2,243.4 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,905.5 | 7,688.5 | 2.46× faster |
| 2D vector component-wise division | pre-existing rows | 395.8 | 160.9 | 2.46× faster |
| Output reuse: floor | 8 × 3, float64 | 394.8 | 160.3 | 2.46× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.0 | 453.0 | 2.46× faster |
| bincount | 3 elements | 366.7 | 148.8 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,797.5 | 6,814.5 | 2.46× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,098.5 | 445.5 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,826.5 | 10,454.5 | 2.47× faster |
| integer operator.subtract | 3 elements, int64 | 400.0 | 161.7 | 2.47× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,000.5 | 404.3 | 2.47× faster |
| arctan | 1,024 elements | 6,245.8 | 2,523.3 | 2.48× faster |
| nonzero | 3 elements | 505.9 | 204.2 | 2.48× faster |
| add | 1,024 elements | 798.2 | 322.0 | 2.48× faster |
| divmod | 3 elements | 956.1 | 385.5 | 2.48× faster |
| result type | 3 elements | 183.6 | 74.0 | 2.48× faster |
| Output reuse: sign | 8 × 3, float64 | 422.1 | 170.1 | 2.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,993.0 | 1,609.0 | 2.48× faster |
| operator.xor | 1,024 elements | 717.3 | 289.0 | 2.48× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,713.2 | 9,150.5 | 2.48× faster |
| right shift | 1,024 elements | 763.1 | 307.4 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,962.5 | 1,999.0 | 2.48× faster |
| less | 3 elements | 390.5 | 157.3 | 2.48× faster |
| greater equal | 3 elements | 393.0 | 158.3 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,178.5 | 7,321.0 | 2.48× faster |
| logical and | 1,024 elements | 1,610.3 | 648.5 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,667.5 | 7,517.0 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,998.0 | 2,011.0 | 2.49× faster |
| result type | 1,024 elements | 183.5 | 73.8 | 2.49× faster |
| integer negative | 3 elements, int64 | 343.0 | 137.8 | 2.49× faster |
| Output reuse: sqrt | 8 × 3, float64 | 385.2 | 154.4 | 2.49× faster |
| copysign | 1,024 elements | 1,295.8 | 519.3 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,183.0 | 1,275.5 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,603.5 | 2,238.5 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,666.0 | 665.5 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,598.5 | 2,236.0 | 2.50× faster |
| fmax | 3 elements | 426.0 | 170.1 | 2.50× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 816.3 | 325.7 | 2.51× faster |
| greater | 3 elements | 398.3 | 158.9 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,262.5 | 503.0 | 2.51× faster |
| maximum | 1,024 elements | 695.0 | 276.8 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,320.0 | 7,293.5 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,215.0 | 10,418.0 | 2.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,147.0 | 8,393.0 | 2.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,014.0 | 1,592.0 | 2.52× faster |
| integer absolute | 3 elements, int64 | 338.8 | 134.2 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,616.0 | 7,373.0 | 2.52× faster |
| integer abs | 3 elements, int64 | 339.1 | 134.3 | 2.52× faster |
| round.decimals | 3 elements | 2,354.7 | 932.3 | 2.53× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,313.0 | 518.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,252.5 | 2,071.5 | 2.54× faster |
| integer operator.not equal | 1,024 elements, int64 | 678.6 | 267.4 | 2.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,938.9 | 3,521.6 | 2.54× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,315.0 | 518.0 | 2.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,904.5 | 750.0 | 2.54× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,343.5 | 529.0 | 2.54× faster |
| Output reuse: signbit | 8 × 3, float64 | 398.5 | 156.8 | 2.54× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,090.5 | 427.5 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,386.0 | 2,110.0 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 919.0 | 360.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,565.0 | 10,012.0 | 2.55× faster |
| integer operator.power | 3 elements, int64 | 398.2 | 155.9 | 2.55× faster |
| flip | 1,024 elements | 416.2 | 162.9 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,442.5 | 2,129.0 | 2.56× faster |
| fmin | 3 elements | 427.4 | 167.1 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,566.0 | 9,994.5 | 2.56× faster |
| Output reuse: rint | 8 × 3, float64 | 388.9 | 152.0 | 2.56× faster |
| log1p | 1,024 elements | 8,402.2 | 3,280.9 | 2.56× faster |
| arcsin | 1,024 elements | 6,272.4 | 2,447.4 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,812.5 | 4,992.0 | 2.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,027.0 | 1,957.0 | 2.57× faster |
| Output reuse: isnan | 8 × 3, float64 | 409.4 | 159.3 | 2.57× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,173.8 | 456.5 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,173.5 | 456.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,124.5 | 1,213.5 | 2.57× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,999.5 | 776.5 | 2.58× faster |
| nanmin | 1,024 elements, finite/NaN | 2,803.3 | 1,088.4 | 2.58× faster |
| vstack | 1,024 elements | 2,383.8 | 925.1 | 2.58× faster |
| pow | 3 elements | 420.6 | 163.2 | 2.58× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 757.2 | 293.8 | 2.58× faster |
| around.decimals | 3 elements | 2,403.1 | 931.8 | 2.58× faster |
| power | 3 elements | 420.8 | 163.1 | 2.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,135.0 | 1,215.0 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,326.5 | 514.0 | 2.58× faster |
| invert | 3 elements | 354.8 | 137.3 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,313.5 | 2,055.0 | 2.59× faster |
| bitwise invert | 3 elements | 354.9 | 137.2 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,367.0 | 2,073.0 | 2.59× faster |
| Output reuse: negative | 8 × 3, float64 | 399.0 | 154.1 | 2.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,222.5 | 1,244.0 | 2.59× faster |
| integer minimum | 3 elements, int64 | 381.9 | 147.4 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 938.0 | 362.0 | 2.59× faster |
| bitwise not | 3 elements | 355.6 | 137.2 | 2.59× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,032.0 | 398.0 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,919.0 | 7,288.0 | 2.60× faster |
| diagonal | 1 × 3 | 620.8 | 239.1 | 2.60× faster |
| dot | 1,024 elements | 610.9 | 235.1 | 2.60× faster |
| arccos | 1,024 elements | 6,349.1 | 2,442.3 | 2.60× faster |
| minimum | 1,024 elements | 691.0 | 265.6 | 2.60× faster |
| diagonal | 32 × 32 | 622.3 | 239.1 | 2.60× faster |
| logical xor | 1,024 elements | 1,608.0 | 617.5 | 2.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,397.5 | 536.5 | 2.60× faster |
| Output reuse: abs | 8 × 3, float64 | 403.9 | 155.0 | 2.61× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,989.5 | 6,896.5 | 2.61× faster |
| where | 1,024 elements | 1,721.1 | 659.6 | 2.61× faster |
| unravel index | 3 elements | 823.1 | 315.2 | 2.61× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,859.5 | 1,475.5 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,770.5 | 9,851.5 | 2.62× faster |
| interp.unordered | 3 elements | 813.1 | 310.6 | 2.62× faster |
| diff | 1,024 elements | 2,106.4 | 804.1 | 2.62× faster |
| copy | 1,024 elements | 695.0 | 265.3 | 2.62× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,960.6 | 748.3 | 2.62× faster |
| frombuffer.offset | 3 elements | 486.3 | 185.6 | 2.62× faster |
| multiply | 1,024 elements | 820.7 | 313.1 | 2.62× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,743.1 | 1,046.2 | 2.62× faster |
| integer operator.absolute | 1,024 elements, int64 | 666.6 | 254.1 | 2.62× faster |
| column stack | 3 elements | 1,577.6 | 600.9 | 2.63× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,412.0 | 2,060.0 | 2.63× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,745.0 | 7,132.5 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,908.0 | 9,472.5 | 2.63× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 934.3 | 355.1 | 2.63× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,913.0 | 1,486.9 | 2.63× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,472.0 | 2,079.0 | 2.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,652.5 | 1,387.5 | 2.63× faster |
| integer maximum | 3 elements, int64 | 387.1 | 147.0 | 2.63× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,071.0 | 406.5 | 2.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,317.5 | 500.0 | 2.63× faster |
| operator.xor | 3 elements | 409.4 | 155.2 | 2.64× faster |
| frombuffer.offset | 1,024 elements | 489.4 | 185.5 | 2.64× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,992.9 | 755.3 | 2.64× faster |
| minimum | 3 elements | 393.0 | 148.8 | 2.64× faster |
| sign | 3 elements | 351.7 | 133.1 | 2.64× faster |
| Output reuse: positive | 8 × 3, float64 | 395.3 | 149.6 | 2.64× faster |
| reshape | 3 elements | 668.8 | 253.1 | 2.64× faster |
| Output reuse: isfinite | 8 × 3, float64 | 411.9 | 155.8 | 2.64× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 665.0 | 251.5 | 2.64× faster |
| log2 | 1,024 elements | 7,465.5 | 2,823.1 | 2.64× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,326.8 | 2,770.2 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,232.0 | 6,891.0 | 2.65× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,312.5 | 495.5 | 2.65× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,101.0 | 415.5 | 2.65× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,319.0 | 497.5 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,222.5 | 1,215.0 | 2.65× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 700.5 | 264.1 | 2.65× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,086.5 | 409.5 | 2.65× faster |
| Output reuse: invert | 8 × 3, int64 | 395.8 | 149.1 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,413.5 | 2,039.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,147.0 | 1,561.5 | 2.66× faster |
| flip | 3 elements | 417.1 | 157.0 | 2.66× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 743.6 | 279.5 | 2.66× faster |
| squeeze | 1 × 3 | 280.5 | 105.4 | 2.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,066.5 | 1,903.5 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,252.0 | 470.0 | 2.66× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,319.0 | 9,500.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,055.5 | 396.0 | 2.67× faster |
| divide | 3 elements | 367.1 | 137.7 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,033.5 | 387.5 | 2.67× faster |
| interp | 3 elements | 810.1 | 303.4 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,497.0 | 2,057.5 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,920.5 | 8,950.0 | 2.67× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,268.6 | 3,465.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,098.5 | 9,373.5 | 2.68× faster |
| maximum | 3 elements | 391.9 | 146.3 | 2.68× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,430.0 | 2,400.0 | 2.68× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,019.5 | 7,091.0 | 2.68× faster |
| true divide | 3 elements | 369.2 | 137.6 | 2.68× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,262.5 | 470.0 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 869.0 | 323.5 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,260.0 | 2,330.0 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,317.5 | 489.5 | 2.69× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 738.4 | 274.1 | 2.69× faster |
| in-place right shift | 1,024 elements | 1,343.0 | 498.5 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,350.0 | 501.0 | 2.69× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,931.5 | 9,249.5 | 2.70× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,263.5 | 468.6 | 2.70× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,091.0 | 404.5 | 2.70× faster |
| Output reuse: isinf | 8 × 3, float64 | 412.4 | 152.9 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,840.5 | 1,423.0 | 2.70× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,794.4 | 3,998.8 | 2.70× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 659.5 | 244.0 | 2.70× faster |
| arange | 3 elements | 354.0 | 130.9 | 2.70× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,725.0 | 6,924.0 | 2.70× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 408.5 | 2.71× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 407.2 | 150.0 | 2.71× faster |
| Output reuse: fabs | 8 × 3, float64 | 414.0 | 152.5 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,023.5 | 377.0 | 2.71× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,474.8 | 13,796.2 | 2.72× faster |
| sqrt | 3 elements | 336.3 | 123.8 | 2.72× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,121.0 | 412.5 | 2.72× faster |
| integer positive | 3 elements, int64 | 336.9 | 123.9 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,060.5 | 390.0 | 2.72× faster |
| array equal | 1,024 elements | 1,579.1 | 580.0 | 2.72× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,080.5 | 396.5 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,318.0 | 8,907.5 | 2.73× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 667.5 | 244.5 | 2.73× faster |
| integer operator.bitwise and | 3 elements, int64 | 426.3 | 156.1 | 2.73× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,120.0 | 410.0 | 2.73× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,381.0 | 505.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,420.5 | 2,347.5 | 2.74× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,097.0 | 401.0 | 2.74× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,271.5 | 464.5 | 2.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,449.5 | 1,259.5 | 2.74× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,230.0 | 448.0 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,310.0 | 477.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 751.5 | 273.5 | 2.75× faster |
| arange | 1,024 elements | 640.8 | 233.2 | 2.75× faster |
| integer operator.bitwise or | 3 elements, int64 | 423.3 | 154.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,335.5 | 1,212.5 | 2.75× faster |
| Output reuse: ceil | 8 × 3, float64 | 430.8 | 156.6 | 2.75× faster |
| matmul | 1,024 elements | 901.1 | 327.4 | 2.75× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,885.0 | 4,680.4 | 2.75× faster |
| Output reuse: hypot | 8 × 3, float64 | 836.9 | 303.4 | 2.76× faster |
| integer divide | 3 elements, int64 | 844.0 | 305.9 | 2.76× faster |
| count nonzero | 3 elements | 270.4 | 98.0 | 2.76× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 706.5 | 256.0 | 2.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,874.5 | 1,041.5 | 2.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,464.0 | 1,616.5 | 2.76× faster |
| integer operator.not equal | 3 elements, int64 | 409.3 | 148.1 | 2.76× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,284.5 | 464.0 | 2.77× faster |
| square | 1,024 elements | 701.6 | 253.1 | 2.77× faster |
| positive | 3 elements | 343.2 | 123.8 | 2.77× faster |
| integer true divide | 3 elements, int64 | 849.7 | 306.3 | 2.77× faster |
| random.randint | 1,024 elements | 11,740.6 | 4,231.7 | 2.77× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 400.0 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,446.5 | 521.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,606.5 | 8,498.0 | 2.78× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,212.0 | 436.0 | 2.78× faster |
| integer operator.greater | 3 elements, int64 | 410.6 | 147.7 | 2.78× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,213.7 | 796.1 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,847.5 | 8,572.5 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,828.0 | 2,813.5 | 2.78× faster |
| abs | 3 elements | 348.8 | 125.3 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,448.0 | 1,238.0 | 2.79× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,280.0 | 459.5 | 2.79× faster |
| Output reuse: positive | 512 × 3, float64 | 1,016.9 | 365.0 | 2.79× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 683.5 | 245.0 | 2.79× faster |
| 3D vector absolute value | pre-existing rows | 352.1 | 126.2 | 2.79× faster |
| integer operator.greater equal | 3 elements, int64 | 408.2 | 146.3 | 2.79× faster |
| array equiv | 1,024 elements | 1,890.8 | 677.6 | 2.79× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,763.4 | 16,399.5 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,243.5 | 445.5 | 2.79× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,014.7 | 363.4 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,214.5 | 1,151.0 | 2.79× faster |
| left shift | 1,024 elements | 701.7 | 251.2 | 2.79× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 683.0 | 244.5 | 2.79× faster |
| invert | 1,024 elements | 560.2 | 200.5 | 2.79× faster |
| fliplr | 1,024 elements | 344.3 | 123.2 | 2.79× faster |
| integer operator.equal | 3 elements, int64 | 408.9 | 146.3 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,474.5 | 2,315.5 | 2.80× faster |
| fliplr | 3 elements | 343.8 | 122.9 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,468.5 | 1,239.5 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,208.5 | 431.5 | 2.80× faster |
| absolute | 3 elements | 351.3 | 125.4 | 2.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,862.5 | 1,378.0 | 2.80× faster |
| integer operator.less equal | 3 elements, int64 | 408.5 | 145.7 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,359.0 | 1,554.0 | 2.81× faster |
| integer operator.less | 3 elements, int64 | 408.4 | 145.5 | 2.81× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,246.0 | 443.5 | 2.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,662.5 | 1,656.5 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,408.5 | 1,566.0 | 2.82× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,767.9 | 3,469.7 | 2.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,220.5 | 433.5 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 353.7 | 125.6 | 2.82× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 718.5 | 255.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,811.5 | 8,450.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,654.0 | 8,391.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,378.0 | 1,552.5 | 2.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,555.0 | 1,615.0 | 2.82× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 715.0 | 253.5 | 2.82× faster |
| vecdot | 1,024 elements | 763.7 | 270.5 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,336.0 | 1,534.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,299.0 | 459.5 | 2.83× faster |
| floor divide | 3 elements | 408.8 | 144.6 | 2.83× faster |
| sort | 3 elements, non-monotonic | 806.7 | 284.9 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,288.5 | 455.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,400.5 | 494.0 | 2.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,754.0 | 1,675.0 | 2.84× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,367.0 | 6,822.5 | 2.84× faster |
| in-place floor divide | 3 elements | 915.5 | 322.5 | 2.84× faster |
| bitwise invert | 1,024 elements | 570.7 | 200.8 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,243.5 | 437.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,072.0 | 2,131.0 | 2.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,541.5 | 1,593.0 | 2.85× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,196.7 | 419.6 | 2.85× faster |
| logical not | 3 elements | 351.1 | 122.9 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,212.0 | 2,873.0 | 2.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,333.5 | 466.5 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,897.5 | 8,006.5 | 2.86× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,459.1 | 509.6 | 2.86× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,194.0 | 416.5 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,448.0 | 1,547.5 | 2.87× faster |
| negative | 3 elements | 352.6 | 122.6 | 2.88× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 1,528.5 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,208.0 | 420.0 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,474.5 | 1,554.0 | 2.88× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 961.1 | 333.7 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,377.0 | 1,519.5 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,336.0 | 1,505.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,459.0 | 1,199.5 | 2.88× faster |
| Output reuse: sign | 512 × 3, float64 | 1,626.5 | 563.8 | 2.88× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,234.0 | 427.0 | 2.89× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,007.5 | 694.5 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,416.0 | 1,526.0 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,384.5 | 477.5 | 2.90× faster |
| Output reuse: clip | 8 × 3, float64 | 1,795.8 | 618.8 | 2.90× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 447.5 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,491.5 | 2,230.5 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,462.0 | 1,532.5 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,799.0 | 617.5 | 2.91× faster |
| ptp | 1,024 elements | 2,384.9 | 818.4 | 2.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,283.5 | 6,272.5 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,245.5 | 1,456.0 | 2.92× faster |
| diag | 3 elements | 1,009.0 | 346.0 | 2.92× faster |
| diag | 32 elements | 1,299.8 | 445.7 | 2.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,705.0 | 1,268.0 | 2.92× faster |
| integer operator.negative | 3 elements, int64 | 370.0 | 126.6 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,397.0 | 478.0 | 2.92× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,926.4 | 658.9 | 2.92× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,232.5 | 421.5 | 2.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,325.5 | 6,265.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,526.5 | 1,547.0 | 2.93× faster |
| Array method: prod | 3 elements | 616.6 | 210.7 | 2.93× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 732.0 | 250.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,636.5 | 1,582.0 | 2.93× faster |
| mod | 3 elements | 398.8 | 136.0 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,454.0 | 1,518.5 | 2.93× faster |
| hypot | 1,024 elements | 9,252.1 | 3,153.9 | 2.93× faster |
| integer operator.absolute | 3 elements, int64 | 359.2 | 122.4 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,353.5 | 461.0 | 2.94× faster |
| remainder | 3 elements | 398.4 | 135.5 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,302.0 | 7,924.5 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,945.0 | 1,341.5 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,104.0 | 1,055.5 | 2.94× faster |
| operator.right shift | 1,024 elements | 908.2 | 308.7 | 2.94× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 441.5 | 2.94× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,902.9 | 646.0 | 2.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,451.0 | 1,171.0 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,674.5 | 1,246.0 | 2.95× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,367.0 | 463.0 | 2.95× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,220.5 | 1,428.0 | 2.96× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,098.1 | 371.3 | 2.96× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,288.5 | 435.5 | 2.96× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,796.0 | 1,282.5 | 2.96× faster |
| Arguments: index range | 512 × 3, float64 | 26,608.4 | 8,987.5 | 2.96× faster |
| integer positive | 1,024 elements, int64 | 578.0 | 195.2 | 2.96× faster |
| vstack | 3 elements | 1,790.5 | 604.0 | 2.96× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,154.2 | 1,063.0 | 2.97× faster |
| broadcast arrays | 3 elements | 1,053.1 | 354.3 | 2.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,908.5 | 978.5 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,302.0 | 438.0 | 2.97× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,531.8 | 850.9 | 2.98× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 744.0 | 250.0 | 2.98× faster |
| sign | 1,024 elements | 1,202.5 | 403.9 | 2.98× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 742.0 | 249.0 | 2.98× faster |
| integer operator.invert | 3 elements, int64 | 376.5 | 126.3 | 2.98× faster |
| logical not | 1,024 elements | 1,079.7 | 361.9 | 2.98× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,310.0 | 439.0 | 2.98× faster |
| broadcast arrays | 1,024 elements | 1,058.1 | 354.4 | 2.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,868.5 | 1,295.0 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.0 | 406.0 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,286.5 | 430.5 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,303.0 | 436.0 | 2.99× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,235.0 | 413.0 | 2.99× faster |
| ones | 1,024 elements | 1,141.6 | 381.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,374.5 | 458.5 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,956.5 | 1,318.0 | 3.00× faster |
| round.decimals | 1,024 elements | 3,788.1 | 1,261.6 | 3.00× faster |
| squared length | 1,024 elements | 691.2 | 230.1 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,291.5 | 1,425.5 | 3.01× faster |
| operator.matmul | 1,024 elements | 883.6 | 293.3 | 3.01× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,213.2 | 734.3 | 3.01× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,634.5 | 1,203.5 | 3.02× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,786.5 | 1,252.0 | 3.02× faster |
| integer operator.true divide | 3 elements, int64 | 839.3 | 277.5 | 3.02× faster |
| inner | 1,024 elements | 861.9 | 284.7 | 3.03× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,026.2 | 7,598.8 | 3.03× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,953.5 | 1,630.0 | 3.04× faster |
| argmin | 1,024 elements | 1,133.3 | 372.7 | 3.04× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,731.0 | 1,226.0 | 3.04× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,281.5 | 420.5 | 3.05× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,417.5 | 465.0 | 3.05× faster |
| bool | scalar 3 | 255.3 | 83.6 | 3.05× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,521.5 | 1,153.0 | 3.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,407.0 | 460.5 | 3.06× faster |
| Output reuse: divmod | 512 × 3, float64 | 15,027.2 | 4,912.1 | 3.06× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,885.5 | 5,845.0 | 3.06× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,907.0 | 5,846.5 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,774.0 | 1,231.5 | 3.06× faster |
| around.decimals | 1,024 elements | 3,863.3 | 1,260.4 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,404.0 | 458.0 | 3.07× faster |
| flatnonzero | 3 elements | 888.5 | 289.8 | 3.07× faster |
| fmin.different | 3 elements | 388.7 | 126.7 | 3.07× faster |
| bool | scalar 1,024 | 255.4 | 83.2 | 3.07× faster |
| stack | 1,024 elements | 2,574.6 | 837.9 | 3.07× faster |
| isneginf | 1,024 elements | 1,738.1 | 565.2 | 3.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,651.3 | 4,435.4 | 3.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,361.5 | 1,415.5 | 3.08× faster |
| expm1 | 1,024 elements | 7,486.2 | 2,428.1 | 3.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,425.0 | 1,433.5 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,837.0 | 1,242.0 | 3.09× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,543.0 | 1,146.5 | 3.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,907.5 | 1,587.0 | 3.09× faster |
| bitwise not | 1,024 elements | 621.4 | 200.9 | 3.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,297.5 | 1,065.0 | 3.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,355.5 | 1,405.5 | 3.10× faster |
| Array method: min | 3 elements | 536.6 | 173.0 | 3.10× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,796.0 | 1,223.5 | 3.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,168.0 | 1,019.5 | 3.11× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,331.5 | 428.0 | 3.11× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,314.3 | 422.3 | 3.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,531.0 | 1,455.5 | 3.11× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 370.9 | 119.1 | 3.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,641.5 | 6,944.5 | 3.12× faster |
| array equal | 3 elements | 1,194.8 | 383.1 | 3.12× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,299.0 | 416.5 | 3.12× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 750.2 | 240.3 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,648.0 | 1,167.0 | 3.13× faster |
| distance | 1,024 elements | 2,188.8 | 699.4 | 3.13× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,418.5 | 452.6 | 3.13× faster |
| in-place power | 3 elements | 439.0 | 140.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,336.5 | 1,064.0 | 3.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,383.0 | 441.0 | 3.14× faster |
| Output reuse: round | 512 × 3, float64 | 1,403.1 | 447.0 | 3.14× faster |
| array equiv | 3 elements | 1,500.7 | 478.0 | 3.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,851.5 | 1,226.5 | 3.14× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 666.0 | 211.8 | 3.14× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,429.5 | 6,813.0 | 3.15× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,141.5 | 362.5 | 3.15× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 712.0 | 226.0 | 3.15× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,681.5 | 1,167.5 | 3.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,818.5 | 1,528.0 | 3.15× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,548.1 | 806.8 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,326.5 | 420.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.0 | 414.5 | 3.16× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,956.9 | 618.4 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,961.5 | 1,567.5 | 3.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,964.5 | 1,251.0 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,826.0 | 1,207.0 | 3.17× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 705.5 | 222.4 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,009.0 | 1,263.5 | 3.17× faster |
| Output reuse: fmax | 8 × 3, float64 | 661.5 | 208.3 | 3.18× faster |
| diff | 3 elements | 1,733.2 | 544.9 | 3.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,843.0 | 1,208.0 | 3.18× faster |
| eye | 2 × 2 | 1,042.0 | 327.4 | 3.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,272.5 | 399.5 | 3.19× faster |
| 3D vector unary plus | pre-existing rows | 371.0 | 116.3 | 3.19× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,802.4 | 564.9 | 3.19× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,707.5 | 3,036.1 | 3.20× faster |
| ix  | 1,024 elements | 1,902.2 | 594.1 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,487.5 | 464.5 | 3.20× faster |
| integer operator.invert | 1,024 elements, int64 | 614.4 | 191.7 | 3.21× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,521.5 | 4,840.5 | 3.21× faster |
| cumsum | 1,024 elements | 3,838.5 | 1,194.1 | 3.21× faster |
| 2D vector unary plus | pre-existing rows | 371.2 | 115.4 | 3.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 681.7 | 211.8 | 3.22× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 688.6 | 213.3 | 3.23× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,312.5 | 406.5 | 3.23× faster |
| ones like | 1,024 elements | 1,356.0 | 419.3 | 3.23× faster |
| Arguments: unique equal nan | 512 elements | 11,342.2 | 3,505.8 | 3.24× faster |
| in-place power | 1,024 elements | 780.0 | 241.0 | 3.24× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,469.5 | 454.0 | 3.24× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,909.5 | 1,204.0 | 3.25× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,377.6 | 423.6 | 3.25× faster |
| trace | 32 × 32 | 996.6 | 306.4 | 3.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,563.5 | 1,401.5 | 3.26× faster |
| Array method: max | 3 elements | 529.5 | 162.6 | 3.26× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 720.0 | 221.0 | 3.26× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 710.5 | 218.0 | 3.26× faster |
| moveaxis | 16 × 64 | 2,050.7 | 629.2 | 3.26× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,478.5 | 453.5 | 3.26× faster |
| moveaxis | 1 × 3 | 2,056.4 | 629.8 | 3.27× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,265.5 | 693.8 | 3.27× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,047.4 | 933.1 | 3.27× faster |
| Array protocol: contains | 1,024 int64 elements | 1,796.3 | 549.6 | 3.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,651.5 | 1,113.0 | 3.28× faster |
| 3D vector negation | pre-existing rows | 374.4 | 114.1 | 3.28× faster |
| ix  | 3 elements | 1,892.3 | 575.8 | 3.29× faster |
| log10 | 1,024 elements | 9,392.0 | 2,856.9 | 3.29× faster |
| 2D vector negation | pre-existing rows | 372.5 | 113.3 | 3.29× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,509.0 | 1,371.0 | 3.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,356.0 | 412.0 | 3.29× faster |
| Output reuse: argmin | 8 × 3, float64 | 899.0 | 272.8 | 3.30× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 769.0 | 233.0 | 3.30× faster |
| Array method: prod | 1,024 elements | 1,699.8 | 514.6 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,198.0 | 362.5 | 3.30× faster |
| in-place left shift | 1,024 elements | 1,137.0 | 344.0 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,420.5 | 429.5 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,355.0 | 409.5 | 3.31× faster |
| random.rand | 3 elements | 579.8 | 175.2 | 3.31× faster |
| isposinf | 1,024 elements | 2,176.8 | 656.7 | 3.31× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,536.2 | 463.3 | 3.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,717.5 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,411.5 | 425.0 | 3.32× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,760.0 | 1,432.5 | 3.32× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,013.0 | 304.7 | 3.32× faster |
| Arguments: searchsorted right | 512 elements | 995.9 | 299.3 | 3.33× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,139.5 | 4,543.5 | 3.33× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,536.1 | 460.5 | 3.34× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,518.5 | 7,935.9 | 3.34× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,563.0 | 1,365.5 | 3.34× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,441.5 | 431.3 | 3.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,905.0 | 1,167.5 | 3.34× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,504.1 | 449.6 | 3.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,327.0 | 395.5 | 3.36× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,526.8 | 454.9 | 3.36× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 59,557.5 | 17,736.6 | 3.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,370.0 | 407.5 | 3.36× faster |
| full like | 1,024 elements | 1,159.2 | 344.7 | 3.36× faster |
| integer operator.positive | 3 elements, int64 | 390.1 | 116.0 | 3.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,861.0 | 1,444.0 | 3.37× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,935.3 | 871.8 | 3.37× faster |
| full | 1,024 elements | 1,006.8 | 299.0 | 3.37× faster |
| hstack | 1,024 elements | 1,839.2 | 545.7 | 3.37× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,411.4 | 418.7 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,611.5 | 3,444.0 | 3.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,319.5 | 983.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,844.5 | 1,137.0 | 3.38× faster |
| trace | 1 × 3 | 969.1 | 286.6 | 3.38× faster |
| Arguments: take clip | 8 × 3, float64 | 1,010.3 | 298.7 | 3.38× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,567.5 | 4,602.5 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,872.0 | 3,502.5 | 3.39× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,508.0 | 3,689.0 | 3.39× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,593.6 | 3,415.5 | 3.39× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,470.0 | 1,316.5 | 3.40× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,161.4 | 341.9 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,596.5 | 3,411.5 | 3.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,655.8 | 4,009.3 | 3.41× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,504.0 | 5,429.0 | 3.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,578.5 | 1,340.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,541.5 | 3,370.5 | 3.42× faster |
| Array method: sum | 1,024 elements | 782.9 | 228.2 | 3.43× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,471.9 | 719.8 | 3.43× faster |
| Output reuse: minimum | 8 × 3, float64 | 650.5 | 189.4 | 3.43× faster |
| Output reuse: stack | 8 × 3, float64 | 2,248.8 | 653.9 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,505.5 | 1,310.0 | 3.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,679.4 | 1,069.1 | 3.44× faster |
| Output reuse: argmax | 8 × 3, float64 | 918.6 | 266.9 | 3.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,636.7 | 1,056.6 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,565.0 | 3,358.0 | 3.44× faster |
| take | 3 elements | 894.6 | 259.7 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,777.5 | 1,386.0 | 3.45× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,191.6 | 345.4 | 3.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,808.5 | 1,391.5 | 3.46× faster |
| Output reuse: copysign | 8 × 3, float64 | 644.7 | 186.5 | 3.46× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,164.3 | 335.5 | 3.47× faster |
| take | 1,024 elements | 2,296.2 | 659.3 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,510.0 | 3,589.5 | 3.49× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,166.5 | 4,347.5 | 3.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,786.5 | 1,084.0 | 3.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,385.5 | 396.5 | 3.49× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 738.6 | 211.3 | 3.50× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,597.3 | 12,742.2 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,869.0 | 1,389.5 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,855.0 | 3,668.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,231.5 | 3,203.0 | 3.51× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,651.0 | 5,598.0 | 3.51× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,005.0 | 5,982.5 | 3.51× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,594.5 | 1,023.5 | 3.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,337.5 | 1,804.5 | 3.51× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,064.5 | 1,155.5 | 3.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,417.0 | 402.0 | 3.52× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,868.0 | 5,633.0 | 3.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,354.5 | 384.0 | 3.53× faster |
| linalg.norm | 1,024 elements | 1,122.6 | 318.2 | 3.53× faster |
| intp | scalar 1,024 | 289.2 | 81.8 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,564.5 | 1,291.0 | 3.54× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,124.5 | 5,409.0 | 3.54× faster |
| Arguments: index range | 8 × 3, float64 | 2,171.8 | 614.0 | 3.54× faster |
| Array method: any | 3 elements | 1,126.5 | 318.4 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,874.5 | 3,349.0 | 3.55× faster |
| int64 | scalar 3 | 289.4 | 81.6 | 3.55× faster |
| logical or | 1,024 elements | 1,602.8 | 451.9 | 3.55× faster |
| Arguments: searchsorted right | 8 elements | 953.1 | 268.7 | 3.55× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,546.0 | 6,067.5 | 3.55× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,979.1 | 838.8 | 3.55× faster |
| Output reuse: tan | 512 × 3, float64 | 11,082.8 | 3,118.9 | 3.55× faster |
| Arguments: fromiter count | 512 Python integers | 10,361.3 | 2,914.8 | 3.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,661.0 | 1,309.0 | 3.56× faster |
| sin out | 512 elements | 4,045.5 | 1,135.7 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,356.5 | 380.5 | 3.57× faster |
| rollaxis | 1 × 3 | 611.3 | 171.4 | 3.57× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,116.0 | 1,714.0 | 3.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,547.0 | 1,273.0 | 3.57× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,339.5 | 375.0 | 3.57× faster |
| rollaxis | 16 × 64 | 610.3 | 170.8 | 3.57× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,072.5 | 1,696.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,836.0 | 3,579.0 | 3.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 673.2 | 187.5 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,974.0 | 3,055.0 | 3.59× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,776.0 | 7,723.0 | 3.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,632.0 | 1,287.5 | 3.60× faster |
| sin | 1,024 elements | 6,822.1 | 1,895.6 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,770.0 | 491.0 | 3.60× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 566.5 | 157.1 | 3.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,476.5 | 964.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,186.5 | 329.0 | 3.61× faster |
| fromiter | 1,024 elements | 20,012.8 | 5,547.8 | 3.61× faster |
| cross | 1,024 × 3 | 23,136.6 | 6,404.0 | 3.61× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,906.0 | 6,057.0 | 3.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,822.5 | 1,333.0 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,743.5 | 1,310.0 | 3.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,450.5 | 1,228.5 | 3.62× faster |
| eye | 32 × 32 | 1,512.9 | 417.4 | 3.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,566.5 | 1,258.5 | 3.63× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,234.3 | 615.5 | 3.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,633.5 | 1,550.0 | 3.63× faster |
| Output reuse: sum | 512 × 3, float64 | 8,901.6 | 2,447.4 | 3.64× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,681.5 | 5,957.0 | 3.64× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,414.2 | 388.0 | 3.64× faster |
| Output reuse: cos | 512 × 3, float64 | 10,678.0 | 2,927.0 | 3.65× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,332.7 | 912.9 | 3.65× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,585.0 | 1,254.5 | 3.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,310.5 | 1,724.0 | 3.66× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,685.0 | 1,552.0 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,515.5 | 1,232.0 | 3.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,719.5 | 1,560.0 | 3.67× faster |
| Array protocol: iter | 1,024 int64 elements | 28,684.6 | 7,808.0 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,983.5 | 3,261.0 | 3.67× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,180.8 | 320.8 | 3.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,889.0 | 5,396.0 | 3.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,773.4 | 1,021.2 | 3.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,610.0 | 1,244.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,981.5 | 2,954.5 | 3.72× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,617.0 | 1,242.0 | 3.72× faster |
| integer operator.positive | 1,024 elements, int64 | 678.5 | 182.5 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,081.0 | 3,247.0 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,323.0 | 3,301.5 | 3.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,705.0 | 1,528.0 | 3.73× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,980.2 | 530.3 | 3.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,643.0 | 1,241.5 | 3.74× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,312.0 | 885.5 | 3.74× faster |
| stack | 3 elements | 1,818.5 | 485.8 | 3.74× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,264.5 | 337.3 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,747.0 | 3,666.5 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,530.5 | 3,606.0 | 3.75× faster |
| Output reuse: less | 8 × 3, float64 | 643.8 | 171.3 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,170.0 | 3,236.5 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,147.5 | 2,963.5 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,149.5 | 2,964.0 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,570.0 | 3,606.5 | 3.76× faster |
| cos | 1,024 elements | 7,590.8 | 2,016.5 | 3.76× faster |
| intp | scalar 3 | 306.2 | 81.3 | 3.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,565.0 | 1,210.5 | 3.77× faster |
| Output reuse: greater equal | 8 × 3, float64 | 644.2 | 170.7 | 3.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,424.5 | 642.3 | 3.77× faster |
| int64 | scalar 1,024 | 307.4 | 81.4 | 3.78× faster |
| Output reuse: sin | 512 × 3, float64 | 10,321.7 | 2,733.0 | 3.78× faster |
| ravel multi index | 3 elements | 994.6 | 263.2 | 3.78× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,385.0 | 366.0 | 3.78× faster |
| around | 1,024 elements | 1,384.6 | 365.7 | 3.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,736.6 | 986.5 | 3.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,916.5 | 1,297.0 | 3.79× faster |
| linspace: dtype=bool | 512 samples | 6,179.6 | 1,630.2 | 3.79× faster |
| argwhere | 1,024 elements | 5,223.0 | 1,377.8 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,073.0 | 1,337.5 | 3.79× faster |
| Output reuse: equal | 8 × 3, float64 | 653.9 | 172.4 | 3.79× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,347.5 | 354.5 | 3.80× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,206.6 | 317.4 | 3.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,962.5 | 1,299.0 | 3.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,777.5 | 3,606.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,558.0 | 1,192.5 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,980.5 | 1,302.0 | 3.83× faster |
| expand dims | 1,024 elements | 1,247.5 | 325.7 | 3.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,193.5 | 1,093.0 | 3.84× faster |
| unique: return index | 512 elements | 14,773.3 | 3,838.0 | 3.85× faster |
| Output reuse: not equal | 8 × 3, float64 | 664.0 | 172.5 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,452.0 | 2,972.5 | 3.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,562.0 | 1,440.5 | 3.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,351.5 | 349.0 | 3.87× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,032.4 | 12,379.0 | 3.88× faster |
| tan | 1,024 elements | 8,136.0 | 2,094.4 | 3.88× faster |
| 2D vector addition | indexed row, tuple as right operand | 868.3 | 223.4 | 3.89× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,069.0 | 274.5 | 3.89× faster |
| linspace: dtype=int64 | 512 samples | 6,910.5 | 1,774.1 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 840.3 | 215.4 | 3.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,020.5 | 1,286.0 | 3.90× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,409.5 | 361.0 | 3.90× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 849.3 | 217.4 | 3.91× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,303.9 | 1,354.4 | 3.92× faster |
| expand dims | 3 elements | 1,274.2 | 324.7 | 3.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,599.5 | 1,423.5 | 3.93× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,147.1 | 291.5 | 3.94× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,130.0 | 286.5 | 3.94× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,515.6 | 637.8 | 3.94× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,287.0 | 578.5 | 3.95× faster |
| full like | 3 elements | 842.6 | 213.1 | 3.95× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,398.5 | 353.5 | 3.96× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,667.0 | 1,431.5 | 3.96× faster |
| identity | 2 × 2 | 1,406.7 | 355.2 | 3.96× faster |
| 2D vector addition | indexed row, tuple as left operand | 863.2 | 217.9 | 3.96× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,494.0 | 377.0 | 3.96× faster |
| rad2deg | 1,024 elements | 1,751.4 | 441.9 | 3.96× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,081.0 | 272.5 | 3.97× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,210.5 | 1,565.0 | 3.97× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,056.5 | 266.0 | 3.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,980.0 | 1,253.5 | 3.97× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,347.0 | 590.5 | 3.97× faster |
| Output reuse: less equal | 8 × 3, float64 | 667.7 | 167.8 | 3.98× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,651.1 | 414.8 | 3.98× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,654.5 | 415.6 | 3.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 865.7 | 217.3 | 3.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,005.5 | 1,505.0 | 3.99× faster |
| 3D vector addition | indexed row, tuple as right operand | 899.1 | 225.1 | 3.99× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,085.0 | 271.5 | 4.00× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 865.5 | 216.5 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,621.5 | 1,653.5 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 870.0 | 217.1 | 4.01× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,460.5 | 613.0 | 4.01× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,338.5 | 582.5 | 4.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,163.0 | 3,274.0 | 4.02× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,496.0 | 1,363.0 | 4.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,224.5 | 1,047.0 | 4.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,437.5 | 3,081.0 | 4.04× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,212.0 | 794.5 | 4.04× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 863.7 | 213.6 | 4.04× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,479.0 | 613.0 | 4.04× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,480.0 | 613.0 | 4.05× faster |
| linspace: dtype=float64 | 512 samples | 5,526.1 | 1,365.9 | 4.05× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,999.5 | 1,235.5 | 4.05× faster |
| Output reuse: greater | 8 × 3, float64 | 694.3 | 171.5 | 4.05× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,346.5 | 579.5 | 4.05× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,425.5 | 599.0 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,839.0 | 3,167.5 | 4.05× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,360.0 | 582.0 | 4.05× faster |
| degrees | 1,024 elements | 1,778.8 | 438.3 | 4.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 20,970.0 | 5,157.5 | 4.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,187.5 | 3,243.0 | 4.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,502.5 | 1,353.0 | 4.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,666.5 | 1,391.0 | 4.07× faster |
| 3D vector addition | indexed row, tuple as left operand | 894.2 | 219.4 | 4.08× faster |
| Array protocol: iter | 3 int64 elements | 572.0 | 140.3 | 4.08× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,165.2 | 285.6 | 4.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 895.7 | 219.5 | 4.08× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 859.7 | 210.6 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,362.0 | 1,800.0 | 4.09× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,912.5 | 5,355.0 | 4.09× faster |
| round | 1,024 elements | 1,304.1 | 318.6 | 4.09× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 896.6 | 218.9 | 4.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,023.5 | 982.0 | 4.10× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,471.5 | 603.0 | 4.10× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,353.5 | 573.5 | 4.10× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,383.0 | 337.0 | 4.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,050.5 | 1,718.0 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,227.0 | 3,220.0 | 4.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,671.0 | 4,780.5 | 4.11× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,306.0 | 317.0 | 4.12× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 901.9 | 218.8 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,293.5 | 556.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,291.0 | 555.0 | 4.13× faster |
| full | 3 elements | 695.1 | 168.1 | 4.14× faster |
| positive | 1,024 elements | 813.0 | 196.5 | 4.14× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,995.8 | 723.6 | 4.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,448.0 | 349.5 | 4.14× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,046.0 | 1,217.5 | 4.14× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,932.8 | 466.3 | 4.14× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 2,933.2 | 706.1 | 4.15× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,750.1 | 1,622.9 | 4.16× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 909.0 | 218.1 | 4.17× faster |
| broadcast shapes | 3 elements | 1,135.1 | 272.3 | 4.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,160.5 | 1,237.5 | 4.17× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 886.3 | 212.3 | 4.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,471.0 | 590.5 | 4.18× faster |
| amax | 1,024 elements | 1,473.3 | 351.7 | 4.19× faster |
| indices | 32 × 32 | 3,256.0 | 773.2 | 4.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,984.5 | 4,980.0 | 4.21× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,420.5 | 337.0 | 4.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,126.5 | 1,214.5 | 4.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,531.0 | 1,542.5 | 4.23× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,451.0 | 578.5 | 4.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,726.0 | 407.0 | 4.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,502.5 | 590.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,343.5 | 552.5 | 4.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,262.0 | 1,004.5 | 4.24× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,778.5 | 890.0 | 4.25× faster |
| amin | 1,024 elements | 1,503.8 | 353.8 | 4.25× faster |
| broadcast shapes | 1,024 elements | 1,158.8 | 272.5 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,052.0 | 247.0 | 4.26× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,429.0 | 570.0 | 4.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,756.5 | 5,316.5 | 4.28× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,358.1 | 784.5 | 4.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,232.5 | 5,193.0 | 4.28× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,899.0 | 910.5 | 4.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,197.0 | 5,180.0 | 4.29× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,123.3 | 494.9 | 4.29× faster |
| Output reuse: var | 512 × 3, float64 | 28,976.7 | 6,751.6 | 4.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,376.5 | 320.5 | 4.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,484.5 | 1,274.5 | 4.30× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,399.5 | 325.0 | 4.31× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,475.5 | 574.5 | 4.31× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,841.5 | 659.3 | 4.31× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 806.3 | 186.8 | 4.32× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,044.2 | 704.8 | 4.32× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,380.5 | 551.0 | 4.32× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,327.0 | 538.5 | 4.32× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,544.0 | 2,208.2 | 4.32× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,575.0 | 594.5 | 4.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,376.0 | 548.0 | 4.34× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,312.5 | 531.5 | 4.35× faster |
| broadcast to | 3 elements | 2,099.4 | 482.5 | 4.35× faster |
| identity | 32 × 32 | 1,932.9 | 443.9 | 4.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,679.5 | 845.0 | 4.35× faster |
| clip | 1,024 elements | 2,407.3 | 552.8 | 4.35× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,085.0 | 249.0 | 4.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,463.4 | 793.1 | 4.37× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,331.5 | 304.5 | 4.37× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 732.9 | 167.4 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,378.0 | 542.5 | 4.38× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,270.4 | 3,022.2 | 4.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,899.7 | 660.0 | 4.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,834.5 | 4,963.5 | 4.40× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,526.5 | 573.5 | 4.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,654.0 | 601.5 | 4.41× faster |
| vecdot | 3 elements | 680.9 | 154.1 | 4.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,685.5 | 5,134.0 | 4.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,226.5 | 956.5 | 4.42× faster |
| broadcast to | 1,024 elements | 2,134.9 | 483.1 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,307.0 | 521.5 | 4.42× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,524.0 | 570.0 | 4.43× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 770.5 | 174.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,373.5 | 536.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,605.0 | 588.0 | 4.43× faster |
| repeat | 3 elements | 863.5 | 194.7 | 4.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,366.5 | 308.0 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,530.5 | 570.0 | 4.44× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 740.1 | 166.6 | 4.44× faster |
| in-place bitwise xor | 1,024 elements | 1,133.5 | 255.0 | 4.45× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,581.4 | 1,253.9 | 4.45× faster |
| Array method: any | 1,024 elements | 1,425.8 | 320.3 | 4.45× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,293.5 | 290.5 | 4.45× faster |
| Output reuse: std | 512 × 3, float64 | 29,850.1 | 6,689.4 | 4.46× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,389.0 | 311.0 | 4.47× faster |
| Output reuse: right shift | 8 × 3, int64 | 761.0 | 170.1 | 4.47× faster |
| meshgrid | two 32-element vectors | 12,048.5 | 2,689.7 | 4.48× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,533.0 | 564.5 | 4.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,873.5 | 863.0 | 4.49× faster |
| 2D vector addition | existing row, tuple as right operand | 682.3 | 151.8 | 4.49× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 758.8 | 168.6 | 4.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 833.0 | 184.5 | 4.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,710.5 | 1,264.5 | 4.52× faster |
| integer power | 1,024 elements, int64 | 2,375.1 | 525.9 | 4.52× faster |
| interp | 1,024 elements | 7,346.4 | 1,624.5 | 4.52× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,477.0 | 547.5 | 4.52× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,485.0 | 549.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,360.5 | 1,183.5 | 4.53× faster |
| in-place bitwise or | 1,024 elements | 1,131.0 | 249.0 | 4.54× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,190.0 | 2,243.4 | 4.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,123.0 | 247.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,882.0 | 1,293.5 | 4.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,084.5 | 1,118.0 | 4.55× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,142.7 | 2,669.2 | 4.55× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,415.5 | 530.8 | 4.55× faster |
| integer pow | 1,024 elements, int64 | 2,381.1 | 523.1 | 4.55× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,380.0 | 302.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,511.5 | 549.5 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,550.5 | 558.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,399.0 | 1,181.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,255.0 | 274.0 | 4.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,583.0 | 1,000.5 | 4.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,851.5 | 840.0 | 4.59× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,629.0 | 572.5 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,382.0 | 1,171.5 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,789.5 | 1,477.5 | 4.60× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,435.5 | 530.0 | 4.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,148.0 | 1,770.0 | 4.60× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,724.1 | 6,447.7 | 4.61× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,360.5 | 512.0 | 4.61× faster |
| in-place bitwise and | 1,024 elements | 1,153.0 | 250.0 | 4.61× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,066.6 | 6,515.3 | 4.61× faster |
| Output reuse: mean | 512 × 3, float64 | 11,330.6 | 2,454.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,243.0 | 1,134.5 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,301.5 | 498.0 | 4.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,439.4 | 743.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,396.0 | 517.5 | 4.63× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 852.0 | 184.0 | 4.63× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.0 | 240.0 | 4.64× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,329.0 | 502.0 | 4.64× faster |
| 3D vector addition | existing row, tuple as right operand | 712.8 | 153.5 | 4.64× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,992.2 | 6,242.5 | 4.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,913.5 | 1,703.5 | 4.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,526.5 | 4,416.5 | 4.65× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,431.0 | 523.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,513.0 | 540.5 | 4.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,797.0 | 1,245.0 | 4.66× faster |
| 2D vector addition | existing row, tuple as left operand | 683.1 | 146.7 | 4.66× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,276.5 | 274.0 | 4.66× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,320.5 | 497.5 | 4.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,654.5 | 4,425.5 | 4.67× faster |
| Arguments: std correction | 512 × 3, float64 | 29,931.6 | 6,408.5 | 4.67× faster |
| linalg.det | 32 × 32 | 9,656.1 | 2,067.3 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,465.0 | 527.0 | 4.68× faster |
| determinant | 32 × 32 | 9,621.9 | 2,055.0 | 4.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,925.0 | 837.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,524.0 | 538.0 | 4.69× faster |
| Output reuse: left shift | 8 × 3, int64 | 761.5 | 162.2 | 4.69× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,371.0 | 505.0 | 4.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,844.7 | 605.7 | 4.70× faster |
| Output reuse: radians | 512 × 3, float64 | 2,423.0 | 515.9 | 4.70× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,576.5 | 547.5 | 4.71× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,872.5 | 6,122.5 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,422.5 | 513.5 | 4.72× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,937.0 | 5,494.0 | 4.72× faster |
| linspace: retstep=True | 512 samples | 5,071.0 | 1,073.3 | 4.72× faster |
| fabs | 1,024 elements | 1,805.2 | 382.0 | 4.73× faster |
| Arguments: var correction | 512 × 3, float64 | 29,038.1 | 6,139.4 | 4.73× faster |
| bincount | 1,024 elements | 1,302.2 | 275.1 | 4.73× faster |
| where | 3 elements | 803.3 | 169.7 | 4.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,180.0 | 4,465.0 | 4.74× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,456.5 | 517.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,318.0 | 1,118.5 | 4.75× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,377.3 | 499.8 | 4.76× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,326.5 | 488.5 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,438.5 | 1,141.5 | 4.76× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,234.5 | 5,504.0 | 4.77× faster |
| integer operator.power | 1,024 elements, int64 | 2,427.2 | 508.9 | 4.77× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,479.0 | 519.5 | 4.77× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,457.0 | 514.0 | 4.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,326.0 | 903.0 | 4.79× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,594.5 | 541.0 | 4.80× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,125.5 | 234.5 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 891.0 | 185.5 | 4.80× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,576.0 | 536.0 | 4.81× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,526.0 | 525.5 | 4.81× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 692.3 | 144.0 | 4.81× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,163.0 | 241.5 | 4.82× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 917.5 | 190.5 | 4.82× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,509.5 | 521.0 | 4.82× faster |
| count nonzero | 1,024 elements | 785.5 | 162.7 | 4.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,140.5 | 4,585.5 | 4.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,520.5 | 4,445.0 | 4.84× faster |
| 3D vector addition | existing row, tuple as left operand | 719.6 | 148.6 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,516.0 | 1,137.5 | 4.85× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,814.5 | 786.0 | 4.85× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,515.0 | 723.1 | 4.86× faster |
| 2D vector subtraction | existing row, tuple as left operand | 704.0 | 144.8 | 4.86× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,966.5 | 1,225.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,262.5 | 1,079.5 | 4.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,207.5 | 4,553.0 | 4.88× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,083.2 | 835.7 | 4.89× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,538.5 | 519.0 | 4.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,154.0 | 4,528.5 | 4.89× faster |
| repeat | 1,024 elements | 2,899.7 | 592.6 | 4.89× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,990.5 | 815.4 | 4.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,227.5 | 1,067.5 | 4.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,427.5 | 904.0 | 4.90× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 710.2 | 144.8 | 4.90× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,101.8 | 3,892.2 | 4.91× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,437.5 | 496.5 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,485.0 | 1,116.5 | 4.91× faster |
| matmul | 3 elements | 785.1 | 159.8 | 4.91× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,425.5 | 493.5 | 4.91× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,516.5 | 512.0 | 4.92× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 42,663.8 | 8,680.2 | 4.92× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 719.2 | 146.3 | 4.92× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,737.0 | 1,166.5 | 4.92× faster |
| outer | 3 elements | 1,700.0 | 345.3 | 4.92× faster |
| 2D vector subtraction | existing row, tuple as right operand | 697.2 | 141.6 | 4.92× faster |
| Output reuse: stack | 512 × 3, float64 | 7,144.5 | 1,450.9 | 4.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,259.0 | 4,520.0 | 4.92× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,140.0 | 231.0 | 4.94× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,360.0 | 1,086.0 | 4.94× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 943.0 | 191.0 | 4.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 708.5 | 143.5 | 4.94× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,079.0 | 1,028.5 | 4.94× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,165.5 | 236.0 | 4.94× faster |
| interp.unordered | 1,024 elements | 61,469.8 | 12,442.0 | 4.94× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,200.5 | 1,049.5 | 4.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,216.5 | 850.5 | 4.96× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 723.0 | 145.7 | 4.96× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 946.5 | 190.5 | 4.97× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,230.0 | 247.5 | 4.97× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,555.5 | 915.5 | 4.98× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,142.0 | 229.5 | 4.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,749.5 | 953.5 | 4.98× faster |
| Array method: sum | 3 elements | 525.0 | 105.2 | 4.99× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,553.5 | 1,713.1 | 4.99× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,223.0 | 1,045.5 | 5.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,665.5 | 933.0 | 5.00× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 695.6 | 139.1 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,336.5 | 466.5 | 5.01× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,238.0 | 247.0 | 5.01× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,311.0 | 261.0 | 5.02× faster |
| 3D vector subtraction | existing row, tuple as left operand | 744.9 | 148.2 | 5.03× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,123.5 | 223.5 | 5.03× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,033.0 | 1,000.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,238.0 | 1,039.5 | 5.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,039.5 | 5,359.0 | 5.05× faster |
| 3D vector subtraction | existing row, tuple as right operand | 735.4 | 145.7 | 5.05× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,959.0 | 1,177.0 | 5.06× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 737.0 | 145.5 | 5.07× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,690.3 | 531.1 | 5.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,050.5 | 997.0 | 5.07× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,290.0 | 1,043.5 | 5.07× faster |
| array split | 1,024 elements | 5,733.1 | 1,129.9 | 5.07× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,089.5 | 214.5 | 5.08× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,557.2 | 1,683.4 | 5.08× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,182.7 | 1,019.5 | 5.08× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,376.5 | 270.5 | 5.09× faster |
| split | 1,024 elements | 6,211.6 | 1,220.0 | 5.09× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,507.5 | 5,399.0 | 5.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,673.5 | 915.0 | 5.11× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,137.0 | 222.5 | 5.11× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 723.2 | 141.4 | 5.11× faster |
| flatnonzero | 1,024 elements | 3,395.5 | 663.7 | 5.12× faster |
| linspace: endpoint=False | 512 samples | 4,482.1 | 874.1 | 5.13× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,177.0 | 229.5 | 5.13× faster |
| nonzero | 1,024 elements | 2,908.9 | 565.7 | 5.14× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,178.0 | 229.0 | 5.14× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,674.0 | 907.0 | 5.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,917.0 | 1,729.0 | 5.16× faster |
| array | 1,024 elements | 30,249.5 | 5,859.3 | 5.16× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,469.5 | 478.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,480.0 | 480.0 | 5.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,795.0 | 1,309.5 | 5.19× faster |
| prod | 1,024 elements | 2,364.7 | 455.7 | 5.19× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,768.5 | 1,303.0 | 5.19× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,763.0 | 915.5 | 5.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,369.5 | 262.5 | 5.22× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,362.5 | 450.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,136.0 | 1,739.5 | 5.25× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,106.2 | 781.4 | 5.25× faster |
| array split | 3 elements | 4,906.8 | 932.4 | 5.26× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,221.9 | 422.0 | 5.27× faster |
| Array method: mean | 1,024 elements | 2,299.5 | 436.2 | 5.27× faster |
| Array protocol: repr | 1,024 int64 elements | 30,301.2 | 5,735.5 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,539.5 | 480.0 | 5.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,870.0 | 1,109.0 | 5.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,919.0 | 1,117.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,560.0 | 482.5 | 5.31× faster |
| deg2rad | 1,024 elements | 1,774.7 | 333.9 | 5.32× faster |
| radians | 1,024 elements | 1,770.4 | 332.9 | 5.32× faster |
| split | 3 elements | 5,428.0 | 1,020.0 | 5.32× faster |
| arctan2 | 1,024 elements | 16,683.8 | 3,134.4 | 5.32× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,400.5 | 450.5 | 5.33× faster |
| zeros like: dtype=bool | 8 elements | 1,060.5 | 199.0 | 5.33× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,440.9 | 1,396.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,245.0 | 421.0 | 5.33× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,594.8 | 1,797.8 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,463.5 | 459.5 | 5.36× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,456.5 | 457.5 | 5.37× faster |
| sinh | 1,024 elements | 13,977.2 | 2,594.3 | 5.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 872.0 | 5.39× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,296.0 | 424.5 | 5.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,521.5 | 465.5 | 5.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,415.0 | 445.5 | 5.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,791.0 | 882.0 | 5.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,445.5 | 450.0 | 5.43× faster |
| searchsorted | 3 elements | 892.1 | 164.1 | 5.44× faster |
| meshgrid | two 3-element vectors | 10,619.8 | 1,949.8 | 5.45× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,359.5 | 433.0 | 5.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,327.0 | 426.5 | 5.46× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,019.6 | 2,383.1 | 5.46× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,315.5 | 423.0 | 5.47× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,400.5 | 438.5 | 5.47× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,306.0 | 421.0 | 5.48× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,016.5 | 915.5 | 5.48× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,305.5 | 420.0 | 5.49× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,201.0 | 946.0 | 5.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,716.0 | 857.5 | 5.50× faster |
| zeros like: dtype=int | 8 elements | 1,043.5 | 189.7 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,956.5 | 900.0 | 5.51× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,539.5 | 461.0 | 5.51× faster |
| around | 3 elements | 978.7 | 177.4 | 5.52× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,410.0 | 434.5 | 5.55× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,587.4 | 1,006.7 | 5.55× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 42,408.0 | 7,627.5 | 5.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,558.0 | 460.0 | 5.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,355.5 | 423.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,322.5 | 417.0 | 5.57× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,546.5 | 1,711.5 | 5.58× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,802.2 | 858.4 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,820.5 | 861.5 | 5.60× faster |
| integer operator.matmul | 3 elements, int64 | 782.3 | 139.8 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,412.0 | 431.0 | 5.60× faster |
| zeros like: dtype=float | 8 elements | 1,059.4 | 189.0 | 5.61× faster |
| operator.left shift | 1,024 elements | 1,399.0 | 248.8 | 5.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,867.5 | 865.0 | 5.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,477.5 | 440.0 | 5.63× faster |
| argsort | 3 elements, non-monotonic | 1,151.6 | 204.3 | 5.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,368.5 | 770.5 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,439.5 | 429.5 | 5.68× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,313.0 | 407.0 | 5.68× faster |
| zeros like: dtype=bool | 512 elements | 1,150.2 | 202.2 | 5.69× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,473.5 | 433.5 | 5.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,371.0 | 240.0 | 5.71× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,119.4 | 1,595.3 | 5.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,397.0 | 769.0 | 5.72× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,361.5 | 238.0 | 5.72× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,429.5 | 249.5 | 5.73× faster |
| Arguments: interp period | 8 elements | 9,308.5 | 1,623.7 | 5.73× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,411.0 | 419.5 | 5.75× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,334.9 | 232.1 | 5.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,287.5 | 397.5 | 5.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,607.0 | 453.0 | 5.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,238.5 | 910.0 | 5.76× faster |
| Output reuse: round | 8 × 3, float64 | 941.6 | 163.5 | 5.76× faster |
| argmax | 3 elements | 901.2 | 156.4 | 5.76× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,452.5 | 1,119.0 | 5.77× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,617.5 | 453.5 | 5.77× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,345.0 | 406.0 | 5.78× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 932.6 | 161.3 | 5.78× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,525.5 | 436.5 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,741.5 | 819.5 | 5.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,382.5 | 410.5 | 5.80× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,377.5 | 754.0 | 5.81× faster |
| Array method: all | 3 elements | 1,037.3 | 177.8 | 5.83× faster |
| in-place bitwise xor | 3 elements | 842.0 | 144.0 | 5.85× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,421.5 | 243.0 | 5.85× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,742.0 | 810.5 | 5.85× faster |
| argmin | 3 elements | 909.6 | 155.4 | 5.85× faster |
| Output reuse: take | 512 × 3, float64 | 3,447.9 | 588.9 | 5.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,276.0 | 387.5 | 5.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,464.5 | 419.5 | 5.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,926.5 | 838.0 | 5.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,942.5 | 1,180.5 | 5.88× faster |
| isclose | 1,024 elements | 16,606.3 | 2,815.6 | 5.90× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,558.6 | 2,127.9 | 5.90× faster |
| ptp | 3 elements | 1,959.9 | 330.7 | 5.93× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,270.5 | 381.5 | 5.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,611.0 | 771.0 | 5.98× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 43,030.0 | 7,177.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,342.0 | 390.5 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 396.0 | 6.00× faster |
| zeros like: dtype=int | 512 elements | 1,335.1 | 222.1 | 6.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,332.5 | 387.5 | 6.02× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,329.5 | 387.0 | 6.02× faster |
| in-place right shift | 3 elements | 867.5 | 144.0 | 6.02× faster |
| in-place left shift | 3 elements | 865.0 | 143.5 | 6.03× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,468.5 | 409.0 | 6.04× faster |
| interp.periodic | 3 elements | 8,885.9 | 1,472.1 | 6.04× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,593.5 | 429.0 | 6.05× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,453.0 | 405.0 | 6.06× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,938.2 | 814.3 | 6.06× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,443.5 | 402.5 | 6.07× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,649.9 | 436.2 | 6.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,574.0 | 422.5 | 6.09× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,429.5 | 398.5 | 6.10× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,137.7 | 350.3 | 6.10× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,349.6 | 548.8 | 6.10× faster |
| zeros like: dtype=float | 512 elements | 1,347.8 | 220.8 | 6.10× faster |
| in-place bitwise and | 3 elements | 903.5 | 148.0 | 6.10× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,043.0 | 662.0 | 6.11× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,468.0 | 404.0 | 6.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,277.5 | 1,022.5 | 6.14× faster |
| Output reuse: sinh | 512 × 3, float64 | 22,123.4 | 3,603.0 | 6.14× faster |
| in-place bitwise or | 3 elements | 868.5 | 141.0 | 6.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,426.0 | 1,042.0 | 6.17× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,707.4 | 438.2 | 6.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,713.0 | 600.5 | 6.18× faster |
| in-place mod | 3 elements | 868.5 | 140.0 | 6.20× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,948.9 | 474.9 | 6.21× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,355.5 | 1,342.5 | 6.22× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,325.0 | 373.5 | 6.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,875.5 | 782.0 | 6.23× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,350.6 | 3,262.9 | 6.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,177.5 | 1,304.5 | 6.27× faster |
| ones like | 3 elements | 1,038.0 | 165.5 | 6.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,127.0 | 1,295.5 | 6.27× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,445.5 | 389.0 | 6.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,231.7 | 672.7 | 6.29× faster |
| hstack | 3 elements | 1,211.8 | 192.6 | 6.29× faster |
| allclose | 1,024 elements | 18,717.4 | 2,972.2 | 6.30× faster |
| operator.matmul | 3 elements | 797.0 | 126.5 | 6.30× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,147.0 | 814.0 | 6.32× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,844.0 | 291.4 | 6.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,105.5 | 648.5 | 6.33× faster |
| inner | 3 elements | 744.6 | 117.6 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,431.5 | 1,331.0 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,241.5 | 1,301.0 | 6.33× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,151.6 | 963.9 | 6.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,127.5 | 1,273.5 | 6.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,852.0 | 1,073.5 | 6.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,880.5 | 1,068.5 | 6.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,589.0 | 1,332.5 | 6.45× faster |
| 2D vector cross product | pre-existing rows | 447.9 | 69.4 | 6.45× faster |
| Array method: mean | 3 elements | 1,940.3 | 299.2 | 6.48× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,809.1 | 10,396.9 | 6.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,585.5 | 1,314.0 | 6.53× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,729.0 | 566.5 | 6.58× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,858.8 | 281.3 | 6.61× faster |
| Output reuse: sum | 8 × 3, float64 | 1,860.4 | 280.1 | 6.64× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,302.5 | 346.5 | 6.65× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,517.9 | 10,289.5 | 6.66× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,443.1 | 216.7 | 6.66× faster |
| cumsum | 3 elements | 1,287.9 | 192.6 | 6.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,613.2 | 540.2 | 6.69× faster |
| Arguments: unique options | 512 elements | 31,544.6 | 4,698.5 | 6.71× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,470.6 | 514.3 | 6.75× faster |
| tile | 1,024 elements | 2,854.6 | 422.5 | 6.76× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,022.5 | 593.5 | 6.78× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,817.0 | 415.5 | 6.78× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,791.6 | 264.2 | 6.78× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,379.9 | 643.1 | 6.81× faster |
| Output reuse: prod | 512 × 3, float64 | 8,697.5 | 1,273.8 | 6.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,353.0 | 344.5 | 6.83× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,210.9 | 614.9 | 6.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,045.5 | 590.0 | 6.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,432.0 | 1,665.5 | 6.86× faster |
| remainder | 1,024 elements | 8,076.4 | 1,170.3 | 6.90× faster |
| sum | 1,024 elements | 1,619.0 | 233.2 | 6.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,970.0 | 571.5 | 6.95× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,269.0 | 326.0 | 6.96× faster |
| linspace | 1,024 elements | 5,270.5 | 756.3 | 6.97× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,038.0 | 579.0 | 6.97× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,320.5 | 332.0 | 6.99× faster |
| round | 3 elements | 911.2 | 130.0 | 7.01× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,285.5 | 4,600.5 | 7.02× faster |
| zeros like | 1,024 elements | 1,269.4 | 180.2 | 7.04× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,257.0 | 319.0 | 7.08× faster |
| mod | 1,024 elements | 8,287.7 | 1,169.4 | 7.09× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,280.0 | 319.0 | 7.15× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,483.5 | 8,590.8 | 7.16× faster |
| Output reuse: take | 8 × 3, float64 | 1,475.5 | 205.9 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,505.0 | 349.0 | 7.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,003.0 | 557.5 | 7.18× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,787.8 | 248.9 | 7.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,847.0 | 535.0 | 7.19× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,706.5 | 2,462.0 | 7.19× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,495.4 | 486.0 | 7.19× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,314.5 | 321.0 | 7.21× faster |
| Output reuse: prod | 8 × 3, float64 | 1,792.2 | 248.0 | 7.23× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,484.8 | 1,725.6 | 7.24× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,734.0 | 1,068.0 | 7.24× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,901.5 | 538.5 | 7.25× faster |
| indices | 2 × 2 | 2,273.4 | 313.4 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,576.0 | 355.0 | 7.26× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,768.0 | 1,068.5 | 7.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,802.5 | 383.0 | 7.32× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,675.9 | 228.7 | 7.33× faster |
| ones | 3 elements | 787.0 | 107.2 | 7.34× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,668.0 | 499.5 | 7.34× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,468.6 | 199.9 | 7.35× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,892.8 | 8,554.7 | 7.35× faster |
| var | 1,024 elements | 10,023.9 | 1,362.7 | 7.36× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,794.4 | 243.6 | 7.37× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,778.7 | 239.9 | 7.41× faster |
| ravel multi index | 1,024 elements | 6,085.1 | 819.7 | 7.42× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,784.1 | 1,182.8 | 7.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,478.0 | 333.5 | 7.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,690.9 | 630.3 | 7.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,963.5 | 397.5 | 7.46× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,947.5 | 395.0 | 7.46× faster |
| Output reuse: amin | 8 × 3, float64 | 2,043.4 | 273.7 | 7.47× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,575.9 | 3,549.7 | 7.49× faster |
| dot | 3 elements | 519.0 | 69.3 | 7.49× faster |
| 2D vector dot product | pre-existing rows | 518.2 | 69.1 | 7.50× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,397.2 | 585.6 | 7.51× faster |
| isneginf | 3 elements | 1,235.0 | 164.4 | 7.51× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,860.6 | 247.1 | 7.53× faster |
| 3D vector dot product | pre-existing rows | 519.5 | 68.9 | 7.54× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,275.5 | 301.5 | 7.55× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,406.0 | 318.5 | 7.55× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,642.0 | 216.6 | 7.58× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,867.6 | 245.9 | 7.59× faster |
| Output reuse: amax | 8 × 3, float64 | 2,061.1 | 269.9 | 7.64× faster |
| std | 1,024 elements | 10,771.5 | 1,409.2 | 7.64× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,225.0 | 291.0 | 7.65× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,909.8 | 249.7 | 7.65× faster |
| diagflat | 32 elements | 4,065.6 | 531.4 | 7.65× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,302.0 | 300.5 | 7.66× faster |
| Output reuse: all | 8 × 3, float64 | 1,865.7 | 243.3 | 7.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,125.5 | 276.5 | 7.69× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,645.5 | 2,813.5 | 7.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,673.5 | 606.0 | 7.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,454.0 | 318.0 | 7.72× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,177.5 | 282.0 | 7.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,662.5 | 603.5 | 7.73× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,284.7 | 424.2 | 7.74× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,418.5 | 312.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,411.5 | 311.0 | 7.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,183.5 | 280.5 | 7.78× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 2,885.1 | 370.5 | 7.79× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,275.5 | 292.0 | 7.79× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,780.5 | 356.0 | 7.81× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,865.5 | 1,517.5 | 7.82× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,011.0 | 384.0 | 7.84× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,967.5 | 377.0 | 7.87× faster |
| isposinf | 3 elements | 1,530.1 | 194.0 | 7.89× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,253.0 | 285.5 | 7.89× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 48,385.4 | 6,098.3 | 7.93× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,305.5 | 290.5 | 7.94× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,326.0 | 293.0 | 7.94× faster |
| Output reuse: any | 8 × 3, float64 | 1,890.3 | 238.1 | 7.94× faster |
| clip | 3 elements | 1,743.6 | 219.2 | 7.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,121.5 | 642.5 | 7.97× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,965.5 | 371.0 | 7.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,082.5 | 384.5 | 8.02× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,605.0 | 323.5 | 8.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,844.0 | 601.0 | 8.06× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,950.5 | 366.0 | 8.06× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,191.9 | 2,499.1 | 8.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,909.5 | 359.5 | 8.09× faster |
| unique: return index | 8 elements | 4,741.4 | 585.6 | 8.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,109.5 | 999.0 | 8.12× faster |
| linspace: dtype=int64 | 8 samples | 5,542.9 | 682.5 | 8.12× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,350.5 | 289.0 | 8.13× faster |
| Output reuse: amin | 512 × 3, float64 | 18,843.0 | 2,310.5 | 8.16× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,980.9 | 610.0 | 8.17× faster |
| random.uniform | 3 elements | 1,747.5 | 213.4 | 8.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,584.0 | 559.5 | 8.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,674.5 | 569.5 | 8.21× faster |
| zeros like | 3 elements | 953.1 | 115.9 | 8.22× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,284.5 | 155.9 | 8.24× faster |
| mean | 1,024 elements | 2,564.8 | 310.1 | 8.27× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,038.5 | 367.0 | 8.28× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,525.5 | 304.5 | 8.29× faster |
| integer divmod | 1,024 elements, int64 | 10,101.0 | 1,214.2 | 8.32× faster |
| operator.divmod | 1,024 elements | 10,183.6 | 1,223.3 | 8.32× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,412.0 | 289.5 | 8.33× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,636.3 | 195.7 | 8.36× faster |
| diagflat | 3 elements | 3,625.9 | 432.8 | 8.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,411.0 | 287.5 | 8.39× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,346.0 | 279.5 | 8.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,891.0 | 344.0 | 8.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,165.0 | 257.5 | 8.41× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,403.0 | 285.0 | 8.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,979.0 | 353.0 | 8.44× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,156.0 | 610.5 | 8.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,882.5 | 341.0 | 8.45× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,196.0 | 614.0 | 8.46× faster |
| prod | 3 elements | 1,259.3 | 148.8 | 8.46× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,819.3 | 569.3 | 8.47× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,484.1 | 173.2 | 8.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,719.0 | 544.0 | 8.67× faster |
| 3D vector squared length | pre-existing rows | 563.5 | 64.8 | 8.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,903.5 | 333.5 | 8.71× faster |
| any | 3 elements | 1,733.7 | 197.7 | 8.77× faster |
| linspace: dtype=float64 | 8 samples | 4,630.6 | 525.8 | 8.81× faster |
| 2D vector squared length | pre-existing rows | 563.3 | 63.9 | 8.82× faster |
| Output reuse: amax | 512 × 3, float64 | 18,886.7 | 2,140.0 | 8.83× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,642.4 | 185.7 | 8.84× faster |
| squared length | 3 elements | 566.7 | 64.0 | 8.85× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,254.0 | 254.5 | 8.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,003.8 | 2,926.0 | 8.89× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,435.5 | 273.5 | 8.90× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,370.6 | 2,266.3 | 8.99× faster |
| linalg.det | 3 × 3 | 2,391.4 | 265.2 | 9.02× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,181.0 | 241.0 | 9.05× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,704.4 | 627.1 | 9.10× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,929.9 | 2,184.4 | 9.12× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,117.6 | 2,203.9 | 9.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,066.5 | 554.5 | 9.14× faster |
| determinant | 3 × 3 | 2,427.8 | 265.4 | 9.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,599.5 | 1,704.5 | 9.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,608.0 | 612.5 | 9.16× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,856.4 | 2,165.4 | 9.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,829.5 | 308.5 | 9.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,262.0 | 246.5 | 9.18× faster |
| cumprod | 3 elements | 1,329.7 | 143.9 | 9.24× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,578.5 | 278.0 | 9.28× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,834.8 | 518.6 | 9.32× faster |
| linspace: dtype=bool | 8 samples | 5,225.2 | 560.4 | 9.32× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,502.0 | 2,949.5 | 9.32× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,207.0 | 236.5 | 9.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,985.0 | 319.5 | 9.34× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 2,238.6 | 239.5 | 9.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,140.5 | 3,003.5 | 9.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,066.5 | 326.0 | 9.41× faster |
| Output reuse: all | 512 × 3, float64 | 8,375.9 | 886.8 | 9.45× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,790.6 | 189.4 | 9.45× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,763.5 | 3,136.5 | 9.49× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,364.5 | 249.0 | 9.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,411.0 | 565.5 | 9.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,288.5 | 237.0 | 9.66× faster |
| linspace: retstep=True | 8 samples | 4,217.6 | 430.3 | 9.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,407.0 | 245.0 | 9.82× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,442.0 | 246.0 | 9.93× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,789.3 | 279.8 | 9.97× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,628.3 | 262.8 | 10.00× faster |
| linspace: endpoint=False | 8 samples | 3,877.2 | 387.2 | 10.01× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,620.9 | 158.6 | 10.22× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,007.4 | 194.9 | 10.30× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,193.2 | 212.5 | 10.32× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,077.2 | 878.9 | 10.33× faster |
| Output reuse: any | 512 × 3, float64 | 7,652.9 | 738.4 | 10.36× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,014.2 | 290.7 | 10.37× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,824.7 | 175.5 | 10.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,730.8 | 5,816.4 | 10.44× faster |
| any | 1,024 elements | 2,073.8 | 198.0 | 10.47× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,755.0 | 5,787.8 | 10.50× faster |
| amin | 3 elements | 1,256.4 | 119.3 | 10.53× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,906.0 | 274.8 | 10.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,206.0 | 1,430.0 | 10.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,522.2 | 5,768.9 | 10.66× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,702.3 | 343.0 | 10.79× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,694.2 | 5,849.6 | 10.89× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,691.0 | 338.6 | 10.90× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,968.8 | 271.5 | 10.93× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,800.4 | 5,781.8 | 11.03× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,527.0 | 1,131.5 | 11.07× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,903.4 | 261.4 | 11.11× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,621.8 | 5,797.2 | 11.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,273.0 | 1,367.0 | 11.17× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,608.7 | 1,568.4 | 11.23× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,626.0 | 5,743.3 | 11.25× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,300.3 | 552.5 | 11.40× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,760.7 | 679.0 | 11.43× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,400.5 | 1,344.5 | 11.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,357.0 | 1,077.5 | 11.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,618.5 | 1,099.0 | 11.48× faster |
| amax | 3 elements | 1,272.2 | 109.9 | 11.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,558.0 | 1,084.5 | 11.58× faster |
| mean | 3 elements | 2,187.7 | 186.6 | 11.72× faster |
| sum | 3 elements | 1,311.4 | 111.7 | 11.74× faster |
| tile | 3 elements | 2,302.0 | 193.0 | 11.93× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,358.5 | 1,093.0 | 12.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,590.0 | 374.5 | 12.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,256.0 | 1,076.5 | 12.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,671.5 | 377.0 | 12.39× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,297.0 | 2,177.0 | 12.54× faster |
| integer mod | 1,024 elements, int64 | 8,490.1 | 675.1 | 12.58× faster |
| integer remainder | 1,024 elements, int64 | 8,477.9 | 672.8 | 12.60× faster |
| nansum | 1,024 elements, finite/NaN | 6,870.4 | 544.3 | 12.62× faster |
| argwhere | 3 elements | 1,933.1 | 153.1 | 12.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,591.0 | 1,075.5 | 12.64× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,980.5 | 2,288.5 | 12.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,699.5 | 1,076.5 | 12.73× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,754.6 | 215.7 | 12.77× faster |
| linalg.norm | 3 elements | 1,034.8 | 79.8 | 12.97× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,342.7 | 20,890.5 | 12.99× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,694.0 | 360.0 | 13.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,509.0 | 646.5 | 13.16× faster |
| 2D vector length (norm) | pre-existing rows | 1,042.0 | 78.7 | 13.24× faster |
| roll | 1,024 elements | 6,431.5 | 485.4 | 13.25× faster |
| operator.floordiv | 1,024 elements | 8,522.6 | 642.3 | 13.27× faster |
| integer floor divide | 1,024 elements, int64 | 8,531.1 | 642.4 | 13.28× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 76,053.9 | 5,706.3 | 13.33× faster |
| 3D vector length (norm) | pre-existing rows | 1,066.8 | 79.8 | 13.37× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,778.3 | 2,739.8 | 13.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,776.5 | 355.5 | 13.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,459.0 | 330.5 | 13.49× faster |
| unique: axis=0, return counts | 512 × 2 | 195,306.8 | 14,464.8 | 13.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,069.1 | 1,187.8 | 13.53× faster |
| 3D vector squared distance | pre-existing rows | 1,007.1 | 74.3 | 13.55× faster |
| Output reuse: mean | 8 × 3, float64 | 3,848.8 | 283.1 | 13.60× faster |
| distance | 3 elements | 1,541.3 | 112.5 | 13.70× faster |
| 2D vector distance | pre-existing rows | 1,519.4 | 110.8 | 13.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,866.5 | 1,078.0 | 13.79× faster |
| 3D vector distance | pre-existing rows | 1,559.3 | 112.6 | 13.85× faster |
| squared distance | 3 elements | 1,001.3 | 72.0 | 13.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,015.0 | 1,073.0 | 13.99× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,411.4 | 4,526.6 | 14.01× faster |
| all | 3 elements | 1,748.0 | 123.6 | 14.14× faster |
| random.seed | seed value | 1,381.8 | 97.0 | 14.25× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,018.5 | 911.8 | 14.28× faster |
| 2D vector squared distance | pre-existing rows | 1,009.0 | 70.5 | 14.31× faster |
| unravel index | 1,024 elements | 15,510.8 | 1,082.7 | 14.33× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,965.9 | 206.8 | 14.34× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,279.5 | 4,477.9 | 14.35× faster |
| unique: axis=0, return index | 512 × 2 | 207,498.1 | 14,448.7 | 14.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,948.0 | 820.5 | 14.56× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,937.2 | 1,572.8 | 14.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,641.5 | 313.0 | 14.83× faster |
| normalize | 3 elements | 1,735.0 | 115.8 | 14.98× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,978.0 | 398.5 | 15.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,848.5 | 786.5 | 15.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,810.0 | 252.5 | 15.09× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,847.4 | 4,527.2 | 15.21× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,540.5 | 166.9 | 15.22× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,750.0 | 1,877.5 | 15.31× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,619.0 | 14,879.4 | 15.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,027.5 | 782.0 | 15.38× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,752.5 | 1,865.5 | 15.41× faster |
| roll | 3 elements | 5,592.6 | 362.0 | 15.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,233.0 | 787.0 | 15.54× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,629.1 | 4,476.2 | 15.56× faster |
| Output reuse: var | 8 × 3, float64 | 9,720.0 | 624.3 | 15.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,919.5 | 250.0 | 15.68× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,732.5 | 360.0 | 15.92× faster |
| 3D vector normalization | pre-existing rows | 1,851.7 | 116.2 | 15.94× faster |
| 2D vector normalization | pre-existing rows | 1,837.8 | 114.9 | 15.99× faster |
| linspace | 3 elements | 4,068.8 | 251.0 | 16.21× faster |
| random.randint | 3 elements | 4,336.7 | 266.7 | 16.26× faster |
| Output reuse: std | 8 × 3, float64 | 10,239.2 | 620.6 | 16.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,087.8 | 186.3 | 16.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,842.0 | 772.0 | 16.63× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,158.1 | 3,710.3 | 16.75× faster |
| unique | 1,024 elements | 10,242.4 | 608.8 | 16.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,777.5 | 759.0 | 16.83× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,928.6 | 3,674.2 | 16.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,995.5 | 764.5 | 17.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,923.0 | 759.5 | 17.02× faster |
| nanmax | 3 elements, finite/NaN | 2,333.1 | 134.4 | 17.36× faster |
| mean function: out | 512 × 4 × 3, float64 | 63,149.4 | 3,627.9 | 17.41× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 63,570.0 | 3,644.4 | 17.44× faster |
| nanmin | 3 elements, finite/NaN | 2,381.7 | 136.2 | 17.49× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,758.8 | 271.3 | 17.54× faster |
| unique: return counts | 8 elements | 9,153.0 | 519.1 | 17.63× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 4,829.2 | 266.7 | 18.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,135.0 | 227.5 | 18.18× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,381.4 | 788.8 | 18.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,774.5 | 313.5 | 18.42× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,497.7 | 3,142.4 | 18.62× faster |
| Arguments: unique equal nan | 8 elements | 8,694.9 | 465.2 | 18.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,664.5 | 302.5 | 18.73× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,907.2 | 527.3 | 18.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,828.0 | 575.5 | 18.81× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,401.8 | 518.6 | 20.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,379.5 | 560.0 | 20.32× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,861.0 | 524.0 | 20.73× faster |
| Arguments: var correction | 8 × 3, float64 | 9,896.5 | 469.1 | 21.10× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,220.0 | 1,139.0 | 21.26× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,894.5 | 1,136.5 | 21.90× faster |
| Array protocol: contains | 3 int64 elements | 1,472.2 | 66.6 | 22.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,345.0 | 510.0 | 22.25× faster |
| Arguments: std correction | 8 × 3, float64 | 10,434.5 | 458.4 | 22.76× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,856.9 | 422.4 | 23.34× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,133.3 | 800.0 | 23.92× faster |
| Arguments: unique options | 8 elements | 18,700.0 | 779.2 | 24.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,475.4 | 434.8 | 24.09× faster |
| nansum | 3 elements, finite/NaN | 3,408.1 | 138.7 | 24.57× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,125.5 | 500.0 | 26.25× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,894.9 | 2,201.4 | 26.30× faster |
| isclose | 3 elements | 13,148.5 | 499.7 | 26.31× faster |
| unique | 3 elements | 7,167.0 | 271.8 | 26.37× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,955.0 | 2,195.7 | 26.39× faster |
| in-place mod | 1,024 elements | 9,024.5 | 341.5 | 26.43× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,860.5 | 483.0 | 26.63× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,728.6 | 2,117.2 | 27.74× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,649.5 | 512.5 | 28.58× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,580.0 | 509.5 | 28.62× faster |
| allclose | 3 elements | 14,848.2 | 341.8 | 43.44× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,061.1 | 944.8 | 44.52× faster |
| std | 3 elements | 9,003.7 | 199.6 | 45.11× faster |
| unique: axis=0, return index | 8 × 2 | 32,731.3 | 683.8 | 47.87× faster |
| var | 3 elements | 8,262.1 | 153.8 | 53.72× faster |
| unique: axis=0, return counts | 8 × 2 | 39,326.5 | 694.4 | 56.63× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,991.7 | 916.3 | 56.74× faster |
| 3D vector cross product | pre-existing rows | 15,117.0 | 124.2 | 121.71× faster |
| cross | 3 elements | 14,938.1 | 121.2 | 123.25× faster |
| Array protocol: repr | 3 int64 elements | 20,231.5 | 102.1 | 198.15× faster |
| coplanar | 4 points | 19,788.9 | 67.0 | 295.36× faster |
| coplanar | 1,024 points | 1,107,675.0 | 2,074.6 | 533.92× faster |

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

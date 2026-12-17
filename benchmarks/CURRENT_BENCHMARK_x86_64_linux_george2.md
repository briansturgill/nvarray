# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-16 17:33 MST on **george2**

**4250 benchmark measurements** · **2125 NumPy comparisons**

nvarray faster than NumPy: **2093/2125**
Median nvarray vs NumPy: **3.21× faster** · Average nvarray vs NumPy: **5.36× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 15,052.7 | 30,085.2 | 2.00× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 526.5 | 772.2 | 1.47× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 9,655.1 | 12,656.0 | 1.31× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 12,267.3 | 15,997.8 | 1.30× slower |
| Strided predicates: isnan **NumPy wins** | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,247.5 | 3,951.5 | 1.22× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 10,772.4 | 13,045.6 | 1.21× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 613.9 | 743.0 | 1.21× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 8,720.2 | 10,439.1 | 1.20× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 8,741.7 | 10,452.7 | 1.20× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 8,745.8 | 10,432.1 | 1.19× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 8,743.4 | 10,425.2 | 1.19× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 8,787.1 | 10,411.5 | 1.18× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 8,954.6 | 10,454.9 | 1.17× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 626.7 | 717.7 | 1.15× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 474.8 | 536.6 | 1.13× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 453.8 | 507.6 | 1.12× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 9,644.4 | 10,653.5 | 1.10× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 474.0 | 522.0 | 1.10× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 9,813.1 | 10,578.5 | 1.08× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 628.2 | 673.3 | 1.07× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 468.9 | 495.7 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 82.3 | 86.5 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.8 | 86.7 | 1.05× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 10,223.8 | 10,641.8 | 1.04× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 468.8 | 484.6 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.1 | 85.9 | 1.03× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 13,351.1 | 13,728.4 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.8 | 85.1 | 1.03× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 10,237.2 | 10,459.7 | 1.02× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 21,943.6 | 22,322.0 | 1.02× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 9,668.0 | 9,784.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.8 | 46.9 | 1.00× slower |
| divmod | 1,024 elements | 10,190.2 | 10,169.1 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 47.1 | 46.9 | 1.00× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 516.9 | 514.1 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 24,986.1 | 24,801.1 | 1.01× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,018.9 | 24,814.6 | 1.01× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 17,484.8 | 17,331.1 | 1.01× faster |
| Arguments: bincount weights | 512 elements | 1,006.8 | 982.3 | 1.02× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 13,350.2 | 13,002.1 | 1.03× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 13,357.3 | 12,994.6 | 1.03× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 13,358.4 | 12,972.1 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,753.0 | 66,654.3 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,955.5 | 60,077.7 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,653.8 | 21,531.4 | 1.05× faster |
| Array method: tolist | 1,024 elements | 13,728.1 | 12,867.5 | 1.07× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 498.3 | 464.8 | 1.07× faster |
| Column-major output: add | 16 × 8, float64, transposed | 501.2 | 467.4 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 215.7 | 200.1 | 1.08× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,135.8 | 8,440.7 | 1.08× faster |
| Array method: tolist | 3 elements | 124.8 | 113.4 | 1.10× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 9,283.6 | 8,432.6 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.8 | 121.8 | 1.12× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 22,737.1 | 20,197.9 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.9 | 121.3 | 1.13× faster |
| Array method: transpose | 3 elements | 237.0 | 209.7 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,696.8 | 2,385.5 | 1.13× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,606.8 | 3,174.3 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 139.7 | 122.8 | 1.14× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.9 | 125.6 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 139.1 | 122.2 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 287.5 | 248.7 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.2 | 150.4 | 1.18× faster |
| Array method: reshape | 1,024 elements | 207.9 | 176.4 | 1.18× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 515.4 | 436.4 | 1.18× faster |
| Array method: transpose | 1,024 elements | 252.5 | 213.0 | 1.19× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,576.5 | 1,315.0 | 1.20× faster |
| Array method: tobytes | 3 elements | 107.3 | 89.1 | 1.20× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 21,188.4 | 17,496.4 | 1.21× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 18,386.8 | 15,007.7 | 1.23× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 18,412.6 | 15,015.8 | 1.23× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,143.5 | 4,159.1 | 1.24× faster |
| Output reuse: floor | 512 × 3, float64 | 752.5 | 605.5 | 1.24× faster |
| Column-major output: add | 128 × 256, float64, transposed | 18,922.9 | 15,172.9 | 1.25× faster |
| Output reuse: ceil | 512 × 3, float64 | 752.4 | 601.5 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,088.6 | 2,468.7 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,382.5 | 9,709.3 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,314.8 | 51,008.4 | 1.28× faster |
| square | 3 elements | 368.8 | 287.4 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,261.5 | 45,328.5 | 1.29× faster |
| Output reuse: square | 8 × 3, float64 | 384.9 | 298.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,414.3 | 9,569.6 | 1.30× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 808.8 | 619.1 | 1.31× faster |
| Output reuse: divide | 512 × 3, float64 | 1,395.0 | 1,053.6 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.1 | 118.2 | 1.33× faster |
| sqrt | 1,024 elements | 1,144.5 | 860.3 | 1.33× faster |
| Array method: reshape | 3 elements | 208.5 | 155.7 | 1.34× faster |
| Output reuse: trunc | 8 × 3, float64 | 388.2 | 289.3 | 1.34× faster |
| Output reuse: multiply | 512 × 3, float64 | 902.7 | 672.2 | 1.34× faster |
| integer subtract | 1,024 elements, int64 | 616.3 | 458.9 | 1.34× faster |
| subtract | 1,024 elements | 779.7 | 573.3 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.2 | 117.7 | 1.36× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 9,220.1 | 6,592.9 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,586.0 | 1,130.0 | 1.40× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 40,651.8 | 28,955.7 | 1.40× faster |
| Output reuse: sinh | 8 × 3, float64 | 701.4 | 498.4 | 1.41× faster |
| Array method: ravel | 1,024 elements | 139.7 | 98.7 | 1.42× faster |
| Array method: ravel | 3 elements | 139.6 | 98.6 | 1.42× faster |
| Output reuse: floor divide | 8 × 3, float64 | 796.7 | 560.9 | 1.42× faster |
| floor | 1,024 elements | 609.5 | 427.7 | 1.43× faster |
| ceil | 1,024 elements | 607.2 | 422.1 | 1.44× faster |
| Output reuse: arccos | 8 × 3, float64 | 527.2 | 366.3 | 1.44× faster |
| isfinite | 1,024 elements | 608.5 | 422.7 | 1.44× faster |
| Output reuse: cos | 8 × 3, float64 | 522.7 | 361.7 | 1.45× faster |
| integer negative | 1,024 elements, int64 | 565.4 | 390.4 | 1.45× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 57,019.1 | 39,321.2 | 1.45× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 487.7 | 335.4 | 1.45× faster |
| Output reuse: power | 8 × 3, float64 | 995.4 | 684.0 | 1.46× faster |
| integer true divide | 1,024 elements, int64 | 2,290.3 | 1,569.9 | 1.46× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,235.5 | 844.0 | 1.46× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 491.6 | 335.5 | 1.47× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,318.6 | 899.4 | 1.47× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,620.0 | 18,819.8 | 1.47× faster |
| sqrt out | 512 elements | 777.2 | 528.8 | 1.47× faster |
| Column-major output: less | 16 × 8, float64, transposed | 491.7 | 334.0 | 1.47× faster |
| float64 | scalar 3 | 133.4 | 90.5 | 1.47× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,373.0 | 929.0 | 1.48× faster |
| float64 | scalar 1,024 | 133.7 | 90.3 | 1.48× faster |
| integer operator.negative | 1,024 elements, int64 | 565.2 | 379.7 | 1.49× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,052.4 | 5,399.5 | 1.49× faster |
| integer divide | 1,024 elements, int64 | 2,341.1 | 1,568.9 | 1.49× faster |
| normalize | 1,024 elements | 2,577.1 | 1,724.7 | 1.49× faster |
| divide | 1,024 elements | 935.8 | 622.0 | 1.50× faster |
| true divide | 1,024 elements | 940.1 | 620.7 | 1.51× faster |
| Column-major output: add | 16 × 8, int64, transposed | 491.1 | 324.2 | 1.51× faster |
| iterable | 1,024 elements | 125.2 | 82.6 | 1.52× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 872.5 | 570.5 | 1.53× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,784.8 | 2,473.6 | 1.53× faster |
| Output reuse: sin | 8 × 3, float64 | 544.5 | 355.8 | 1.53× faster |
| iterable | 3 elements | 127.6 | 83.2 | 1.53× faster |
| Output reuse: tan | 8 × 3, float64 | 548.9 | 357.8 | 1.53× faster |
| log | 1,024 elements | 6,092.4 | 3,948.2 | 1.54× faster |
| Output reuse: log | 512 × 3, float64 | 8,806.1 | 5,685.0 | 1.55× faster |
| integer add | 1,024 elements, int64 | 620.4 | 397.5 | 1.56× faster |
| Output reuse: remainder | 8 × 3, float64 | 779.1 | 498.6 | 1.56× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,154.5 | 10,975.5 | 1.56× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 841.9 | 535.2 | 1.57× faster |
| Output reuse: add | 512 × 3, float64 | 908.8 | 575.7 | 1.58× faster |
| Output reuse: subtract | 512 × 3, float64 | 914.7 | 577.7 | 1.58× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,289.0 | 2,072.9 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 390.3 | 245.5 | 1.59× faster |
| Output reuse: log | 8 × 3, float64 | 502.4 | 315.5 | 1.59× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,826.5 | 1,143.0 | 1.60× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,463.2 | 1,539.7 | 1.60× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,768.8 | 1,105.3 | 1.60× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 492.0 | 304.8 | 1.61× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 489.8 | 302.5 | 1.62× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 489.0 | 300.9 | 1.63× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 491.0 | 299.5 | 1.64× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,130.0 | 1,298.4 | 1.64× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,212.9 | 1,347.5 | 1.64× faster |
| zeros | 3 elements | 169.6 | 103.0 | 1.65× faster |
| Output reuse: negative | 512 × 3, float64 | 782.7 | 475.2 | 1.65× faster |
| add | 3 elements | 369.7 | 224.0 | 1.65× faster |
| Array method: min | 1,024 elements | 701.4 | 424.8 | 1.65× faster |
| less | 1,024 elements | 537.4 | 324.2 | 1.66× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,362.5 | 1,424.9 | 1.66× faster |
| Array method: astype | 1,024 elements | 771.4 | 465.2 | 1.66× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 494.2 | 298.0 | 1.66× faster |
| Output reuse: exp | 8 × 3, float64 | 500.6 | 301.3 | 1.66× faster |
| nvarray | 3 elements | 171.9 | 103.4 | 1.66× faster |
| empty | 3 elements | 168.8 | 101.4 | 1.66× faster |
| Output reuse: clip | 512 × 3, float64 | 2,419.4 | 1,450.2 | 1.67× faster |
| not equal | 1,024 elements | 537.7 | 322.0 | 1.67× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 493.1 | 294.7 | 1.67× faster |
| isinf | 1,024 elements | 592.0 | 353.5 | 1.67× faster |
| greater equal | 1,024 elements | 533.4 | 318.2 | 1.68× faster |
| Output reuse: trunc | 512 × 3, float64 | 768.2 | 457.3 | 1.68× faster |
| less equal | 1,024 elements | 540.0 | 320.6 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 802.7 | 473.4 | 1.70× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,490.9 | 2,047.4 | 1.71× faster |
| greater | 1,024 elements | 548.9 | 320.3 | 1.71× faster |
| ndim | 3 elements | 183.4 | 107.0 | 1.71× faster |
| concatenate | 1,024 elements | 1,088.4 | 634.6 | 1.72× faster |
| ndim | 1,024 elements | 183.6 | 106.8 | 1.72× faster |
| Arguments: empty like shape | 512 × 3, float64 | 419.7 | 243.8 | 1.72× faster |
| zeros | 1,024 elements | 319.4 | 185.3 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 2,774.0 | 1,605.3 | 1.73× faster |
| equal | 1,024 elements | 556.9 | 322.2 | 1.73× faster |
| Output reuse: signbit | 512 × 3, float64 | 595.3 | 344.2 | 1.73× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,196.0 | 1,269.0 | 1.73× faster |
| Output reuse: rint | 512 × 3, float64 | 738.5 | 423.8 | 1.74× faster |
| in-place floor divide | 1,024 elements | 1,998.0 | 1,146.5 | 1.74× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,291.0 | 1,888.0 | 1.74× faster |
| multiply | 3 elements | 369.9 | 212.0 | 1.74× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,197.8 | 686.2 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,568.0 | 898.0 | 1.75× faster |
| empty | 1,024 elements | 201.1 | 115.0 | 1.75× faster |
| empty like | 3 elements | 278.3 | 159.0 | 1.75× faster |
| random.rand | 1,024 elements | 6,240.0 | 3,562.1 | 1.75× faster |
| Output reuse: exp | 512 × 3, float64 | 8,648.4 | 4,928.4 | 1.75× faster |
| exp | 1,024 elements | 6,094.8 | 3,472.9 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 873.5 | 496.0 | 1.76× faster |
| array | 3 elements | 320.4 | 181.8 | 1.76× faster |
| size | 3 elements | 219.8 | 124.7 | 1.76× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,541.7 | 4,266.7 | 1.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 790.5 | 1.77× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,248.7 | 704.5 | 1.77× faster |
| size | 1,024 elements | 221.5 | 124.8 | 1.77× faster |
| Array method: max | 1,024 elements | 723.0 | 407.1 | 1.78× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,296.7 | 20,988.5 | 1.78× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,967.0 | 9,543.5 | 1.78× faster |
| fabs | 3 elements | 360.0 | 202.2 | 1.78× faster |
| trunc | 1,024 elements | 688.9 | 385.9 | 1.79× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,379.9 | 8,047.4 | 1.79× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 531.0 | 296.8 | 1.79× faster |
| subtract | 3 elements | 367.9 | 205.0 | 1.79× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 936.5 | 521.5 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,478.5 | 821.0 | 1.80× faster |
| Output reuse: arctan | 8 × 3, float64 | 509.8 | 282.1 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,640.0 | 907.0 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,659.5 | 912.0 | 1.82× faster |
| integer operator.subtract | 1,024 elements, int64 | 670.8 | 367.3 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,509.0 | 826.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,434.5 | 782.5 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,437.5 | 784.0 | 1.83× faster |
| column stack | 1,024 elements | 2,678.7 | 1,460.0 | 1.83× faster |
| Output reuse: isinf | 512 × 3, float64 | 674.5 | 367.2 | 1.84× faster |
| signbit | 1,024 elements | 540.5 | 293.6 | 1.84× faster |
| arcsinh | 3 elements | 402.1 | 218.4 | 1.84× faster |
| negative | 1,024 elements | 554.5 | 301.1 | 1.84× faster |
| sinh | 3 elements | 394.7 | 214.3 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 524.4 | 284.6 | 1.84× faster |
| frombuffer.writable | 1,024 elements | 242.2 | 131.3 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,404.5 | 761.0 | 1.85× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,567.0 | 848.5 | 1.85× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,067.5 | 577.2 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,397.0 | 751.2 | 1.86× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 24,980.8 | 13,431.5 | 1.86× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 940.1 | 505.0 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,549.8 | 2,442.3 | 1.86× faster |
| Output reuse: log2 | 8 × 3, float64 | 537.3 | 288.4 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,419.5 | 9,347.5 | 1.86× faster |
| Output reuse: isfinite | 512 × 3, float64 | 689.1 | 369.5 | 1.86× faster |
| integer operator.add | 1,024 elements, int64 | 685.7 | 367.0 | 1.87× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,259.5 | 674.0 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,438.0 | 769.0 | 1.87× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,204.5 | 1,178.5 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,440.5 | 769.5 | 1.87× faster |
| 3D vector addition | pre-existing rows | 400.0 | 213.5 | 1.87× faster |
| Arguments: fromiter count | 8 Python integers | 692.9 | 368.2 | 1.88× faster |
| Output reuse: log1p | 8 × 3, float64 | 564.9 | 300.1 | 1.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,174.8 | 13,358.7 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,727.0 | 915.5 | 1.89× faster |
| searchsorted | 1,024 elements | 13,650.2 | 7,210.3 | 1.89× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,163.0 | 1,141.5 | 1.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,586.7 | 13,497.7 | 1.90× faster |
| Output reuse: greater | 512 × 3, float64 | 766.7 | 404.0 | 1.90× faster |
| 2D vector addition | pre-existing rows | 399.4 | 210.2 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 773.0 | 406.6 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,493.5 | 784.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,554.5 | 816.0 | 1.91× faster |
| frombuffer.writable | 3 elements | 248.6 | 130.1 | 1.91× faster |
| nvarray | 1,024 elements | 329.2 | 172.2 | 1.91× faster |
| Output reuse: degrees | 8 × 3, float64 | 397.8 | 207.2 | 1.92× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.1 | 405.6 | 1.92× faster |
| Array method: all | 1,024 elements | 1,332.2 | 692.4 | 1.92× faster |
| Output reuse: divide | 8 × 3, float64 | 598.5 | 310.9 | 1.93× faster |
| logical xor | 3 elements | 370.5 | 192.2 | 1.93× faster |
| integer less | 1,024 elements, int64 | 651.5 | 337.2 | 1.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,403.0 | 725.0 | 1.94× faster |
| log10 | 3 elements | 382.6 | 197.7 | 1.94× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,530.0 | 790.5 | 1.94× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,854.0 | 1,989.0 | 1.94× faster |
| expm1 | 3 elements | 375.8 | 193.5 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,358.5 | 699.0 | 1.94× faster |
| integer less equal | 1,024 elements, int64 | 654.3 | 336.6 | 1.94× faster |
| abs | 1,024 elements | 584.1 | 300.3 | 1.95× faster |
| Output reuse: expm1 | 8 × 3, float64 | 548.1 | 281.1 | 1.95× faster |
| log1p | 3 elements | 379.6 | 194.6 | 1.95× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,270.6 | 1,163.8 | 1.95× faster |
| integer greater | 1,024 elements, int64 | 651.9 | 334.0 | 1.95× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,498.5 | 767.5 | 1.95× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,892.0 | 1,992.0 | 1.95× faster |
| integer greater equal | 1,024 elements, int64 | 655.0 | 335.2 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 284.8 | 145.3 | 1.96× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,362.2 | 693.9 | 1.96× faster |
| absolute | 1,024 elements | 592.0 | 301.0 | 1.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,324.0 | 673.0 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,205.5 | 1,628.5 | 1.97× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 850.2 | 431.0 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,788.5 | 906.5 | 1.97× faster |
| cumprod | 1,024 elements | 5,150.9 | 2,605.4 | 1.98× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 395.5 | 200.0 | 1.98× faster |
| log | 3 elements | 372.0 | 188.0 | 1.98× faster |
| Arguments: tobytes order | 512 × 3, float64 | 926.2 | 467.4 | 1.98× faster |
| rint | 1,024 elements | 669.4 | 337.8 | 1.98× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,526.0 | 770.0 | 1.98× faster |
| fromiter | 3 elements | 580.3 | 292.8 | 1.98× faster |
| Output reuse: concatenate | 8 × 3, float64 | 765.8 | 386.3 | 1.98× faster |
| integer add | 3 elements, int64 | 363.8 | 183.4 | 1.98× faster |
| log2 | 3 elements | 378.6 | 190.7 | 1.99× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 34,739.9 | 17,495.3 | 1.99× faster |
| arctan | 3 elements | 374.9 | 188.4 | 1.99× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,101.5 | 2,057.0 | 1.99× faster |
| sin out | 8 elements | 430.8 | 216.0 | 1.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 400.0 | 200.5 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,105.5 | 2,056.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,108.5 | 1,556.5 | 2.00× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,147.2 | 18,591.1 | 2.00× faster |
| logical or | 3 elements | 378.1 | 189.1 | 2.00× faster |
| arcsin | 3 elements | 373.7 | 186.8 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,605.0 | 801.5 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,067.5 | 533.0 | 2.00× faster |
| integer multiply | 3 elements, int64 | 364.1 | 181.7 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,950.0 | 972.0 | 2.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,086.5 | 1,536.0 | 2.01× faster |
| exp | 3 elements | 374.2 | 186.2 | 2.01× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.1 | 198.5 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,192.5 | 591.5 | 2.02× faster |
| Output reuse: square | 512 × 3, float64 | 754.7 | 374.3 | 2.02× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,598.2 | 4,257.3 | 2.02× faster |
| multiply | 1,024 elements | 713.6 | 353.3 | 2.02× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 401.0 | 198.5 | 2.02× faster |
| Output reuse: add | 8 × 3, float64 | 610.5 | 302.2 | 2.02× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 976.0 | 483.0 | 2.02× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 444.7 | 219.0 | 2.03× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,093.0 | 538.0 | 2.03× faster |
| Output reuse: radians | 8 × 3, float64 | 400.9 | 197.1 | 2.03× faster |
| operator.divmod | 3 elements | 990.6 | 486.9 | 2.03× faster |
| fmin | 1,024 elements | 771.5 | 379.1 | 2.04× faster |
| deg2rad | 3 elements | 327.8 | 161.0 | 2.04× faster |
| integer operator.greater | 1,024 elements, int64 | 676.2 | 331.7 | 2.04× faster |
| radians | 3 elements | 328.9 | 161.2 | 2.04× faster |
| Output reuse: subtract | 8 × 3, float64 | 609.2 | 298.4 | 2.04× faster |
| arctan2 | 3 elements | 402.9 | 197.3 | 2.04× faster |
| 3D vector subtraction | pre-existing rows | 396.7 | 194.2 | 2.04× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,816.5 | 888.0 | 2.05× faster |
| Output reuse: multiply | 8 × 3, float64 | 607.7 | 296.7 | 2.05× faster |
| Output reuse: log10 | 8 × 3, float64 | 595.1 | 290.4 | 2.05× faster |
| integer operator.less | 1,024 elements, int64 | 675.9 | 329.7 | 2.05× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 999.5 | 487.5 | 2.05× faster |
| integer mod | 3 elements, int64 | 383.3 | 186.8 | 2.05× faster |
| integer remainder | 3 elements, int64 | 384.1 | 186.8 | 2.06× faster |
| 2D vector subtraction | pre-existing rows | 396.4 | 192.4 | 2.06× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,357.4 | 657.5 | 2.06× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 922.0 | 446.5 | 2.06× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 403.5 | 195.0 | 2.07× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 396.5 | 191.5 | 2.07× faster |
| Array method: copy | 3 elements | 244.2 | 117.9 | 2.07× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 514.1 | 247.8 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 384.5 | 185.1 | 2.08× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,333.1 | 641.7 | 2.08× faster |
| integer equal | 1,024 elements, int64 | 577.6 | 277.9 | 2.08× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,246.0 | 29,936.9 | 2.08× faster |
| integer subtract | 3 elements, int64 | 362.6 | 174.3 | 2.08× faster |
| integer operator.less equal | 1,024 elements, int64 | 679.6 | 326.3 | 2.08× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,118.6 | 29,821.3 | 2.08× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,036.5 | 497.5 | 2.08× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 446.2 | 214.0 | 2.09× faster |
| Array method: flatten | 3 elements | 249.0 | 119.2 | 2.09× faster |
| integer operator.greater equal | 1,024 elements, int64 | 686.5 | 328.6 | 2.09× faster |
| integer divmod | 3 elements, int64 | 935.9 | 447.1 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,806.5 | 1,339.5 | 2.10× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 100,686.6 | 48,042.4 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,178.5 | 560.5 | 2.10× faster |
| Output reuse: not equal | 512 × 3, float64 | 765.2 | 363.9 | 2.10× faster |
| Output reuse: equal | 512 × 3, float64 | 770.8 | 366.5 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,174.0 | 4,353.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,070.5 | 4,302.5 | 2.11× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,196.0 | 567.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,645.0 | 1,725.5 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,232.0 | 583.0 | 2.11× faster |
| Output reuse: less equal | 512 × 3, float64 | 765.0 | 361.9 | 2.11× faster |
| frombuffer | 3 elements | 251.0 | 118.7 | 2.11× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 920.5 | 435.0 | 2.12× faster |
| Output reuse: less | 512 × 3, float64 | 766.9 | 360.8 | 2.13× faster |
| frombuffer | 1,024 elements | 251.3 | 118.2 | 2.13× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,310.0 | 1,556.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,788.0 | 840.0 | 2.13× faster |
| rint | 3 elements | 357.9 | 168.1 | 2.13× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 391.0 | 183.5 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,075.0 | 1,442.0 | 2.13× faster |
| degrees | 3 elements | 328.0 | 153.7 | 2.13× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,004.5 | 470.5 | 2.13× faster |
| where(condition): 1d | 8 elements | 373.0 | 174.7 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,196.5 | 560.0 | 2.14× faster |
| fmax | 1,024 elements | 834.5 | 390.1 | 2.14× faster |
| rad2deg | 3 elements | 328.8 | 153.7 | 2.14× faster |
| right shift | 3 elements | 363.2 | 169.7 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,224.5 | 571.5 | 2.14× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 541.2 | 252.5 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,279.5 | 1,526.5 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,301.5 | 1,535.5 | 2.15× faster |
| empty like | 1,024 elements | 337.9 | 157.0 | 2.15× faster |
| pow | 1,024 elements | 16,709.2 | 7,760.8 | 2.15× faster |
| power | 1,024 elements | 16,700.0 | 7,752.3 | 2.15× faster |
| Arguments: transpose axes | 8 × 3, float64 | 469.3 | 217.8 | 2.15× faster |
| Array method: copy | 1,024 elements | 418.9 | 194.4 | 2.15× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,318.5 | 611.0 | 2.16× faster |
| Arguments: transpose axes | 512 × 3, float64 | 470.4 | 217.5 | 2.16× faster |
| integer maximum | 1,024 elements, int64 | 784.9 | 362.5 | 2.17× faster |
| Arguments: bincount weights | 8 elements | 498.7 | 230.3 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,306.0 | 1,526.5 | 2.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.5 | 508.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,158.5 | 1,917.5 | 2.17× faster |
| Array method: astype | 3 elements | 313.4 | 144.2 | 2.17× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,048.0 | 23,012.5 | 2.17× faster |
| signbit | 3 elements | 361.9 | 166.3 | 2.18× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,292.5 | 593.5 | 2.18× faster |
| concatenate | 3 elements | 582.5 | 267.2 | 2.18× faster |
| floor divide | 1,024 elements | 8,962.1 | 4,111.0 | 2.18× faster |
| fmin.different | 1,024 elements | 716.8 | 328.7 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,717.5 | 1,704.5 | 2.18× faster |
| integer multiply | 1,024 elements, int64 | 736.3 | 337.5 | 2.18× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,365.3 | 2,459.2 | 2.18× faster |
| left shift | 3 elements | 369.9 | 169.4 | 2.18× faster |
| operator.xor | 1,024 elements | 670.3 | 306.6 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,740.5 | 1,710.0 | 2.19× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 553.5 | 2.19× faster |
| integer not equal | 1,024 elements, int64 | 605.4 | 276.2 | 2.19× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.9 | 172.9 | 2.20× faster |
| integer power | 3 elements, int64 | 363.6 | 165.3 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,401.0 | 636.5 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.5 | 553.0 | 2.20× faster |
| Output reuse: invert | 512 × 3, int64 | 710.4 | 322.0 | 2.21× faster |
| floor | 3 elements | 338.7 | 153.5 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,181.0 | 1,894.0 | 2.21× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,279.5 | 579.5 | 2.21× faster |
| integer pow | 3 elements, int64 | 364.8 | 165.2 | 2.21× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 404.5 | 183.0 | 2.21× faster |
| arcsinh | 1,024 elements | 17,025.7 | 7,700.7 | 2.21× faster |
| bitwise xor | 3 elements | 364.4 | 164.8 | 2.21× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,493.5 | 675.0 | 2.21× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,201.0 | 542.5 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,799.5 | 1,713.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,455.5 | 8,318.5 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,356.0 | 608.5 | 2.23× faster |
| interp.periodic | 1,024 elements | 38,128.6 | 17,106.8 | 2.23× faster |
| bitwise or | 3 elements | 367.7 | 164.9 | 2.23× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 961.5 | 431.0 | 2.23× faster |
| bitwise and | 3 elements | 367.0 | 164.5 | 2.23× faster |
| Output reuse: vecdot | 8 × 3, float64 | 890.0 | 398.5 | 2.23× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,234.0 | 552.5 | 2.23× faster |
| Output reuse: isnan | 512 × 3, float64 | 627.5 | 280.8 | 2.23× faster |
| Array method: flatten | 1,024 elements | 427.1 | 191.1 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,387.5 | 22,504.0 | 2.24× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,229.5 | 549.0 | 2.24× faster |
| copy | 3 elements | 428.6 | 191.2 | 2.24× faster |
| sqrt out | 8 elements | 370.2 | 164.8 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 884.0 | 393.5 | 2.25× faster |
| isnan | 3 elements | 376.1 | 167.0 | 2.25× faster |
| ceil | 3 elements | 338.6 | 150.2 | 2.25× faster |
| square | 1,024 elements | 670.1 | 296.9 | 2.26× faster |
| Arguments: take clip | 512 × 3, float64 | 2,443.0 | 1,082.3 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 795.0 | 352.0 | 2.26× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,338.5 | 592.5 | 2.26× faster |
| bitwise xor | 1,024 elements | 672.5 | 297.4 | 2.26× faster |
| integer operator.remainder | 3 elements, int64 | 406.4 | 179.7 | 2.26× faster |
| Array protocol: pickle | 3 int64 elements | 4,052.7 | 1,790.8 | 2.26× faster |
| Arguments: interp period | 512 elements | 16,659.9 | 7,359.3 | 2.26× faster |
| integer absolute | 1,024 elements, int64 | 595.4 | 263.0 | 2.26× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,094.5 | 483.4 | 2.26× faster |
| hypot | 3 elements | 376.3 | 166.0 | 2.27× faster |
| argmax | 1,024 elements | 1,182.9 | 521.3 | 2.27× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 32,112.9 | 14,148.9 | 2.27× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,299.5 | 572.5 | 2.27× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 32,203.5 | 14,164.5 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,899.0 | 8,307.0 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 833.5 | 366.0 | 2.28× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.5 | 552.5 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,841.0 | 807.0 | 2.28× faster |
| integer operator.equal | 1,024 elements, int64 | 608.7 | 266.8 | 2.28× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,212.6 | 1,406.0 | 2.28× faster |
| isfinite | 3 elements | 378.0 | 165.4 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,385.0 | 606.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,924.0 | 7,838.5 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 882.5 | 385.5 | 2.29× faster |
| integer minimum | 1,024 elements, int64 | 781.8 | 340.7 | 2.29× faster |
| integer abs | 1,024 elements, int64 | 605.4 | 263.2 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,204.0 | 1,826.5 | 2.30× faster |
| isinf | 3 elements | 376.8 | 163.6 | 2.30× faster |
| bitwise and | 1,024 elements | 685.0 | 297.4 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,512.5 | 1,957.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,122.0 | 8,282.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,037.5 | 1,748.5 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,318.5 | 1,869.0 | 2.31× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,288.5 | 557.5 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 869.0 | 375.5 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,557.5 | 1,968.0 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 822.5 | 355.0 | 2.32× faster |
| Output reuse: logical not | 8 × 3, float64 | 412.9 | 178.2 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,107.0 | 1,339.5 | 2.32× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,299.0 | 560.0 | 2.32× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 939.1 | 404.6 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,259.5 | 542.5 | 2.32× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 988.3 | 425.6 | 2.32× faster |
| integer operator.multiply | 3 elements, int64 | 392.5 | 169.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,193.0 | 7,833.0 | 2.32× faster |
| reshape | 1,024 elements | 638.2 | 274.7 | 2.32× faster |
| integer equal | 3 elements, int64 | 365.6 | 157.3 | 2.32× faster |
| isnan | 1,024 elements | 571.6 | 245.7 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,074.5 | 1,749.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,180.0 | 7,800.5 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,245.5 | 534.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,026.0 | 8,157.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,330.0 | 7,424.5 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,493.0 | 7,917.5 | 2.34× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,293.0 | 553.5 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 654.5 | 280.0 | 2.34× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,349.5 | 1,431.5 | 2.34× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 704.2 | 300.8 | 2.34× faster |
| integer less equal | 3 elements, int64 | 365.7 | 156.1 | 2.34× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,066.5 | 455.0 | 2.34× faster |
| integer not equal | 3 elements, int64 | 364.8 | 155.6 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,529.7 | 11,310.3 | 2.35× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,301.0 | 554.5 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,854.5 | 10,589.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.5 | 341.0 | 2.35× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,710.5 | 728.5 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,125.0 | 1,756.5 | 2.35× faster |
| random.uniform | 1,024 elements | 8,677.5 | 3,692.8 | 2.35× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,072.0 | 456.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 810.0 | 344.5 | 2.35× faster |
| cos | 3 elements | 342.0 | 145.3 | 2.35× faster |
| tan | 3 elements | 341.7 | 145.1 | 2.35× faster |
| integer greater equal | 3 elements, int64 | 366.5 | 155.6 | 2.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,828.0 | 1,200.5 | 2.36× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,267.5 | 538.0 | 2.36× faster |
| integer less | 3 elements, int64 | 366.0 | 155.0 | 2.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,241.0 | 525.5 | 2.36× faster |
| integer greater | 3 elements, int64 | 368.3 | 155.9 | 2.36× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,773.2 | 750.4 | 2.36× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,319.5 | 557.5 | 2.37× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,477.0 | 1,890.5 | 2.37× faster |
| trunc | 3 elements | 373.0 | 157.2 | 2.37× faster |
| 3D vector component-wise division | pre-existing rows | 386.4 | 162.8 | 2.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,799.0 | 1,599.5 | 2.38× faster |
| integer operator.not equal | 1,024 elements, int64 | 633.4 | 266.5 | 2.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,331.0 | 560.0 | 2.38× faster |
| transpose | 16 × 64 | 363.5 | 152.9 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,284.0 | 540.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,834.0 | 2,032.5 | 2.38× faster |
| copysign | 3 elements | 394.2 | 165.7 | 2.38× faster |
| integer operator.add | 3 elements, int64 | 405.3 | 170.3 | 2.38× faster |
| logical and | 3 elements | 373.3 | 156.7 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 878.0 | 368.0 | 2.39× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,285.0 | 538.0 | 2.39× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,397.0 | 1,003.4 | 2.39× faster |
| operator.right shift | 3 elements | 394.3 | 165.0 | 2.39× faster |
| sin | 3 elements | 341.7 | 142.9 | 2.39× faster |
| operator.floordiv | 3 elements | 414.8 | 173.4 | 2.39× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,930.5 | 1,642.5 | 2.39× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 590.3 | 246.5 | 2.39× faster |
| atleast 1d | 1,024 elements | 245.5 | 102.5 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,596.5 | 7,758.0 | 2.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,931.5 | 1,640.0 | 2.40× faster |
| Output reuse: signbit | 8 × 3, float64 | 378.3 | 157.8 | 2.40× faster |
| integer operator.subtract | 3 elements, int64 | 390.5 | 162.8 | 2.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,584.5 | 660.5 | 2.40× faster |
| bitwise or | 1,024 elements | 689.3 | 287.3 | 2.40× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,069.5 | 1,279.0 | 2.40× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,094.5 | 455.4 | 2.40× faster |
| Output reuse: floor | 8 × 3, float64 | 386.3 | 160.7 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,244.5 | 517.5 | 2.40× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,412.4 | 587.2 | 2.41× faster |
| Output reuse: sign | 8 × 3, float64 | 404.9 | 168.3 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,002.0 | 416.0 | 2.41× faster |
| atleast 1d | 3 elements | 245.5 | 101.8 | 2.41× faster |
| not equal | 3 elements | 377.0 | 156.3 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,393.0 | 7,619.5 | 2.41× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 911.3 | 377.5 | 2.41× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,965.2 | 813.2 | 2.42× faster |
| greater | 3 elements | 379.2 | 156.9 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,269.0 | 525.0 | 2.42× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,053.7 | 435.9 | 2.42× faster |
| transpose | 1 × 3 | 364.0 | 150.4 | 2.42× faster |
| 2D vector component-wise division | pre-existing rows | 385.8 | 159.4 | 2.42× faster |
| less equal | 3 elements | 377.9 | 156.1 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,877.5 | 2,013.5 | 2.42× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,923.5 | 1,617.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,330.5 | 548.0 | 2.43× faster |
| greater equal | 3 elements | 378.6 | 155.9 | 2.43× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,957.5 | 806.0 | 2.43× faster |
| less | 3 elements | 379.1 | 156.0 | 2.43× faster |
| bitwise not | 3 elements | 333.5 | 137.2 | 2.43× faster |
| invert | 3 elements | 333.6 | 137.2 | 2.43× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,987.5 | 7,397.0 | 2.43× faster |
| Output reuse: sqrt | 8 × 3, float64 | 377.8 | 155.3 | 2.43× faster |
| arccos | 3 elements | 337.7 | 138.8 | 2.43× faster |
| equal | 3 elements | 383.2 | 157.5 | 2.43× faster |
| bitwise invert | 3 elements | 334.2 | 137.3 | 2.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,283.0 | 525.5 | 2.44× faster |
| divmod | 3 elements | 931.2 | 381.4 | 2.44× faster |
| Arguments: tobytes order | 8 × 3, float64 | 379.4 | 155.3 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,245.0 | 1,328.0 | 2.44× faster |
| shape | 1,024 elements | 203.8 | 83.4 | 2.44× faster |
| Output reuse: rint | 8 × 3, float64 | 374.0 | 153.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,882.5 | 769.5 | 2.45× faster |
| atleast 2d | 1,024 elements | 471.3 | 192.4 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,048.0 | 7,367.0 | 2.45× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,451.8 | 1,000.4 | 2.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,203.0 | 1,306.5 | 2.45× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,143.7 | 3,729.7 | 2.45× faster |
| Output reuse: isnan | 8 × 3, float64 | 392.9 | 160.2 | 2.45× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,275.0 | 519.5 | 2.45× faster |
| Output reuse: ceil | 8 × 3, float64 | 386.2 | 156.9 | 2.46× faster |
| copysign | 1,024 elements | 1,289.4 | 523.7 | 2.46× faster |
| integer operator.power | 3 elements, int64 | 386.4 | 156.7 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,253.5 | 7,398.5 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,799.0 | 10,435.5 | 2.47× faster |
| atleast 2d | 3 elements | 476.1 | 192.5 | 2.47× faster |
| maximum | 1,024 elements | 668.6 | 270.3 | 2.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 379.5 | 153.4 | 2.47× faster |
| integer abs | 3 elements, int64 | 330.8 | 133.7 | 2.47× faster |
| unique: return counts | 512 elements | 12,165.6 | 4,915.9 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,908.5 | 1,982.0 | 2.48× faster |
| fmax | 3 elements | 427.1 | 172.3 | 2.48× faster |
| integer absolute | 3 elements, int64 | 330.5 | 133.3 | 2.48× faster |
| isscalar | 3 elements | 672.7 | 271.2 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,194.5 | 481.5 | 2.48× faster |
| isscalar | 1,024 elements | 672.3 | 271.0 | 2.48× faster |
| logical and | 1,024 elements | 1,592.0 | 641.5 | 2.48× faster |
| operator.left shift | 3 elements | 400.2 | 161.1 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 872.5 | 351.0 | 2.49× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 705.9 | 283.5 | 2.49× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,735.4 | 1,494.2 | 2.50× faster |
| result type | 3 elements | 183.2 | 73.2 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,041.0 | 415.5 | 2.51× faster |
| squared distance | 1,024 elements | 1,637.3 | 653.5 | 2.51× faster |
| diagonal | 1 × 3 | 601.8 | 240.1 | 2.51× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,364.5 | 2,140.0 | 2.51× faster |
| minimum | 1,024 elements | 670.8 | 267.4 | 2.51× faster |
| result type | 1,024 elements | 183.2 | 73.0 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,395.5 | 556.0 | 2.51× faster |
| Output reuse: invert | 8 × 3, int64 | 378.6 | 150.8 | 2.51× faster |
| Output reuse: sign | 512 × 3, float64 | 1,615.2 | 642.7 | 2.51× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,006.0 | 8,355.5 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,129.5 | 9,993.0 | 2.51× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,303.0 | 2,107.0 | 2.52× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 822.7 | 326.8 | 2.52× faster |
| integer operator.multiply | 1,024 elements, int64 | 764.3 | 303.6 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,347.5 | 534.5 | 2.52× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,958.0 | 6,725.5 | 2.52× faster |
| integer operator.absolute | 1,024 elements, int64 | 638.3 | 253.1 | 2.52× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,009.5 | 6,743.5 | 2.52× faster |
| operator.xor | 3 elements | 396.7 | 157.2 | 2.52× faster |
| arctan | 1,024 elements | 6,241.1 | 2,472.8 | 2.52× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,194.0 | 1,265.5 | 2.52× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 697.2 | 276.1 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,374.0 | 6,880.0 | 2.53× faster |
| frombuffer.offset | 3 elements | 470.9 | 186.4 | 2.53× faster |
| Output reuse: abs | 8 × 3, float64 | 388.8 | 153.9 | 2.53× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,063.0 | 420.5 | 2.53× faster |
| pow | 3 elements | 413.6 | 163.5 | 2.53× faster |
| Output reuse: negative | 8 × 3, float64 | 390.1 | 154.2 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,598.5 | 10,116.0 | 2.53× faster |
| diagonal | 32 × 32 | 607.8 | 240.0 | 2.53× faster |
| power | 3 elements | 414.1 | 163.5 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,286.0 | 507.5 | 2.53× faster |
| integer minimum | 3 elements, int64 | 371.6 | 146.6 | 2.53× faster |
| arcsin | 1,024 elements | 6,250.7 | 2,465.7 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,453.5 | 7,272.0 | 2.54× faster |
| Output reuse: hypot | 8 × 3, float64 | 773.9 | 304.9 | 2.54× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,034.5 | 407.5 | 2.54× faster |
| bincount | 3 elements | 383.2 | 150.7 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,752.5 | 1,475.5 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.5 | 413.0 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,355.5 | 532.0 | 2.55× faster |
| log1p | 1,024 elements | 8,396.5 | 3,295.3 | 2.55× faster |
| integer maximum | 3 elements, int64 | 373.6 | 146.6 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,690.0 | 10,078.0 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,170.5 | 1,242.5 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 851.0 | 333.5 | 2.55× faster |
| where(condition): 2d | 8 × 2 | 667.3 | 261.5 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 829.5 | 325.0 | 2.55× faster |
| where | 1,024 elements | 1,678.2 | 657.2 | 2.55× faster |
| sign | 3 elements | 341.5 | 133.7 | 2.55× faster |
| random.randint | 1,024 elements | 11,411.5 | 4,466.8 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,082.0 | 1,988.5 | 2.56× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,615.7 | 8,836.6 | 2.56× faster |
| fmin | 3 elements | 427.5 | 167.0 | 2.56× faster |
| frombuffer.offset | 1,024 elements | 479.3 | 187.1 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,455.6 | 568.1 | 2.56× faster |
| integer operator.bitwise and | 3 elements, int64 | 397.8 | 155.2 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,100.0 | 5,109.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,231.0 | 1,260.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,434.0 | 9,918.0 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,344.0 | 524.0 | 2.56× faster |
| in-place floor divide | 3 elements | 891.5 | 347.5 | 2.57× faster |
| Output reuse: isfinite | 8 × 3, float64 | 403.6 | 157.2 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,148.0 | 1,226.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,211.0 | 9,039.0 | 2.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.5 | 417.5 | 2.57× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,312.5 | 2,065.5 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 659.0 | 256.0 | 2.57× faster |
| integer negative | 3 elements, int64 | 353.1 | 137.1 | 2.58× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,129.8 | 826.9 | 2.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,049.5 | 1,960.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,220.0 | 473.5 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,457.5 | 2,116.5 | 2.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,772.0 | 6,494.5 | 2.58× faster |
| column stack | 3 elements | 1,590.8 | 615.9 | 2.58× faster |
| integer operator.bitwise or | 3 elements, int64 | 398.9 | 154.4 | 2.58× faster |
| maximum | 3 elements | 380.7 | 147.3 | 2.58× faster |
| shape | 3 elements | 214.8 | 83.1 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,366.5 | 6,714.5 | 2.59× faster |
| minimum | 3 elements | 381.1 | 147.2 | 2.59× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.5 | 412.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,162.5 | 1,219.5 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,903.5 | 1,504.5 | 2.59× faster |
| nonzero | 3 elements | 540.3 | 208.2 | 2.60× faster |
| round.decimals | 3 elements | 2,278.5 | 877.9 | 2.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,739.5 | 6,447.5 | 2.60× faster |
| true divide | 3 elements | 357.5 | 137.6 | 2.60× faster |
| Output reuse: positive | 8 × 3, float64 | 387.3 | 148.9 | 2.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,324.5 | 509.0 | 2.60× faster |
| flip | 3 elements | 410.8 | 157.8 | 2.60× faster |
| divide | 3 elements | 357.3 | 137.2 | 2.60× faster |
| flip | 1,024 elements | 411.8 | 158.1 | 2.60× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,020.0 | 6,915.0 | 2.61× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,013.5 | 3,458.5 | 2.61× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 652.5 | 250.0 | 2.61× faster |
| reshape | 3 elements | 662.9 | 253.7 | 2.61× faster |
| matmul | 1,024 elements | 863.5 | 330.2 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,122.5 | 1,194.0 | 2.62× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,668.7 | 1,019.9 | 2.62× faster |
| integer divide | 3 elements, int64 | 804.0 | 306.8 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,216.0 | 464.0 | 2.62× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,697.5 | 7,124.5 | 2.62× faster |
| unravel index | 3 elements | 818.7 | 311.9 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,763.0 | 9,432.5 | 2.63× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,345.5 | 512.5 | 2.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,272.0 | 484.5 | 2.63× faster |
| vstack | 1,024 elements | 2,437.7 | 928.1 | 2.63× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,356.0 | 516.0 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,661.0 | 9,379.5 | 2.63× faster |
| interp.unordered | 3 elements | 813.7 | 309.2 | 2.63× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.5 | 409.0 | 2.63× faster |
| log2 | 1,024 elements | 7,479.4 | 2,839.5 | 2.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,992.5 | 1,894.5 | 2.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 417.0 | 2.64× faster |
| dot | 1,024 elements | 614.5 | 233.0 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,036.5 | 393.0 | 2.64× faster |
| in-place right shift | 1,024 elements | 1,321.5 | 501.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,274.5 | 483.0 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,063.5 | 403.0 | 2.64× faster |
| add | 1,024 elements | 680.3 | 257.7 | 2.64× faster |
| invert | 1,024 elements | 537.1 | 203.3 | 2.64× faster |
| sort | 3 elements, non-monotonic | 804.2 | 304.3 | 2.64× faster |
| around.decimals | 3 elements | 2,260.5 | 854.4 | 2.65× faster |
| logical xor | 1,024 elements | 1,599.9 | 604.6 | 2.65× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 701.0 | 264.9 | 2.65× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,316.0 | 497.0 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.5 | 396.5 | 2.65× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 658.5 | 248.5 | 2.65× faster |
| squeeze | 1 × 3 | 278.9 | 105.2 | 2.65× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,427.0 | 2,045.5 | 2.65× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.5 | 408.0 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,454.5 | 2,055.5 | 2.65× faster |
| integer true divide | 3 elements, int64 | 814.2 | 306.8 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,954.5 | 1,489.5 | 2.65× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,264.6 | 3,488.5 | 2.66× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,090.5 | 1,916.0 | 2.66× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,076.2 | 1,157.1 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,334.0 | 1,252.5 | 2.66× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,332.0 | 9,511.5 | 2.66× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,527.0 | 6,956.0 | 2.66× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,926.5 | 9,350.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,337.0 | 500.5 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,184.0 | 443.0 | 2.67× faster |
| Output reuse: fabs | 8 × 3, float64 | 397.7 | 148.4 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,426.5 | 1,278.0 | 2.68× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,783.5 | 1,410.5 | 2.68× faster |
| abs | 3 elements | 342.7 | 127.7 | 2.68× faster |
| bitwise invert | 1,024 elements | 548.6 | 204.4 | 2.68× faster |
| integer operator.less equal | 3 elements, int64 | 394.1 | 146.8 | 2.68× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,021.0 | 7,084.5 | 2.68× faster |
| sqrt | 3 elements | 327.3 | 121.9 | 2.68× faster |
| integer operator.not equal | 3 elements, int64 | 394.5 | 146.9 | 2.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,209.0 | 449.5 | 2.69× faster |
| integer operator.equal | 3 elements, int64 | 394.2 | 146.5 | 2.69× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 703.9 | 261.5 | 2.69× faster |
| Output reuse: isinf | 8 × 3, float64 | 409.7 | 152.2 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,717.5 | 1,381.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,047.0 | 8,928.0 | 2.69× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,196.0 | 444.0 | 2.69× faster |
| integer operator.less | 3 elements, int64 | 394.1 | 146.3 | 2.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,253.0 | 465.0 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,290.5 | 478.5 | 2.70× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 407.0 | 2.70× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,391.0 | 515.0 | 2.70× faster |
| integer operator.greater | 3 elements, int64 | 395.2 | 146.3 | 2.70× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 674.5 | 249.5 | 2.70× faster |
| integer operator.greater equal | 3 elements, int64 | 395.8 | 146.3 | 2.71× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,378.0 | 509.0 | 2.71× faster |
| bitwise not | 1,024 elements | 552.7 | 204.1 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,905.5 | 8,456.5 | 2.71× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,468.9 | 542.0 | 2.71× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,796.5 | 1,399.0 | 2.71× faster |
| integer positive | 3 elements, int64 | 332.1 | 122.3 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,434.0 | 1,264.5 | 2.72× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 705.0 | 259.5 | 2.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,789.0 | 1,394.5 | 2.72× faster |
| 3D vector absolute value | pre-existing rows | 343.5 | 126.4 | 2.72× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,356.0 | 2,338.5 | 2.72× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 702.0 | 258.0 | 2.72× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,908.8 | 4,008.7 | 2.72× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,268.6 | 466.1 | 2.72× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,225.5 | 450.0 | 2.72× faster |
| positive | 3 elements | 334.8 | 122.8 | 2.73× faster |
| 2D vector absolute value | pre-existing rows | 343.0 | 125.8 | 2.73× faster |
| absolute | 3 elements | 343.0 | 125.8 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,503.0 | 1,284.5 | 2.73× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,324.5 | 485.5 | 2.73× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 682.5 | 250.0 | 2.73× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,759.9 | 1,377.0 | 2.73× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,325.5 | 485.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,404.0 | 2,340.0 | 2.74× faster |
| arange | 3 elements | 355.4 | 129.7 | 2.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,552.5 | 2,024.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,510.5 | 8,567.0 | 2.74× faster |
| arccos | 1,024 elements | 6,314.1 | 2,300.7 | 2.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,552.5 | 2,023.0 | 2.74× faster |
| count nonzero | 3 elements | 270.0 | 98.3 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,539.0 | 8,563.5 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,675.0 | 1,700.0 | 2.75× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,867.6 | 4,676.3 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,620.0 | 1,678.0 | 2.75× faster |
| copy | 1,024 elements | 711.9 | 258.4 | 2.76× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,377.7 | 16,454.8 | 2.76× faster |
| floor divide | 3 elements | 391.7 | 142.0 | 2.76× faster |
| negative | 3 elements | 343.9 | 124.6 | 2.76× faster |
| left shift | 1,024 elements | 683.0 | 247.3 | 2.76× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,645.0 | 1,319.0 | 2.76× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,323.1 | 13,499.6 | 2.76× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,110.5 | 1,848.3 | 2.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,512.5 | 1,269.5 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,415.5 | 1,234.0 | 2.77× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,170.4 | 422.8 | 2.77× faster |
| squared length | 1,024 elements | 633.9 | 228.8 | 2.77× faster |
| fliplr | 1,024 elements | 346.9 | 125.0 | 2.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,076.5 | 387.5 | 2.78× faster |
| interp | 3 elements | 845.7 | 304.0 | 2.78× faster |
| nanmax | 1,024 elements, finite/NaN | 2,853.2 | 1,025.1 | 2.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.5 | 1,615.0 | 2.79× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 416.1 | 149.3 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,387.0 | 1,215.0 | 2.79× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 702.5 | 252.0 | 2.79× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,022.0 | 6,823.5 | 2.79× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,065.0 | 382.0 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,365.0 | 489.5 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,594.0 | 1,646.5 | 2.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,849.0 | 1,377.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,433.5 | 2,300.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,063.5 | 1,808.0 | 2.80× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,925.9 | 2,471.2 | 2.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,748.5 | 1,337.0 | 2.80× faster |
| integer operator.invert | 3 elements, int64 | 353.6 | 126.0 | 2.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,198.0 | 4,702.5 | 2.81× faster |
| right shift | 1,024 elements | 779.5 | 277.5 | 2.81× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,946.5 | 692.5 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,254.5 | 446.0 | 2.81× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 691.4 | 245.8 | 2.81× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,026.9 | 364.9 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,814.0 | 8,456.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,219.5 | 1,497.5 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,316.0 | 467.0 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,548.0 | 1,612.5 | 2.82× faster |
| array equiv | 1,024 elements | 1,863.5 | 660.5 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,531.0 | 1,251.5 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,318.5 | 466.5 | 2.83× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,217.3 | 784.3 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,332.5 | 1,532.0 | 2.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,838.0 | 1,003.5 | 2.83× faster |
| arange | 1,024 elements | 655.4 | 231.7 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,325.5 | 1,529.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,374.0 | 1,546.0 | 2.83× faster |
| logical not | 3 elements | 348.3 | 123.1 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,324.0 | 1,527.5 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,437.5 | 2,274.0 | 2.83× faster |
| fliplr | 3 elements | 349.7 | 123.5 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.5 | 430.0 | 2.84× faster |
| integer operator.invert | 1,024 elements, int64 | 559.0 | 197.1 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,376.0 | 485.0 | 2.84× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,248.5 | 439.5 | 2.84× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,334.5 | 1,521.5 | 2.85× faster |
| array equal | 1,024 elements | 1,593.5 | 559.1 | 2.85× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 973.3 | 341.1 | 2.85× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,239.5 | 434.0 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 720.5 | 252.0 | 2.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,091.5 | 1,080.5 | 2.86× faster |
| integer operator.absolute | 3 elements, int64 | 350.9 | 122.6 | 2.86× faster |
| hypot | 1,024 elements | 9,056.6 | 3,164.0 | 2.86× faster |
| remainder | 3 elements | 389.1 | 135.7 | 2.87× faster |
| mod | 3 elements | 389.7 | 135.7 | 2.87× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,320.5 | 459.5 | 2.87× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,272.5 | 442.5 | 2.88× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,239.5 | 431.0 | 2.88× faster |
| operator.matmul | 1,024 elements | 850.6 | 295.7 | 2.88× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,912.2 | 663.5 | 2.88× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,430.0 | 496.0 | 2.88× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,156.7 | 2,481.0 | 2.88× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 936.5 | 324.3 | 2.89× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 725.5 | 251.0 | 2.89× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 654.6 | 226.4 | 2.89× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,150.2 | 1,088.9 | 2.89× faster |
| isneginf | 1,024 elements | 1,744.5 | 603.0 | 2.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,383.0 | 478.0 | 2.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,508.0 | 1,557.5 | 2.89× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,836.4 | 633.7 | 2.90× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,094.0 | 377.5 | 2.90× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.0 | 416.0 | 2.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,396.5 | 1,170.0 | 2.90× faster |
| random.rand | 3 elements | 506.2 | 174.2 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,421.5 | 1,521.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,462.5 | 1,535.0 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,220.5 | 419.0 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,321.0 | 453.5 | 2.91× faster |
| Arguments: unique equal nan | 512 elements | 10,840.9 | 3,720.2 | 2.91× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,209.5 | 415.0 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,256.0 | 7,979.5 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,155.5 | 7,942.5 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,447.0 | 1,524.5 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,386.5 | 2,189.0 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,220.0 | 418.0 | 2.92× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,688.8 | 3,319.5 | 2.92× faster |
| Arguments: index range | 512 × 3, float64 | 26,729.3 | 9,149.1 | 2.92× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 732.5 | 250.5 | 2.92× faster |
| linspace: dtype=bool | 512 samples | 5,892.8 | 2,012.2 | 2.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,041.5 | 1,038.0 | 2.93× faster |
| integer operator.negative | 3 elements, int64 | 372.6 | 127.1 | 2.93× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,088.0 | 371.0 | 2.93× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,058.9 | 360.9 | 2.93× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,168.0 | 737.9 | 2.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,548.5 | 2,227.5 | 2.94× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 735.0 | 250.0 | 2.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,883.0 | 6,074.0 | 2.94× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,193.6 | 744.8 | 2.95× faster |
| diag | 3 elements | 1,014.0 | 344.1 | 2.95× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,428.0 | 484.5 | 2.95× faster |
| Output reuse: clip | 8 × 3, float64 | 1,834.8 | 622.4 | 2.95× faster |
| vecdot | 1,024 elements | 811.6 | 275.3 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,229.0 | 1,434.5 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,576.5 | 1,889.0 | 2.95× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,339.0 | 453.5 | 2.95× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,911.0 | 6,065.0 | 2.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,479.5 | 1,516.5 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,339.5 | 2,820.0 | 2.96× faster |
| ptp | 1,024 elements | 2,442.8 | 825.7 | 2.96× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,085.4 | 366.8 | 2.96× faster |
| sign | 1,024 elements | 1,190.1 | 402.1 | 2.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,195.0 | 1,079.0 | 2.96× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,242.0 | 419.0 | 2.96× faster |
| around.decimals | 1,024 elements | 3,645.6 | 1,226.1 | 2.97× faster |
| integer operator.positive | 3 elements, int64 | 352.1 | 118.4 | 2.97× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,237.0 | 415.5 | 2.98× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,531.5 | 1,521.0 | 2.98× faster |
| vstack | 3 elements | 1,799.5 | 603.8 | 2.98× faster |
| stack | 1,024 elements | 2,548.4 | 854.4 | 2.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,682.5 | 564.0 | 2.98× faster |
| round.decimals | 1,024 elements | 3,705.3 | 1,241.5 | 2.98× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,119.5 | 375.0 | 2.99× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 723.0 | 242.0 | 2.99× faster |
| in-place power | 3 elements | 415.5 | 139.0 | 2.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,291.5 | 432.0 | 2.99× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,323.0 | 442.0 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,301.5 | 434.5 | 3.00× faster |
| inner | 1,024 elements | 846.0 | 282.4 | 3.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,168.0 | 3.00× faster |
| logical not | 1,024 elements | 1,074.4 | 358.5 | 3.00× faster |
| nanmin | 1,024 elements, finite/NaN | 2,816.8 | 939.6 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,737.0 | 1,246.5 | 3.00× faster |
| integer operator.true divide | 3 elements, int64 | 826.0 | 275.3 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.5 | 233.0 | 3.01× faster |
| linspace: dtype=float64 | 512 samples | 5,354.2 | 1,780.8 | 3.01× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,292.0 | 429.5 | 3.01× faster |
| Output reuse: fmin | 8 × 3, float64 | 620.9 | 206.4 | 3.01× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,763.5 | 1,251.0 | 3.01× faster |
| operator.right shift | 1,024 elements | 835.7 | 277.7 | 3.01× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,744.5 | 1,244.0 | 3.01× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,299.0 | 431.5 | 3.01× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 619.8 | 205.4 | 3.02× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.5 | 1,235.0 | 3.02× faster |
| integer positive | 1,024 elements, int64 | 586.1 | 193.8 | 3.02× faster |
| Array method: min | 3 elements | 519.3 | 171.7 | 3.02× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,264.0 | 2,730.5 | 3.03× faster |
| operator.left shift | 1,024 elements | 748.0 | 247.1 | 3.03× faster |
| diff | 1,024 elements | 2,407.5 | 793.3 | 3.03× faster |
| bool | scalar 1,024 | 255.3 | 84.1 | 3.04× faster |
| argmin | 1,024 elements | 1,189.8 | 391.5 | 3.04× faster |
| linspace: dtype=int64 | 512 samples | 6,638.3 | 2,181.8 | 3.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,231.5 | 1,390.5 | 3.04× faster |
| 2D vector unary plus | pre-existing rows | 354.9 | 116.6 | 3.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,795.5 | 1,246.5 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,739.0 | 1,555.5 | 3.05× faster |
| 3D vector unary plus | pre-existing rows | 355.4 | 116.6 | 3.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,742.0 | 1,225.0 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,565.5 | 1,167.0 | 3.06× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,591.2 | 4,445.5 | 3.06× faster |
| fmin.different | 3 elements | 388.3 | 127.0 | 3.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,917.0 | 953.5 | 3.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,506.5 | 1,473.0 | 3.06× faster |
| bool | scalar 3 | 255.3 | 83.4 | 3.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,055.0 | 1,647.5 | 3.07× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,903.0 | 4,852.4 | 3.07× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,021.7 | 332.6 | 3.07× faster |
| array equiv | 3 elements | 1,464.6 | 476.7 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,405.5 | 1,758.5 | 3.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,387.0 | 1,427.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,789.0 | 1,230.0 | 3.08× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 641.9 | 208.2 | 3.08× faster |
| expm1 | 1,024 elements | 7,526.1 | 2,430.8 | 3.10× faster |
| Output reuse: fmax | 8 × 3, float64 | 646.4 | 208.4 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,743.0 | 1,206.5 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,326.5 | 427.5 | 3.10× faster |
| isposinf | 1,024 elements | 2,252.4 | 724.8 | 3.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,522.0 | 6,923.0 | 3.11× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,273.0 | 408.8 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,416.0 | 1,736.0 | 3.12× faster |
| ix  | 1,024 elements | 1,897.4 | 607.9 | 3.12× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 713.0 | 228.0 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,438.5 | 1,736.0 | 3.13× faster |
| broadcast arrays | 1,024 elements | 1,101.4 | 351.5 | 3.13× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,421.5 | 6,836.0 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,458.0 | 1,422.5 | 3.13× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,337.0 | 426.5 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,608.0 | 1,469.5 | 3.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,384.0 | 441.0 | 3.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,350.5 | 430.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,458.0 | 464.0 | 3.14× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,153.5 | 367.0 | 3.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,308.5 | 416.0 | 3.15× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 361.9 | 115.0 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,466.0 | 1,418.5 | 3.15× faster |
| broadcast arrays | 3 elements | 1,109.3 | 351.8 | 3.15× faster |
| diag | 32 elements | 1,394.3 | 442.0 | 3.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,006.5 | 1,270.0 | 3.15× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,495.5 | 473.5 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,919.0 | 1,240.0 | 3.16× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,768.3 | 559.4 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,387.0 | 438.5 | 3.16× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,173.0 | 1,319.0 | 3.16× faster |
| 3D vector negation | pre-existing rows | 363.7 | 114.9 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,452.0 | 458.5 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,304.5 | 411.5 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,248.0 | 5,755.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,384.5 | 436.5 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,829.5 | 1,207.0 | 3.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,787.0 | 1,193.5 | 3.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,513.5 | 1,422.0 | 3.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 598.9 | 188.6 | 3.18× faster |
| Array method: sum | 1,024 elements | 772.0 | 242.7 | 3.18× faster |
| Arguments: searchsorted right | 512 elements | 969.9 | 304.9 | 3.18× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,443.4 | 453.4 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,041.5 | 1,269.0 | 3.18× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,827.5 | 4,654.5 | 3.19× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 24,392.8 | 7,649.4 | 3.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,340.5 | 5,748.0 | 3.19× faster |
| Array method: prod | 1,024 elements | 1,743.9 | 546.5 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,182.0 | 370.0 | 3.19× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,016.0 | 4,694.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,334.0 | 417.0 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,168.0 | 1,614.5 | 3.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,303.5 | 407.0 | 3.20× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,937.6 | 916.9 | 3.20× faster |
| moveaxis | 1 × 3 | 2,117.2 | 660.7 | 3.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,947.0 | 1,543.0 | 3.21× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 672.4 | 209.6 | 3.21× faster |
| Array method: max | 3 elements | 519.1 | 161.8 | 3.21× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,446.7 | 450.8 | 3.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,887.5 | 1,522.5 | 3.21× faster |
| Array method: prod | 3 elements | 666.2 | 207.5 | 3.21× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,598.0 | 1,120.5 | 3.21× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.0 | 408.0 | 3.21× faster |
| 2D vector negation | pre-existing rows | 363.6 | 113.0 | 3.22× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,595.6 | 806.3 | 3.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,904.0 | 1,211.5 | 3.22× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,887.7 | 585.7 | 3.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,511.0 | 1,399.0 | 3.22× faster |
| flatnonzero | 3 elements | 919.3 | 284.9 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,016.0 | 1,242.5 | 3.23× faster |
| where(condition): 2d | 512 × 2 | 5,472.4 | 1,691.9 | 3.23× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,353.5 | 4,741.0 | 3.24× faster |
| cumsum | 1,024 elements | 3,854.8 | 1,189.9 | 3.24× faster |
| moveaxis | 16 × 64 | 2,145.7 | 662.2 | 3.24× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,465.8 | 452.1 | 3.24× faster |
| eye | 2 × 2 | 1,067.8 | 329.3 | 3.24× faster |
| array equal | 3 elements | 1,249.8 | 385.4 | 3.24× faster |
| Array protocol: contains | 1,024 int64 elements | 1,786.0 | 549.9 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,002.5 | 1,230.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,528.5 | 3,542.5 | 3.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,369.5 | 420.5 | 3.26× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 62,083.8 | 19,044.0 | 3.26× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,357.5 | 416.4 | 3.26× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,783.5 | 1,160.5 | 3.26× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,637.0 | 4,788.5 | 3.27× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,381.0 | 422.5 | 3.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,793.5 | 1,160.5 | 3.27× faster |
| all | 1,024 elements | 2,080.4 | 635.4 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,003.0 | 1,222.5 | 3.27× faster |
| Arguments: index range | 8 × 3, float64 | 2,151.9 | 657.1 | 3.27× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 750.0 | 229.0 | 3.28× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,294.0 | 395.0 | 3.28× faster |
| integer operator.positive | 1,024 elements, int64 | 603.5 | 184.0 | 3.28× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,443.4 | 1,656.5 | 3.29× faster |
| Output reuse: minimum | 8 × 3, float64 | 620.0 | 188.6 | 3.29× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,359.2 | 413.0 | 3.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,889.1 | 877.7 | 3.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,218.0 | 1,280.5 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,675.0 | 1,115.0 | 3.30× faster |
| Output reuse: argmin | 8 × 3, float64 | 909.7 | 275.8 | 3.30× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,460.7 | 442.4 | 3.30× faster |
| distance | 1,024 elements | 2,310.7 | 698.3 | 3.31× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,002.1 | 302.6 | 3.31× faster |
| log10 | 1,024 elements | 9,378.2 | 2,830.5 | 3.31× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,349.5 | 407.0 | 3.32× faster |
| in-place power | 1,024 elements | 787.0 | 237.0 | 3.32× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,429.9 | 7,958.3 | 3.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,695.0 | 510.0 | 3.32× faster |
| Output reuse: maximum | 8 × 3, float64 | 623.5 | 187.5 | 3.33× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,527.0 | 5,563.5 | 3.33× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,099.0 | 330.0 | 3.33× faster |
| ix  | 3 elements | 1,904.1 | 571.5 | 3.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,725.5 | 1,716.0 | 3.34× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,539.0 | 1,360.0 | 3.34× faster |
| in-place left shift | 1,024 elements | 1,148.5 | 344.0 | 3.34× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,341.4 | 401.5 | 3.34× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,025.5 | 1,802.5 | 3.34× faster |
| linspace: retstep=True | 512 samples | 4,980.9 | 1,488.8 | 3.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,328.0 | 396.5 | 3.35× faster |
| Arguments: take clip | 8 × 3, float64 | 997.5 | 297.8 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,863.0 | 3,536.5 | 3.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,763.5 | 1,419.5 | 3.36× faster |
| Output reuse: argmax | 8 × 3, float64 | 903.4 | 269.2 | 3.36× faster |
| diff | 3 elements | 1,720.7 | 512.4 | 3.36× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,337.8 | 397.2 | 3.37× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,375.0 | 408.0 | 3.37× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,931.0 | 866.9 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,737.0 | 1,400.5 | 3.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,038.0 | 1,486.0 | 3.39× faster |
| full | 1,024 elements | 1,011.7 | 298.1 | 3.39× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,055.5 | 1,487.5 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,541.0 | 3,393.5 | 3.40× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,537.2 | 1,038.3 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,672.5 | 3,712.5 | 3.41× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,585.8 | 3,392.6 | 3.42× faster |
| Output reuse: stack | 8 × 3, float64 | 2,233.3 | 653.4 | 3.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,554.0 | 1,331.5 | 3.42× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,626.2 | 3,979.1 | 3.42× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,245.1 | 363.3 | 3.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,671.0 | 1,361.0 | 3.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,768.5 | 1,388.5 | 3.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,590.9 | 1,045.5 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,730.0 | 3,704.5 | 3.44× faster |
| Output reuse: greater equal | 8 × 3, float64 | 602.1 | 175.2 | 3.44× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,460.8 | 715.7 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,842.5 | 3,443.5 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,630.5 | 3,380.5 | 3.44× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,282.0 | 371.5 | 3.45× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,134.5 | 1,777.0 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,557.0 | 3,347.5 | 3.45× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,843.0 | 1,402.5 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,773.5 | 3,698.5 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,000.5 | 3,758.5 | 3.46× faster |
| Output reuse: equal | 8 × 3, float64 | 603.7 | 174.4 | 3.46× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,378.0 | 398.0 | 3.46× faster |
| Output reuse: less equal | 8 × 3, float64 | 603.7 | 173.9 | 3.47× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,654.6 | 1,050.5 | 3.48× faster |
| trace | 32 × 32 | 1,072.3 | 307.8 | 3.48× faster |
| Output reuse: not equal | 8 × 3, float64 | 603.9 | 173.3 | 3.48× faster |
| outer | 1,024 elements | 12,983.9 | 3,725.4 | 3.49× faster |
| sin | 1,024 elements | 6,787.1 | 1,947.0 | 3.49× faster |
| Output reuse: less | 8 × 3, float64 | 603.8 | 173.1 | 3.49× faster |
| cross | 1,024 × 3 | 22,453.1 | 6,430.9 | 3.49× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,862.5 | 1,391.0 | 3.50× faster |
| Output reuse: greater | 8 × 3, float64 | 605.0 | 173.0 | 3.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,073.5 | 5,448.5 | 3.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,564.5 | 5,573.0 | 3.51× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,003.5 | 5,977.5 | 3.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,423.0 | 1,827.5 | 3.51× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,427.5 | 6,083.0 | 3.52× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,863.0 | 1,380.0 | 3.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,870.0 | 1,378.0 | 3.53× faster |
| rollaxis | 16 × 64 | 607.1 | 171.7 | 3.54× faster |
| Output reuse: round | 512 × 3, float64 | 1,394.6 | 393.5 | 3.54× faster |
| full like | 1,024 elements | 1,219.3 | 344.0 | 3.54× faster |
| Array method: any | 3 elements | 1,153.7 | 325.4 | 3.55× faster |
| trace | 1 × 3 | 1,028.8 | 289.7 | 3.55× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,961.0 | 5,620.5 | 3.55× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,357.5 | 381.5 | 3.56× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,599.3 | 12,529.1 | 3.56× faster |
| eye | 32 × 32 | 1,511.1 | 424.4 | 3.56× faster |
| sin out | 512 elements | 4,017.4 | 1,127.6 | 3.56× faster |
| Arguments: fromiter count | 512 Python integers | 10,386.9 | 2,914.0 | 3.56× faster |
| intp | scalar 1,024 | 289.9 | 81.3 | 3.57× faster |
| rollaxis | 1 × 3 | 608.2 | 170.4 | 3.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,511.5 | 1,262.5 | 3.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,049.0 | 1,129.5 | 3.58× faster |
| intp | scalar 3 | 290.3 | 80.9 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,569.0 | 3,777.5 | 3.59× faster |
| ravel multi index | 3 elements | 1,003.1 | 279.2 | 3.59× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,755.0 | 5,496.0 | 3.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,099.5 | 6,145.5 | 3.60× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,754.0 | 7,717.5 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,696.0 | 1,305.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,195.0 | 331.0 | 3.61× faster |
| linspace: endpoint=False | 512 samples | 4,569.3 | 1,264.9 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,994.5 | 3,313.0 | 3.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,834.5 | 1,334.5 | 3.62× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,588.7 | 2,091.0 | 3.63× faster |
| Output reuse: cos | 512 × 3, float64 | 10,666.4 | 2,938.4 | 3.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,545.5 | 1,252.0 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,078.0 | 3,049.0 | 3.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,638.5 | 1,276.5 | 3.63× faster |
| logical or | 1,024 elements | 1,607.3 | 441.7 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,592.0 | 3,731.0 | 3.64× faster |
| Output reuse: sum | 512 × 3, float64 | 8,970.6 | 2,456.2 | 3.65× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,549.0 | 1,245.5 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,040.5 | 3,022.5 | 3.65× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,202.7 | 328.9 | 3.66× faster |
| Output reuse: positive | 512 × 3, float64 | 1,015.9 | 277.8 | 3.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,559.5 | 1,244.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,699.0 | 1,282.0 | 3.67× faster |
| cos | 1,024 elements | 7,558.8 | 2,058.0 | 3.67× faster |
| linalg.norm | 1,024 elements | 1,165.6 | 317.3 | 3.67× faster |
| stack | 3 elements | 1,783.6 | 485.1 | 3.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,574.0 | 1,242.0 | 3.68× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,041.0 | 825.5 | 3.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,023.5 | 5,706.0 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,079.5 | 1,378.5 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,437.0 | 3,102.5 | 3.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,656.0 | 1,533.5 | 3.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,525.0 | 1,226.0 | 3.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,615.5 | 1,521.0 | 3.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,586.0 | 1,241.5 | 3.69× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,196.5 | 323.8 | 3.70× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,685.0 | 1,537.5 | 3.70× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,682.5 | 1,535.0 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,384.5 | 3,073.5 | 3.70× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,895.0 | 1,321.5 | 3.70× faster |
| int64 | scalar 1,024 | 302.5 | 81.5 | 3.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,940.5 | 1,330.5 | 3.71× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,657.2 | 446.0 | 3.72× faster |
| Array protocol: iter | 1,024 int64 elements | 29,105.3 | 7,814.6 | 3.72× faster |
| argwhere | 1,024 elements | 5,097.7 | 1,368.0 | 3.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,626.0 | 5,800.5 | 3.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,575.5 | 1,227.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,783.5 | 3,688.5 | 3.74× faster |
| int64 | scalar 3 | 302.6 | 80.8 | 3.75× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 590.6 | 157.6 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,587.5 | 1,223.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,434.0 | 1,182.0 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,060.5 | 3,214.5 | 3.75× faster |
| hstack | 1,024 elements | 1,963.7 | 522.9 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,539.0 | 3,332.0 | 3.76× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,934.2 | 513.2 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,467.0 | 3,304.5 | 3.77× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,041.5 | 275.5 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,109.5 | 2,938.5 | 3.78× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,242.8 | 592.8 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,784.0 | 3,639.0 | 3.79× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,437.5 | 379.5 | 3.79× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,019.0 | 269.0 | 3.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,729.8 | 984.5 | 3.79× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,823.9 | 481.1 | 3.79× faster |
| in-place bitwise or | 1,024 elements | 1,153.0 | 302.5 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,128.0 | 2,915.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,555.0 | 1,713.5 | 3.83× faster |
| Output reuse: sin | 512 × 3, float64 | 10,432.0 | 2,722.5 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,652.0 | 1,212.0 | 3.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,858.0 | 5,166.5 | 3.84× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,406.8 | 623.9 | 3.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,804.5 | 5,642.0 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 822.7 | 212.7 | 3.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,138.0 | 1,327.5 | 3.87× faster |
| 2D vector addition | indexed row, tuple as right operand | 848.9 | 219.1 | 3.87× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,326.4 | 600.2 | 3.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,552.5 | 1,429.0 | 3.89× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,689.3 | 434.4 | 3.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,221.0 | 313.0 | 3.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,198.5 | 1,332.0 | 3.90× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 2,865.6 | 733.0 | 3.91× faster |
| Arguments: searchsorted right | 8 elements | 938.4 | 240.0 | 3.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 833.3 | 213.0 | 3.91× faster |
| degrees | 1,024 elements | 1,732.9 | 442.6 | 3.92× faster |
| 2D vector addition | indexed row, tuple as left operand | 845.0 | 215.6 | 3.92× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 840.8 | 214.1 | 3.93× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,061.1 | 12,237.1 | 3.93× faster |
| amin | 1,024 elements | 1,434.5 | 364.5 | 3.94× faster |
| rad2deg | 1,024 elements | 1,728.9 | 438.7 | 3.94× faster |
| Output reuse: tan | 512 × 3, float64 | 11,156.6 | 2,830.6 | 3.94× faster |
| linalg.det | 32 × 32 | 9,533.6 | 2,412.2 | 3.95× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,224.5 | 562.5 | 3.95× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,408.6 | 861.6 | 3.96× faster |
| full like | 3 elements | 848.4 | 213.9 | 3.97× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 853.8 | 215.2 | 3.97× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,497.3 | 376.8 | 3.97× faster |
| expand dims | 1,024 elements | 1,299.8 | 327.0 | 3.97× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,730.5 | 1,691.5 | 3.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,217.0 | 3,321.5 | 3.98× faster |
| 3D vector addition | indexed row, tuple as right operand | 882.4 | 221.7 | 3.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 854.7 | 214.0 | 3.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,471.5 | 618.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,223.5 | 3,304.5 | 4.00× faster |
| expand dims | 3 elements | 1,294.2 | 323.4 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,175.5 | 543.5 | 4.00× faster |
| determinant | 32 × 32 | 9,539.6 | 2,377.6 | 4.01× faster |
| take | 1,024 elements | 2,284.1 | 568.9 | 4.01× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 843.4 | 209.9 | 4.02× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,426.0 | 354.5 | 4.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,531.0 | 1,622.5 | 4.03× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,686.5 | 1,659.5 | 4.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,518.5 | 1,369.0 | 4.03× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,565.0 | 636.0 | 4.03× faster |
| meshgrid | two 32-element vectors | 11,654.6 | 2,887.3 | 4.04× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,388.0 | 3,067.0 | 4.04× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,152.8 | 285.2 | 4.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,224.0 | 1,291.5 | 4.04× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,140.3 | 281.7 | 4.05× faster |
| 3D vector addition | indexed row, tuple as left operand | 881.4 | 217.3 | 4.06× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,228.0 | 3,261.0 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 876.9 | 216.1 | 4.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,971.0 | 1,222.0 | 4.07× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,497.0 | 368.0 | 4.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,510.0 | 617.0 | 4.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,366.0 | 581.5 | 4.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,395.5 | 1,325.5 | 4.07× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 880.7 | 215.8 | 4.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,678.0 | 900.5 | 4.08× faster |
| full | 3 elements | 676.2 | 165.5 | 4.09× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 2,949.4 | 720.8 | 4.09× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 884.4 | 216.1 | 4.09× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,162.0 | 283.4 | 4.10× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,066.5 | 260.0 | 4.10× faster |
| Array protocol: iter | 3 int64 elements | 574.6 | 140.0 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,630.5 | 396.5 | 4.11× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,516.0 | 611.5 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,410.0 | 3,258.0 | 4.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,723.5 | 1,390.0 | 4.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,789.0 | 1,405.5 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,554.0 | 620.0 | 4.12× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 847.5 | 205.7 | 4.12× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 878.5 | 213.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,529.5 | 613.0 | 4.13× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,527.0 | 612.0 | 4.13× faster |
| clip | 1,024 elements | 2,293.5 | 555.3 | 4.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,143.0 | 1,245.0 | 4.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,051.0 | 254.0 | 4.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,070.5 | 5,322.0 | 4.15× faster |
| round | 1,024 elements | 1,264.9 | 304.9 | 4.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,103.0 | 1,230.0 | 4.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,645.0 | 1,842.0 | 4.15× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,540.5 | 853.0 | 4.15× faster |
| around | 1,024 elements | 1,327.1 | 319.1 | 4.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,124.0 | 5,312.5 | 4.16× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,001.0 | 1,200.0 | 4.17× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,359.0 | 326.0 | 4.17× faster |
| tan | 1,024 elements | 8,117.9 | 1,946.2 | 4.17× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,432.5 | 343.0 | 4.18× faster |
| identity | 2 × 2 | 1,469.0 | 351.6 | 4.18× faster |
| repeat | 3 elements | 809.8 | 193.4 | 4.19× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 735.0 | 175.5 | 4.19× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,526.5 | 602.0 | 4.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,409.5 | 5,332.5 | 4.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,056.5 | 251.0 | 4.21× faster |
| amax | 1,024 elements | 1,473.3 | 349.8 | 4.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,731.5 | 5,157.5 | 4.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.5 | 1,210.0 | 4.22× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,397.5 | 331.5 | 4.22× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,439.0 | 341.0 | 4.22× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 776.1 | 183.9 | 4.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.5 | 1,005.5 | 4.23× faster |
| take | 3 elements | 854.3 | 201.9 | 4.23× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,046.5 | 1,192.5 | 4.23× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,402.0 | 567.5 | 4.23× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,410.5 | 333.0 | 4.24× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,419.0 | 1,750.0 | 4.24× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,790.1 | 1,599.9 | 4.24× faster |
| ones | 1,024 elements | 1,072.8 | 252.6 | 4.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,379.5 | 5,268.0 | 4.25× faster |
| broadcast shapes | 3 elements | 1,164.3 | 274.0 | 4.25× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 891.1 | 209.3 | 4.26× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 724.0 | 170.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,422.0 | 568.5 | 4.26× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,405.8 | 1,734.7 | 4.27× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,067.5 | 250.0 | 4.27× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,575.2 | 2,241.4 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,071.0 | 6,332.0 | 4.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,903.5 | 5,114.5 | 4.28× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,531.5 | 591.0 | 4.28× faster |
| Output reuse: right shift | 8 × 3, int64 | 719.3 | 167.9 | 4.28× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,359.5 | 316.0 | 4.30× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,478.0 | 6,367.5 | 4.32× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,402.0 | 324.5 | 4.32× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 726.0 | 168.0 | 4.32× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 727.8 | 168.4 | 4.32× faster |
| broadcast shapes | 1,024 elements | 1,167.2 | 269.9 | 4.32× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,420.5 | 559.5 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,401.5 | 554.5 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,436.5 | 331.0 | 4.34× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,452.5 | 565.0 | 4.34× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,001.7 | 691.5 | 4.34× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,367.5 | 1,464.5 | 4.35× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,512.5 | 575.0 | 4.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,620.0 | 1,971.5 | 4.37× faster |
| identity | 32 × 32 | 1,996.3 | 456.5 | 4.37× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,539.0 | 579.5 | 4.38× faster |
| Output reuse: std | 512 × 3, float64 | 29,756.2 | 6,784.7 | 4.39× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,360.5 | 310.0 | 4.39× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.5 | 319.0 | 4.39× faster |
| positive | 1,024 elements | 803.2 | 182.7 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,803.5 | 1,319.0 | 4.40× faster |
| Output reuse: mean | 512 × 3, float64 | 11,481.1 | 2,606.6 | 4.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,813.6 | 638.0 | 4.41× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,780.8 | 628.4 | 4.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,694.0 | 1,964.5 | 4.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,871.0 | 874.5 | 4.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,712.0 | 838.5 | 4.43× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,552.8 | 1,253.9 | 4.43× faster |
| integer power | 1,024 elements, int64 | 2,354.3 | 531.4 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,501.0 | 564.5 | 4.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,087.5 | 245.0 | 4.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,435.0 | 548.0 | 4.44× faster |
| Output reuse: left shift | 8 × 3, int64 | 732.6 | 164.8 | 4.45× faster |
| Array protocol: repr | 1,024 int64 elements | 29,088.5 | 6,540.5 | 4.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,427.5 | 1,894.5 | 4.45× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,493.5 | 559.0 | 4.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,533.0 | 1,911.5 | 4.46× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,387.0 | 534.5 | 4.47× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,091.5 | 2,259.5 | 4.47× faster |
| where | 3 elements | 756.3 | 169.3 | 4.47× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,429.0 | 543.5 | 4.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,708.5 | 1,275.5 | 4.48× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,424.0 | 764.7 | 4.48× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,264.5 | 505.5 | 4.48× faster |
| Array method: any | 1,024 elements | 1,462.3 | 326.4 | 4.48× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,356.5 | 748.7 | 4.48× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,489.0 | 553.5 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,454.5 | 544.0 | 4.51× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,753.0 | 610.0 | 4.51× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,560.5 | 567.0 | 4.52× faster |
| interp | 1,024 elements | 7,399.2 | 1,638.3 | 4.52× faster |
| integer pow | 1,024 elements, int64 | 2,354.1 | 521.1 | 4.52× faster |
| 2D vector addition | existing row, tuple as right operand | 671.7 | 148.5 | 4.52× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,735.0 | 604.5 | 4.52× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,561.5 | 566.0 | 4.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,550.0 | 1,004.0 | 4.53× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 884.0 | 195.0 | 4.53× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,522.8 | 6,501.7 | 4.54× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,055.7 | 2,653.1 | 4.54× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,558.5 | 342.5 | 4.55× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,375.0 | 521.0 | 4.56× faster |
| Arguments: std correction | 512 × 3, float64 | 29,416.6 | 6,451.2 | 4.56× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,565.3 | 6,476.0 | 4.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,483.5 | 324.0 | 4.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,309.1 | 721.9 | 4.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,564.0 | 1,209.0 | 4.60× faster |
| in-place bitwise xor | 1,024 elements | 1,133.0 | 246.0 | 4.61× faster |
| integer operator.power | 1,024 elements, int64 | 2,378.7 | 515.1 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,471.0 | 535.0 | 4.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,122.5 | 243.0 | 4.62× faster |
| matmul | 3 elements | 748.8 | 162.1 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,647.5 | 572.0 | 4.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,518.5 | 4,432.0 | 4.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,973.5 | 856.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,478.0 | 1,178.5 | 4.65× faster |
| broadcast to | 3 elements | 2,122.1 | 456.2 | 4.65× faster |
| 2D vector addition | existing row, tuple as left operand | 669.7 | 143.6 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,774.0 | 1,238.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,595.0 | 1,199.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,447.5 | 524.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,480.0 | 530.5 | 4.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,618.0 | 560.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,461.5 | 526.0 | 4.68× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,440.5 | 521.5 | 4.68× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 938.5 | 200.5 | 4.68× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,437.5 | 519.5 | 4.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,908.0 | 832.5 | 4.69× faster |
| 3D vector addition | existing row, tuple as right operand | 705.8 | 150.3 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,661.0 | 566.5 | 4.70× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 886.0 | 188.5 | 4.70× faster |
| ones like | 1,024 elements | 1,395.7 | 296.9 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,133.5 | 241.0 | 4.70× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 669.4 | 142.2 | 4.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,318.5 | 280.0 | 4.71× faster |
| vecdot | 3 elements | 721.2 | 153.1 | 4.71× faster |
| 2D vector subtraction | existing row, tuple as left operand | 666.7 | 141.5 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,591.5 | 549.5 | 4.72× faster |
| fabs | 1,024 elements | 1,797.5 | 381.1 | 4.72× faster |
| Output reuse: radians | 512 × 3, float64 | 2,393.9 | 507.2 | 4.72× faster |
| count nonzero | 1,024 elements | 785.1 | 166.1 | 4.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,808.5 | 4,402.0 | 4.73× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,378.0 | 503.0 | 4.73× faster |
| in-place bitwise and | 1,024 elements | 1,163.0 | 246.0 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 669.4 | 141.5 | 4.73× faster |
| Output reuse: var | 512 × 3, float64 | 28,683.5 | 6,060.4 | 4.73× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,989.3 | 842.1 | 4.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,146.0 | 875.0 | 4.74× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,651.0 | 557.5 | 4.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,843.5 | 1,228.5 | 4.76× faster |
| broadcast to | 1,024 elements | 2,162.3 | 454.5 | 4.76× faster |
| 2D vector subtraction | existing row, tuple as right operand | 665.2 | 139.8 | 4.76× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,513.5 | 528.0 | 4.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,953.5 | 1,250.0 | 4.76× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 671.8 | 141.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,174.0 | 4.77× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,556.5 | 535.5 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,457.5 | 1,142.0 | 4.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,213.0 | 1,718.0 | 4.78× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,410.5 | 504.0 | 4.78× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,386.3 | 498.9 | 4.78× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,141.0 | 238.5 | 4.78× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,744.0 | 572.5 | 4.79× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,274.5 | 474.0 | 4.80× faster |
| prod | 1,024 elements | 2,358.5 | 491.4 | 4.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,334.5 | 278.0 | 4.80× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,513.5 | 523.5 | 4.80× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,509.5 | 522.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,471.5 | 514.0 | 4.81× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,566.0 | 533.5 | 4.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,541.0 | 1,775.5 | 4.81× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 42,233.2 | 8,769.3 | 4.82× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,277.5 | 265.0 | 4.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,437.0 | 505.5 | 4.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,528.5 | 524.0 | 4.83× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 896.0 | 185.5 | 4.83× faster |
| 3D vector addition | existing row, tuple as left operand | 703.2 | 145.4 | 4.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,268.0 | 4,388.5 | 4.85× faster |
| unique: return index | 512 elements | 14,429.6 | 2,977.3 | 4.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,797.0 | 989.0 | 4.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,389.5 | 904.5 | 4.85× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,170.0 | 241.0 | 4.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,171.0 | 4,561.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,693.5 | 552.5 | 4.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,569.5 | 526.5 | 4.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 703.8 | 144.1 | 4.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,444.5 | 500.5 | 4.88× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 703.9 | 144.1 | 4.88× faster |
| Arguments: var correction | 512 × 3, float64 | 28,312.1 | 5,793.4 | 4.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,412.2 | 698.2 | 4.89× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,069.2 | 2,673.2 | 4.89× faster |
| 3D vector subtraction | existing row, tuple as left operand | 701.2 | 143.4 | 4.89× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,254.5 | 256.5 | 4.89× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,754.5 | 1,176.5 | 4.89× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 978.5 | 200.0 | 4.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,028.5 | 4,501.5 | 4.89× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,419.0 | 494.0 | 4.90× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 979.5 | 200.0 | 4.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 702.8 | 143.5 | 4.90× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,147.0 | 234.0 | 4.90× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,808.0 | 1,184.5 | 4.90× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,055.0 | 418.8 | 4.91× faster |
| Output reuse: stack | 512 × 3, float64 | 7,025.8 | 1,431.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,859.0 | 1,193.0 | 4.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,366.0 | 4,548.0 | 4.92× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,239.5 | 252.0 | 4.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,456.0 | 4,360.5 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,676.5 | 543.5 | 4.92× faster |
| outer | 3 elements | 1,708.9 | 347.0 | 4.92× faster |
| 3D vector subtraction | existing row, tuple as right operand | 699.5 | 142.0 | 4.93× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,304.0 | 264.5 | 4.93× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,415.9 | 1,706.8 | 4.93× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,070.0 | 217.0 | 4.93× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,038.6 | 817.3 | 4.94× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,801.0 | 769.0 | 4.94× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,821.8 | 568.9 | 4.96× faster |
| repeat | 1,024 elements | 2,804.9 | 565.2 | 4.96× faster |
| interp.unordered | 1,024 elements | 61,670.6 | 12,403.3 | 4.97× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,671.5 | 537.0 | 4.97× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,162.5 | 233.5 | 4.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,714.0 | 945.5 | 4.99× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,669.5 | 1,136.5 | 4.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,132.5 | 227.0 | 4.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,329.5 | 4,475.5 | 4.99× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,743.9 | 5,756.8 | 4.99× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,600.5 | 921.0 | 5.00× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,186.6 | 5,841.5 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,707.5 | 1,142.0 | 5.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,718.0 | 1,141.0 | 5.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,155.5 | 230.5 | 5.01× faster |
| array split | 1,024 elements | 5,594.8 | 1,116.0 | 5.01× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,541.5 | 506.5 | 5.02× faster |
| bincount | 1,024 elements | 1,375.2 | 273.9 | 5.02× faster |
| deg2rad | 1,024 elements | 1,723.0 | 343.0 | 5.02× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 676.4 | 134.6 | 5.03× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,518.0 | 1,095.5 | 5.04× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,169.0 | 232.0 | 5.04× faster |
| Array method: sum | 3 elements | 513.2 | 101.8 | 5.04× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,142.5 | 226.0 | 5.06× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,475.5 | 489.0 | 5.06× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,213.2 | 1,026.1 | 5.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.0 | 474.5 | 5.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,453.5 | 1,266.5 | 5.10× faster |
| Array method: mean | 1,024 elements | 2,271.0 | 444.9 | 5.10× faster |
| zeros like: dtype=bool | 8 elements | 1,016.0 | 198.6 | 5.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,346.0 | 263.0 | 5.12× faster |
| indices | 32 × 32 | 3,250.4 | 633.6 | 5.13× faster |
| split | 1,024 elements | 6,230.8 | 1,212.5 | 5.14× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,624.0 | 899.5 | 5.14× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 708.1 | 137.7 | 5.14× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,222.5 | 237.5 | 5.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,806.5 | 931.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,636.5 | 510.5 | 5.16× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,237.7 | 1,013.8 | 5.17× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,684.2 | 519.3 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,617.5 | 506.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,862.5 | 1,133.0 | 5.17× faster |
| radians | 1,024 elements | 1,728.9 | 334.1 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,609.5 | 1,084.0 | 5.17× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,637.6 | 1,667.3 | 5.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,288.0 | 1,788.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,452.5 | 1,049.5 | 5.20× faster |
| meshgrid | two 3-element vectors | 10,484.7 | 2,017.1 | 5.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,973.0 | 1,149.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,739.5 | 1,102.5 | 5.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,201.5 | 807.0 | 5.21× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,518.5 | 483.0 | 5.21× faster |
| flatnonzero | 1,024 elements | 3,454.9 | 660.8 | 5.23× faster |
| integer operator.matmul | 3 elements, int64 | 743.2 | 142.0 | 5.23× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,481.0 | 474.0 | 5.23× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,373.5 | 453.0 | 5.24× faster |
| array | 1,024 elements | 30,015.5 | 5,723.0 | 5.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,425.5 | 462.0 | 5.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,932.5 | 1,128.0 | 5.26× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,812.0 | 913.0 | 5.27× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,220.5 | 421.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,759.0 | 1,088.5 | 5.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,578.5 | 865.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,603.0 | 1,058.5 | 5.29× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,871.4 | 541.2 | 5.31× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,422.0 | 456.0 | 5.31× faster |
| nonzero | 1,024 elements | 3,007.0 | 565.9 | 5.31× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,344.0 | 441.0 | 5.32× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,322.0 | 248.0 | 5.33× faster |
| array split | 3 elements | 4,918.3 | 921.9 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,541.0 | 475.5 | 5.34× faster |
| arctan2 | 1,024 elements | 16,779.9 | 3,134.6 | 5.35× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,516.0 | 470.0 | 5.35× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,398.5 | 448.0 | 5.35× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,347.5 | 251.5 | 5.36× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,171.0 | 7,678.0 | 5.36× faster |
| in-place bitwise or | 3 elements | 860.0 | 160.0 | 5.38× faster |
| around | 3 elements | 941.8 | 175.2 | 5.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,201.0 | 1,711.0 | 5.38× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,292.0 | 240.0 | 5.38× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,734.3 | 1,807.4 | 5.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,904.5 | 1,095.5 | 5.39× faster |
| split | 3 elements | 5,531.6 | 1,024.7 | 5.40× faster |
| zeros like: dtype=int | 8 elements | 1,017.3 | 188.4 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,467.0 | 456.0 | 5.41× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,997.0 | 923.0 | 5.41× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,518.5 | 465.0 | 5.42× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,518.5 | 464.5 | 5.42× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,364.5 | 435.5 | 5.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,454.5 | 450.5 | 5.45× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,538.0 | 465.5 | 5.45× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,927.0 | 4,755.0 | 5.45× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.5 | 476.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,212.5 | 953.5 | 5.47× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,091.0 | 4,772.0 | 5.47× faster |
| sinh | 1,024 elements | 13,940.9 | 2,549.3 | 5.47× faster |
| zeros like: dtype=float | 8 elements | 1,024.5 | 187.3 | 5.47× faster |
| searchsorted | 3 elements | 903.6 | 164.5 | 5.49× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,350.5 | 792.0 | 5.49× faster |
| zeros like: dtype=bool | 512 elements | 1,103.6 | 200.9 | 5.49× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,674.5 | 486.5 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,604.0 | 473.5 | 5.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,082.5 | 918.0 | 5.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,923.5 | 889.0 | 5.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,797.5 | 866.0 | 5.54× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,384.5 | 430.0 | 5.55× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,304.5 | 415.0 | 5.55× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,225.0 | 400.0 | 5.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,370.5 | 785.5 | 5.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,405.0 | 432.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,411.0 | 432.0 | 5.58× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,324.0 | 414.5 | 5.61× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,499.0 | 445.0 | 5.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,778.5 | 850.0 | 5.62× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,313.7 | 233.6 | 5.62× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,344.0 | 416.5 | 5.63× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,382.5 | 2,021.5 | 5.63× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,367.5 | 420.0 | 5.64× faster |
| Array method: all | 3 elements | 1,014.4 | 179.7 | 5.64× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,585.0 | 457.5 | 5.65× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,633.0 | 993.8 | 5.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,743.0 | 7,182.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,462.5 | 434.0 | 5.67× faster |
| argsort | 3 elements, non-monotonic | 1,184.9 | 208.7 | 5.68× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,385.8 | 420.0 | 5.68× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,336.5 | 411.0 | 5.68× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,289.0 | 402.5 | 5.69× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,304.0 | 405.0 | 5.69× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,374.0 | 943.5 | 5.70× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,754.0 | 834.5 | 5.70× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,501.0 | 439.0 | 5.70× faster |
| Output reuse: round | 8 × 3, float64 | 928.2 | 162.9 | 5.70× faster |
| zeros like: dtype=int | 512 elements | 1,247.7 | 218.5 | 5.71× faster |
| zeros like: dtype=float | 512 elements | 1,251.6 | 218.8 | 5.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,821.5 | 1,191.5 | 5.73× faster |
| Arguments: interp period | 8 elements | 9,381.6 | 1,637.4 | 5.73× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,622.0 | 457.0 | 5.74× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,533.5 | 439.0 | 5.77× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,611.5 | 452.5 | 5.77× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,024.6 | 1,561.2 | 5.78× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,826.5 | 1,177.5 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,307.5 | 398.0 | 5.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,301.5 | 913.0 | 5.81× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,347.0 | 404.0 | 5.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,926.0 | 845.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,556.5 | 438.5 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,542.0 | 435.0 | 5.84× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,498.0 | 427.0 | 5.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,592.0 | 443.0 | 5.85× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,464.3 | 2,127.6 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,968.5 | 848.0 | 5.86× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,056.1 | 3,585.7 | 5.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,047.5 | 858.5 | 5.88× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,312.5 | 393.0 | 5.88× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,633.5 | 447.5 | 5.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,598.5 | 1,119.5 | 5.89× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,514.0 | 426.5 | 5.89× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 925.5 | 156.7 | 5.91× faster |
| argmin | 3 elements | 947.7 | 160.0 | 5.92× faster |
| interp.periodic | 3 elements | 8,783.0 | 1,479.8 | 5.94× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,783.0 | 803.5 | 5.95× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,414.9 | 1,578.3 | 5.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,485.5 | 1,087.0 | 5.97× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,522.5 | 422.0 | 5.98× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,529.5 | 422.0 | 5.99× faster |
| in-place left shift | 3 elements | 860.0 | 143.0 | 6.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,544.0 | 423.0 | 6.01× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,709.6 | 283.9 | 6.02× faster |
| Output reuse: take | 512 × 3, float64 | 3,474.6 | 576.0 | 6.03× faster |
| in-place bitwise and | 3 elements | 872.0 | 144.0 | 6.06× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,962.9 | 819.2 | 6.06× faster |
| argmax | 3 elements | 963.5 | 158.8 | 6.07× faster |
| in-place bitwise xor | 3 elements | 866.0 | 142.0 | 6.10× faster |
| ptp | 3 elements | 2,033.9 | 332.5 | 6.12× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,630.8 | 429.3 | 6.13× faster |
| operator.matmul | 3 elements | 792.9 | 129.2 | 6.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,082.5 | 663.5 | 6.15× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,749.1 | 769.9 | 6.17× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,686.0 | 434.2 | 6.19× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,379.1 | 1,995.8 | 6.20× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,378.5 | 543.9 | 6.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,878.0 | 1,106.0 | 6.22× faster |
| in-place right shift | 3 elements | 891.0 | 143.0 | 6.23× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,367.5 | 2,946.8 | 6.23× faster |
| ones like | 3 elements | 1,027.6 | 164.7 | 6.24× faster |
| in-place mod | 3 elements | 875.5 | 140.0 | 6.25× faster |
| sum | 1,024 elements | 1,585.8 | 253.1 | 6.27× faster |
| round | 3 elements | 905.8 | 144.0 | 6.29× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,330.0 | 686.0 | 6.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,886.0 | 1,088.5 | 6.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,262.0 | 357.0 | 6.34× faster |
| inner | 3 elements | 750.8 | 118.4 | 6.34× faster |
| hstack | 3 elements | 1,210.8 | 190.7 | 6.35× faster |
| isclose | 1,024 elements | 16,738.8 | 2,633.9 | 6.36× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,621.4 | 10,606.6 | 6.38× faster |
| Array method: mean | 3 elements | 1,930.8 | 302.6 | 6.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,666.0 | 1,357.5 | 6.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,778.0 | 591.5 | 6.39× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,068.3 | 636.9 | 6.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,034.5 | 631.5 | 6.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,687.0 | 1,359.0 | 6.39× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,210.8 | 345.7 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,525.5 | 1,332.5 | 6.40× faster |
| 2D vector cross product | pre-existing rows | 456.1 | 70.9 | 6.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,529.0 | 1,323.5 | 6.44× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,018.4 | 466.5 | 6.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,092.5 | 1,080.5 | 6.56× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,654.7 | 10,446.1 | 6.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,798.5 | 576.0 | 6.59× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,850.5 | 280.6 | 6.59× faster |
| zeros like | 1,024 elements | 1,222.6 | 185.1 | 6.61× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,779.6 | 269.0 | 6.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,057.0 | 612.0 | 6.63× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,120.5 | 621.5 | 6.63× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,439.5 | 216.7 | 6.64× faster |
| tile | 1,024 elements | 2,767.6 | 415.3 | 6.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,442.0 | 365.0 | 6.69× faster |
| linspace | 1,024 elements | 5,071.2 | 753.0 | 6.73× faster |
| Output reuse: sum | 8 × 3, float64 | 1,884.4 | 279.8 | 6.73× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,207.5 | 772.9 | 6.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,237.0 | 1,667.5 | 6.74× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,005.5 | 594.0 | 6.74× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,440.2 | 954.3 | 6.75× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,205.5 | 1,942.5 | 6.80× faster |
| cumsum | 3 elements | 1,297.7 | 189.8 | 6.84× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,170.0 | 317.0 | 6.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,030.0 | 585.0 | 6.89× faster |
| mod | 1,024 elements | 8,040.2 | 1,167.0 | 6.89× faster |
| fromiter | 1,024 elements | 38,245.9 | 5,547.8 | 6.89× faster |
| remainder | 1,024 elements | 8,049.3 | 1,167.3 | 6.90× faster |
| Output reuse: amin | 512 × 3, float64 | 18,921.7 | 2,738.3 | 6.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,864.5 | 414.0 | 6.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,344.0 | 335.5 | 6.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,424.0 | 346.5 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,099.5 | 586.0 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,109.5 | 586.0 | 7.01× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,421.7 | 202.4 | 7.02× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,411.6 | 626.5 | 7.04× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,218.0 | 314.0 | 7.06× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,492.8 | 494.2 | 7.07× faster |
| Output reuse: prod | 512 × 3, float64 | 8,640.6 | 1,219.1 | 7.09× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,484.2 | 490.0 | 7.11× faster |
| Output reuse: take | 8 × 3, float64 | 1,486.5 | 208.8 | 7.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,738.0 | 1,085.0 | 7.13× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,953.0 | 554.0 | 7.14× faster |
| ravel multi index | 1,024 elements | 5,828.0 | 816.0 | 7.14× faster |
| indices | 2 × 2 | 2,253.3 | 315.0 | 7.15× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,322.2 | 603.8 | 7.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,770.0 | 1,083.5 | 7.17× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,081.5 | 1,125.5 | 7.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,782.0 | 525.5 | 7.20× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,621.0 | 2,445.5 | 7.21× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,171.3 | 1,270.0 | 7.22× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,243.5 | 310.5 | 7.23× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,812.0 | 389.0 | 7.23× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,818.8 | 2,739.4 | 7.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,702.5 | 649.0 | 7.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,796.5 | 385.0 | 7.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,786.4 | 2,716.8 | 7.28× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,810.9 | 8,615.4 | 7.29× faster |
| ones | 3 elements | 775.1 | 106.3 | 7.29× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,630.1 | 222.8 | 7.32× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,281.5 | 310.5 | 7.35× faster |
| random.uniform | 3 elements | 1,707.4 | 232.1 | 7.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,769.5 | 375.5 | 7.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,510.0 | 340.0 | 7.38× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,772.4 | 239.7 | 7.39× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,183.5 | 294.5 | 7.41× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,418.5 | 326.0 | 7.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,881.5 | 387.0 | 7.45× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,776.5 | 372.5 | 7.45× faster |
| dot | 3 elements | 519.0 | 69.6 | 7.46× faster |
| Output reuse: prod | 8 × 3, float64 | 1,865.4 | 250.1 | 7.46× faster |
| 3D vector dot product | pre-existing rows | 522.0 | 69.9 | 7.47× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,096.0 | 414.0 | 7.48× faster |
| Output reuse: amax | 512 × 3, float64 | 18,857.2 | 2,521.3 | 7.48× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,858.9 | 248.3 | 7.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,975.5 | 397.0 | 7.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,643.5 | 352.5 | 7.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,841.0 | 378.5 | 7.51× faster |
| 2D vector dot product | pre-existing rows | 521.4 | 69.3 | 7.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,512.7 | 465.5 | 7.55× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,129.7 | 3,595.1 | 7.55× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,649.0 | 218.5 | 7.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,738.0 | 627.0 | 7.56× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,261.5 | 299.0 | 7.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,149.5 | 283.0 | 7.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,111.5 | 276.5 | 7.64× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,883.0 | 246.0 | 7.65× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,427.0 | 316.5 | 7.67× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,291.9 | 559.2 | 7.68× faster |
| zeros like | 3 elements | 903.5 | 117.4 | 7.70× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,759.1 | 1,136.4 | 7.71× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,259.9 | 293.1 | 7.71× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,623.5 | 597.0 | 7.74× faster |
| clip | 3 elements | 1,720.1 | 221.7 | 7.76× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,923.0 | 634.5 | 7.76× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,925.6 | 247.8 | 7.77× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,910.5 | 374.5 | 7.77× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,266.0 | 291.5 | 7.77× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,665.0 | 342.5 | 7.78× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,221.5 | 285.5 | 7.78× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,552.5 | 328.0 | 7.78× faster |
| Output reuse: all | 8 × 3, float64 | 1,894.5 | 242.9 | 7.80× faster |
| Output reuse: amax | 8 × 3, float64 | 2,100.8 | 269.2 | 7.80× faster |
| Output reuse: amin | 8 × 3, float64 | 2,139.2 | 273.5 | 7.82× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 40,449.2 | 5,163.4 | 7.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,119.5 | 270.5 | 7.84× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,551.0 | 325.5 | 7.84× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,197.5 | 3,970.7 | 7.86× faster |
| mean | 1,024 elements | 2,529.1 | 320.8 | 7.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,678.0 | 593.0 | 7.89× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,240.4 | 157.0 | 7.90× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,629.0 | 1,974.5 | 7.92× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,887.8 | 238.1 | 7.93× faster |
| isneginf | 3 elements | 1,263.0 | 159.2 | 7.93× faster |
| var | 1,024 elements | 10,637.8 | 1,339.1 | 7.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,392.0 | 174.9 | 7.96× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,748.0 | 596.5 | 7.96× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,478.0 | 311.0 | 7.97× faster |
| unique: return index | 8 elements | 4,499.8 | 564.7 | 7.97× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,664.5 | 2,716.0 | 7.98× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,268.5 | 284.0 | 7.99× faster |
| std | 1,024 elements | 11,059.8 | 1,382.8 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,792.0 | 347.5 | 8.03× faster |
| Arguments: unique options | 512 elements | 31,158.1 | 3,876.4 | 8.04× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,847.5 | 354.0 | 8.04× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,581.0 | 3,298.0 | 8.06× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,513.5 | 311.0 | 8.08× faster |
| linspace: dtype=int64 | 8 samples | 5,390.3 | 666.7 | 8.09× faster |
| prod | 3 elements | 1,241.2 | 153.3 | 8.10× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,951.4 | 241.0 | 8.10× faster |
| Output reuse: any | 8 × 3, float64 | 1,917.9 | 236.4 | 8.11× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 70,271.5 | 8,650.0 | 8.12× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,354.0 | 289.5 | 8.13× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,440.0 | 300.0 | 8.13× faster |
| diagflat | 32 elements | 4,296.9 | 526.6 | 8.16× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 2,749.2 | 334.9 | 8.21× faster |
| cumprod | 3 elements | 1,201.3 | 146.3 | 8.21× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,309.5 | 1,852.5 | 8.26× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,377.0 | 286.5 | 8.30× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,637.9 | 196.9 | 8.32× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,239.6 | 2,428.9 | 8.33× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,233.9 | 385.8 | 8.38× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,879.2 | 577.7 | 8.45× faster |
| operator.divmod | 1,024 elements | 10,167.0 | 1,200.2 | 8.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,111.0 | 367.0 | 8.48× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,569.0 | 184.1 | 8.52× faster |
| any | 3 elements | 1,735.9 | 203.3 | 8.54× faster |
| integer divmod | 1,024 elements, int64 | 10,123.5 | 1,185.4 | 8.54× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,628.0 | 3,347.5 | 8.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,958.5 | 579.0 | 8.56× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,181.5 | 605.0 | 8.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,407.0 | 280.5 | 8.58× faster |
| diagflat | 3 elements | 3,685.5 | 427.8 | 8.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,485.5 | 288.5 | 8.62× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,488.5 | 288.5 | 8.63× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,876.8 | 565.3 | 8.63× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,090.5 | 242.0 | 8.64× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,862.0 | 328.0 | 8.73× faster |
| squared length | 3 elements | 563.6 | 64.5 | 8.74× faster |
| 2D vector squared length | pre-existing rows | 562.9 | 64.3 | 8.75× faster |
| linalg.det | 3 × 3 | 2,307.7 | 263.6 | 8.75× faster |
| 3D vector squared length | pre-existing rows | 563.8 | 64.4 | 8.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,474.5 | 281.5 | 8.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,295.0 | 602.0 | 8.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,170.0 | 586.5 | 8.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,121.5 | 354.0 | 8.82× faster |
| determinant | 3 × 3 | 2,328.2 | 263.4 | 8.84× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,455.0 | 7,050.3 | 8.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,081.0 | 572.0 | 8.88× faster |
| linspace: dtype=float64 | 8 samples | 4,525.2 | 507.7 | 8.91× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,125.5 | 349.0 | 8.96× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,463.0 | 274.5 | 8.97× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.5 | 244.0 | 9.02× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,624.5 | 623.5 | 9.02× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,375.3 | 2,144.1 | 9.04× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,503.5 | 277.0 | 9.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,694.2 | 2,829.0 | 9.08× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,125.5 | 234.0 | 9.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,487.0 | 273.0 | 9.11× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,275.6 | 2,214.4 | 9.16× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,451.0 | 594.5 | 9.17× faster |
| linspace: dtype=bool | 8 samples | 5,011.7 | 545.8 | 9.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,902.5 | 316.0 | 9.19× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,265.5 | 246.0 | 9.21× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,844.3 | 2,151.5 | 9.22× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,216.0 | 3,013.5 | 9.36× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,853.1 | 518.1 | 9.37× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 2,266.6 | 238.6 | 9.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,230.5 | 234.0 | 9.53× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,384.0 | 250.0 | 9.54× faster |
| Output reuse: all | 512 × 3, float64 | 8,444.7 | 885.4 | 9.54× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,769.6 | 604.6 | 9.54× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,561.7 | 267.8 | 9.57× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,882.6 | 195.5 | 9.63× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,708.3 | 175.8 | 9.72× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 241.0 | 9.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,037.5 | 310.5 | 9.78× faster |
| linspace: endpoint=False | 8 samples | 3,839.2 | 391.9 | 9.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,409.5 | 245.0 | 9.83× faster |
| isposinf | 3 elements | 1,582.1 | 160.6 | 9.85× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,572.1 | 158.9 | 9.89× faster |
| any | 1,024 elements | 2,033.2 | 203.0 | 10.02× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,387.5 | 238.0 | 10.03× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,177.1 | 214.9 | 10.13× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,898.8 | 285.8 | 10.14× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,779.8 | 273.6 | 10.16× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,847.9 | 279.7 | 10.18× faster |
| Output reuse: any | 512 × 3, float64 | 7,549.4 | 737.4 | 10.24× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,022.6 | 195.6 | 10.34× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,172.5 | 1,451.5 | 10.45× faster |
| linspace: retstep=True | 8 samples | 4,279.3 | 407.7 | 10.50× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,642.4 | 343.0 | 10.62× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,729.4 | 347.8 | 10.72× faster |
| amax | 3 elements | 1,212.4 | 111.9 | 10.83× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,952.5 | 1,654.1 | 10.85× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,746.0 | 1,170.0 | 10.89× faster |
| allclose | 1,024 elements | 19,061.4 | 1,743.8 | 10.93× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,023.7 | 276.1 | 10.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,283.5 | 1,391.0 | 10.99× faster |
| sum | 3 elements | 1,254.0 | 113.1 | 11.09× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,434.2 | 665.2 | 11.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,506.0 | 1,111.0 | 11.26× faster |
| amin | 3 elements | 1,248.6 | 110.7 | 11.28× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,484.0 | 567.8 | 11.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,550.0 | 1,086.5 | 11.55× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,000.4 | 256.4 | 11.70× faster |
| tile | 3 elements | 2,259.9 | 192.3 | 11.75× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,579.3 | 5,066.6 | 11.96× faster |
| mean | 3 elements | 2,167.1 | 180.1 | 12.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,472.5 | 1,118.5 | 12.05× faster |
| roll | 1,024 elements | 6,117.5 | 506.0 | 12.09× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,742.7 | 5,017.1 | 12.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,625.0 | 1,117.0 | 12.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,724.5 | 1,036.5 | 12.28× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,680.8 | 217.8 | 12.31× faster |
| integer remainder | 1,024 elements, int64 | 8,366.0 | 676.9 | 12.36× faster |
| integer mod | 1,024 elements, int64 | 8,358.7 | 672.4 | 12.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,684.0 | 376.5 | 12.44× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,141.4 | 5,065.6 | 12.46× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 62,056.4 | 4,978.2 | 12.47× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,462.7 | 5,066.3 | 12.53× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,892.4 | 5,029.8 | 12.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,482.0 | 1,058.5 | 12.74× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,961.8 | 5,018.4 | 12.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,582.5 | 1,063.0 | 12.78× faster |
| distance | 3 elements | 1,469.8 | 115.0 | 12.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,391.5 | 655.6 | 12.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,967.0 | 387.5 | 12.82× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,825.7 | 2,855.1 | 12.90× faster |
| 3D vector squared distance | pre-existing rows | 953.5 | 73.9 | 12.90× faster |
| 3D vector distance | pre-existing rows | 1,485.3 | 115.0 | 12.92× faster |
| squared distance | 3 elements | 960.4 | 74.0 | 12.98× faster |
| 2D vector distance | pre-existing rows | 1,487.6 | 114.2 | 13.03× faster |
| linalg.norm | 3 elements | 1,021.6 | 78.4 | 13.03× faster |
| argwhere | 3 elements | 1,944.1 | 148.7 | 13.07× faster |
| 3D vector length (norm) | pre-existing rows | 1,026.9 | 78.5 | 13.08× faster |
| 2D vector squared distance | pre-existing rows | 953.2 | 72.8 | 13.09× faster |
| integer floor divide | 1,024 elements, int64 | 8,328.5 | 631.0 | 13.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,765.5 | 361.0 | 13.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,868.0 | 1,126.0 | 13.20× faster |
| operator.floordiv | 1,024 elements | 8,280.9 | 620.1 | 13.35× faster |
| nansum | 1,024 elements, finite/NaN | 7,319.6 | 548.0 | 13.36× faster |
| all | 3 elements | 1,673.7 | 125.2 | 13.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,889.0 | 1,113.0 | 13.38× faster |
| 2D vector length (norm) | pre-existing rows | 1,045.6 | 77.7 | 13.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,808.0 | 353.0 | 13.62× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,914.8 | 1,153.9 | 13.79× faster |
| random.seed | seed value | 1,367.4 | 98.8 | 13.84× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,915.0 | 4,545.7 | 13.84× faster |
| unique: axis=0, return counts | 512 × 2 | 196,342.5 | 14,003.3 | 14.02× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,355.5 | 167.9 | 14.03× faster |
| random.randint | 3 elements | 4,048.7 | 286.8 | 14.12× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,858.2 | 202.3 | 14.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,682.5 | 331.0 | 14.15× faster |
| unique with inverse indices | 512 elements, float64, reversed | 31,211.5 | 2,199.5 | 14.19× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,159.2 | 4,504.8 | 14.24× faster |
| Output reuse: mean | 8 × 3, float64 | 4,061.6 | 281.8 | 14.41× faster |
| normalize | 3 elements | 1,682.3 | 116.4 | 14.45× faster |
| unravel index | 1,024 elements | 15,642.3 | 1,080.3 | 14.48× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,355.6 | 1,539.7 | 14.52× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,329.6 | 911.1 | 14.63× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,694.1 | 18,595.5 | 14.66× faster |
| 3D vector normalization | pre-existing rows | 1,730.0 | 117.6 | 14.71× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 29,805.0 | 2,016.0 | 14.78× faster |
| unique: axis=0, return index | 512 × 2 | 204,596.2 | 13,826.6 | 14.80× faster |
| 2D vector normalization | pre-existing rows | 1,746.7 | 115.8 | 15.08× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,722.2 | 4,548.6 | 15.11× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,839.0 | 318.5 | 15.19× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,696.5 | 1,880.5 | 15.26× faster |
| roll | 3 elements | 5,503.9 | 360.6 | 15.26× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,731.5 | 1,873.0 | 15.34× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,477.7 | 4,504.1 | 15.43× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,002.8 | 321.6 | 15.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,825.5 | 760.0 | 15.56× faster |
| linspace | 3 elements | 3,910.9 | 250.5 | 15.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,232.0 | 781.0 | 15.66× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 227,214.3 | 14,484.8 | 15.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,808.0 | 742.0 | 15.91× faster |
| Output reuse: var | 8 × 3, float64 | 9,904.4 | 622.3 | 15.92× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,985.4 | 311.8 | 15.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,702.5 | 231.0 | 16.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,029.0 | 749.0 | 16.06× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,744.5 | 357.5 | 16.07× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,024.1 | 183.3 | 16.50× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,856.0 | 3,702.1 | 16.71× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,255.0 | 3,650.6 | 16.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,994.0 | 763.5 | 17.02× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,523.2 | 3,672.7 | 17.02× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,946.0 | 348.5 | 17.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,972.5 | 231.5 | 17.16× faster |
| unique: return counts | 8 elements | 8,530.6 | 496.6 | 17.18× faster |
| unique | 1,024 elements | 10,068.0 | 585.4 | 17.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,034.5 | 755.5 | 17.25× faster |
| Output reuse: std | 8 × 3, float64 | 10,532.7 | 609.8 | 17.27× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,432.4 | 3,610.2 | 17.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,080.5 | 753.0 | 17.37× faster |
| nanmin | 3 elements, finite/NaN | 2,367.6 | 133.9 | 17.68× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,757.1 | 268.8 | 17.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,601.5 | 313.5 | 17.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,157.0 | 735.0 | 17.90× faster |
| Arguments: unique equal nan | 8 elements | 8,347.2 | 462.3 | 18.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,193.0 | 231.5 | 18.11× faster |
| nanmax | 3 elements, finite/NaN | 2,442.6 | 134.3 | 18.19× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 4,917.1 | 266.6 | 18.44× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,180.2 | 766.3 | 18.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,765.5 | 307.5 | 18.75× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 32,490.9 | 1,628.8 | 19.95× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,159.2 | 495.6 | 20.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,268.0 | 1,176.5 | 20.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,985.0 | 522.0 | 21.04× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,803.5 | 1,168.0 | 21.24× faster |
| Array protocol: contains | 3 int64 elements | 1,439.9 | 67.7 | 21.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,518.5 | 537.0 | 21.45× faster |
| Arguments: var correction | 8 × 3, float64 | 10,035.3 | 465.4 | 21.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,037.5 | 506.5 | 21.79× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,795.7 | 813.6 | 21.87× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,828.4 | 489.2 | 22.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,487.0 | 497.0 | 23.11× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,899.7 | 420.5 | 23.54× faster |
| nansum | 3 elements, finite/NaN | 3,285.2 | 138.2 | 23.77× faster |
| Arguments: unique options | 8 elements | 18,058.2 | 751.8 | 24.02× faster |
| Arguments: std correction | 8 × 3, float64 | 10,578.2 | 437.7 | 24.17× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,569.5 | 426.8 | 24.76× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,479.0 | 492.0 | 25.36× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,512.5 | 491.5 | 25.46× faster |
| isclose | 3 elements | 13,120.8 | 507.0 | 25.88× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,945.8 | 2,195.8 | 26.39× faster |
| in-place mod | 1,024 elements | 9,069.0 | 334.0 | 27.15× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,739.4 | 2,155.6 | 27.25× faster |
| unique | 3 elements | 7,393.0 | 269.9 | 27.39× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,041.5 | 507.5 | 27.67× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,225.9 | 2,104.4 | 27.67× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,917.5 | 493.5 | 28.20× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,356.2 | 2,073.2 | 28.63× faster |
| allclose | 3 elements | 14,952.5 | 340.9 | 43.86× faster |
| std | 3 elements | 9,398.6 | 199.3 | 47.16× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,105.6 | 885.4 | 47.56× faster |
| unique: axis=0, return index | 8 × 2 | 32,423.6 | 678.3 | 47.80× faster |
| unique: axis=0, return counts | 8 × 2 | 38,271.8 | 693.9 | 55.15× faster |
| var | 3 elements | 8,513.8 | 154.3 | 55.18× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,863.2 | 876.4 | 58.04× faster |
| cross | 3 elements | 14,418.2 | 123.0 | 117.22× faster |
| 3D vector cross product | pre-existing rows | 14,673.3 | 123.0 | 119.30× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 29,971.2 | 244.8 | 122.43× faster |
| Array protocol: repr | 3 int64 elements | 18,904.6 | 100.4 | 188.29× faster |
| coplanar | 4 points | 20,077.5 | 68.4 | 293.53× faster |
| coplanar | 1,024 points | 1,097,169.5 | 1,698.1 | 646.12× faster |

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

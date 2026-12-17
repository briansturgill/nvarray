# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-16 17:36 MST on **bill**

**4250 benchmark measurements** · **2125 NumPy comparisons**

nvarray faster than NumPy: **2088/2125**
Median nvarray vs NumPy: **3.25× faster** · Average nvarray vs NumPy: **5.57× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 15,780.2 | 28,782.9 | 1.82× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 625.0 | 965.5 | 1.54× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 9,773.6 | 14,106.2 | 1.44× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 708.5 | 916.5 | 1.29× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 12,193.2 | 15,628.7 | 1.28× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 10,533.7 | 13,181.2 | 1.25× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 527.0 | 645.0 | 1.22× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 8,842.6 | 10,813.7 | 1.22× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 699.0 | 853.5 | 1.22× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 556.0 | 673.5 | 1.21× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 551.5 | 666.5 | 1.21× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 9,194.6 | 11,033.2 | 1.20× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 519.0 | 622.5 | 1.20× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 717.0 | 854.5 | 1.19× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 9,127.6 | 10,832.2 | 1.19× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 13,476.7 | 15,846.2 | 1.18× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 552.5 | 645.5 | 1.17× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 9,521.1 | 10,930.2 | 1.15× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 9,375.6 | 10,756.2 | 1.15× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 9,713.1 | 11,070.7 | 1.14× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 9,590.6 | 10,900.2 | 1.14× slower |
| Strided predicates: isnan **NumPy wins** | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,510.6 | 3,954.1 | 1.13× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 9,628.1 | 10,511.2 | 1.09× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 10,102.6 | 10,810.2 | 1.07× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 597.5 | 636.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 121.0 | 128.5 | 1.06× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,461.1 | 6,835.1 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 122.5 | 129.5 | 1.06× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 21,510.3 | 22,730.3 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 120.0 | 126.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 120.0 | 126.5 | 1.05× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 10,224.6 | 10,700.2 | 1.05× slower |
| Column-major output: bitwise xor **NumPy wins** | 128 × 256, int64, transposed | 12,991.2 | 13,211.2 | 1.02× slower |
| divmod **NumPy wins** | 1,024 elements | 9,508.5 | 9,649.7 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 77.7 | 78.4 | 1.01× slower |
| Column-major output: bitwise and **NumPy wins** | 128 × 256, int64, transposed | 12,935.2 | 13,015.7 | 1.01× slower |
| Column-major output: bitwise or **NumPy wins** | 128 × 256, int64, transposed | 13,089.7 | 13,134.2 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 79.3 | 79.2 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 21,415.3 | 21,340.3 | 1.00× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 9,393.1 | 9,332.1 | 1.01× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 22,972.3 | 22,742.8 | 1.01× faster |
| Array method: tolist | 1,024 elements | 25,334.4 | 24,646.3 | 1.03× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 22,654.8 | 22,016.8 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 268.6 | 260.2 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 134,360.9 | 129,852.9 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 113,418.1 | 107,908.5 | 1.05× faster |
| Arguments: asarray copy | 512 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 9,705.6 | 9,150.1 | 1.06× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,172.1 | 8,535.1 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 432.6 | 400.5 | 1.08× faster |
| Array method: reshape | 1,024 elements | 261.1 | 240.4 | 1.09× faster |
| Array method: transpose | 3 elements | 308.5 | 283.5 | 1.09× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 570.0 | 522.5 | 1.09× faster |
| Array method: transpose | 1,024 elements | 316.0 | 288.5 | 1.10× faster |
| Array method: tolist | 3 elements | 207.3 | 188.8 | 1.10× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 576.5 | 516.5 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Array method: tobytes | 3 elements | 158.8 | 141.5 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 110,001.6 | 97,131.9 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 366.5 | 323.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 89,029.8 | 77,589.1 | 1.15× faster |
| Column-major output: add | 16 × 8, float64, transposed | 614.5 | 526.5 | 1.17× faster |
| Arguments: astype copy | 8 × 3, float64 | 200.0 | 170.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 3,044.8 | 2,568.9 | 1.19× faster |
| random.uniform | 1,024 elements | 8,370.1 | 6,984.1 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 249.0 | 202.5 | 1.23× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,550.1 | 6,940.1 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| Array method: ravel | 3 elements | 185.3 | 150.0 | 1.24× faster |
| square | 3 elements | 416.0 | 333.5 | 1.25× faster |
| Array method: ravel | 1,024 elements | 188.5 | 149.9 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,750.0 | 1,390.0 | 1.26× faster |
| Array method: reshape | 3 elements | 263.3 | 208.6 | 1.26× faster |
| Arguments: empty like shape | 8 × 3, float64 | 480.0 | 380.0 | 1.26× faster |
| Output reuse: sinh | 8 × 3, float64 | 690.0 | 530.0 | 1.30× faster |
| Output reuse: divide | 512 × 3, float64 | 1,500.1 | 1,150.0 | 1.30× faster |
| Output reuse: floor | 512 × 3, float64 | 900.0 | 680.0 | 1.32× faster |
| empty | 1,024 elements | 223.5 | 168.1 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,200.0 | 1.33× faster |
| zeros | 1,024 elements | 305.8 | 228.2 | 1.34× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 22,764.3 | 16,959.7 | 1.34× faster |
| Output reuse: ceil | 512 × 3, float64 | 900.0 | 670.0 | 1.34× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 24,322.8 | 18,010.3 | 1.35× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 582.5 | 430.5 | 1.35× faster |
| nvarray | 3 elements | 200.3 | 147.6 | 1.36× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,836.6 | 4,265.1 | 1.37× faster |
| Output reuse: square | 8 × 3, float64 | 440.0 | 320.1 | 1.37× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,010.2 | 8,665.1 | 1.39× faster |
| Output reuse: cos | 8 × 3, float64 | 545.0 | 390.0 | 1.40× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 35,794.0 | 25,447.4 | 1.41× faster |
| empty | 3 elements | 200.2 | 142.2 | 1.41× faster |
| iterable | 1,024 elements | 180.5 | 128.0 | 1.41× faster |
| zeros | 3 elements | 204.1 | 144.5 | 1.41× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 23,174.3 | 16,363.2 | 1.42× faster |
| subtract | 1,024 elements | 761.9 | 537.7 | 1.42× faster |
| Arguments: bincount weights | 512 elements | 1,100.0 | 770.1 | 1.43× faster |
| Output reuse: negative | 512 × 3, float64 | 800.0 | 560.0 | 1.43× faster |
| Output reuse: trunc | 8 × 3, float64 | 465.0 | 325.0 | 1.43× faster |
| sqrt | 1,024 elements | 1,138.6 | 794.9 | 1.43× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,427.6 | 2,389.9 | 1.43× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,320.2 | 9,950.1 | 1.44× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,315.2 | 9,935.1 | 1.44× faster |
| float64 | scalar 3 | 204.0 | 141.0 | 1.45× faster |
| float64 | scalar 1,024 | 203.5 | 140.5 | 1.45× faster |
| isfinite | 1,024 elements | 692.0 | 476.5 | 1.45× faster |
| floor | 1,024 elements | 682.1 | 468.0 | 1.46× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,927.1 | 2,692.0 | 1.46× faster |
| iterable | 3 elements | 178.0 | 121.5 | 1.47× faster |
| Output reuse: floor divide | 8 × 3, float64 | 850.0 | 580.0 | 1.47× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 584.5 | 398.0 | 1.47× faster |
| ceil | 1,024 elements | 683.1 | 465.0 | 1.47× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 9,218.1 | 6,261.6 | 1.47× faster |
| Output reuse: arccos | 8 × 3, float64 | 590.0 | 400.0 | 1.48× faster |
| Column-major output: add | 128 × 256, float64, transposed | 21,698.3 | 14,659.2 | 1.48× faster |
| bool | scalar 1,024 | 314.5 | 212.0 | 1.48× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 865.0 | 582.5 | 1.48× faster |
| Output reuse: sin | 8 × 3, float64 | 580.0 | 390.0 | 1.49× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 22,039.8 | 14,791.7 | 1.49× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 558.5 | 373.0 | 1.50× faster |
| add | 3 elements | 406.1 | 271.1 | 1.50× faster |
| Column-major output: add | 16 × 8, int64, transposed | 567.0 | 377.5 | 1.50× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 26,290.9 | 17,336.7 | 1.52× faster |
| integer subtract | 1,024 elements, int64 | 749.5 | 494.2 | 1.52× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 601.5 | 396.5 | 1.52× faster |
| Output reuse: abs | 512 × 3, float64 | 850.1 | 560.1 | 1.52× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,683.5 | 1,766.5 | 1.52× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 23,047.8 | 15,105.2 | 1.53× faster |
| Column-major output: less | 16 × 8, float64, transposed | 571.0 | 373.5 | 1.53× faster |
| multiply | 3 elements | 403.8 | 263.5 | 1.53× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 575.5 | 373.0 | 1.54× faster |
| Output reuse: power | 8 × 3, float64 | 990.1 | 640.0 | 1.55× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 585.0 | 378.0 | 1.55× faster |
| subtract | 3 elements | 400.9 | 257.4 | 1.56× faster |
| log1p | 3 elements | 417.0 | 266.0 | 1.57× faster |
| array | 3 elements | 352.8 | 224.9 | 1.57× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 586.5 | 370.0 | 1.59× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,080.1 | 680.0 | 1.59× faster |
| Output reuse: tan | 8 × 3, float64 | 620.0 | 390.0 | 1.59× faster |
| divide | 1,024 elements | 963.1 | 605.4 | 1.59× faster |
| integer true divide | 1,024 elements, int64 | 2,587.2 | 1,623.0 | 1.59× faster |
| not equal | 1,024 elements | 615.8 | 385.6 | 1.60× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 915.0 | 570.0 | 1.61× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,445.1 | 900.0 | 1.61× faster |
| equal | 1,024 elements | 623.5 | 388.0 | 1.61× faster |
| true divide | 1,024 elements | 964.7 | 599.8 | 1.61× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 604.5 | 375.5 | 1.61× faster |
| nvarray | 1,024 elements | 337.6 | 209.4 | 1.61× faster |
| sqrt out | 512 elements | 970.0 | 600.0 | 1.62× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,562.7 | 1,580.1 | 1.62× faster |
| 3D vector component-wise multiplication | pre-existing rows | 458.7 | 281.8 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 22,300.5 | 13,650.0 | 1.63× faster |
| hypot | 1,024 elements | 10,161.6 | 6,202.7 | 1.64× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,100.0 | 670.0 | 1.64× faster |
| 3D vector addition | pre-existing rows | 447.7 | 271.7 | 1.65× faster |
| arctan | 3 elements | 377.0 | 228.0 | 1.65× faster |
| integer add | 1,024 elements, int64 | 718.1 | 433.4 | 1.66× faster |
| integer divide | 1,024 elements, int64 | 2,736.4 | 1,648.5 | 1.66× faster |
| degrees | 3 elements | 381.4 | 229.5 | 1.66× faster |
| Array method: max | 1,024 elements | 855.5 | 514.7 | 1.66× faster |
| 2D vector component-wise multiplication | pre-existing rows | 454.0 | 273.1 | 1.66× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Output reuse: log2 | 8 × 3, float64 | 550.0 | 330.0 | 1.67× faster |
| rad2deg | 3 elements | 382.4 | 229.0 | 1.67× faster |
| 2D vector addition | pre-existing rows | 451.0 | 269.4 | 1.67× faster |
| Output reuse: signbit | 512 × 3, float64 | 720.0 | 430.0 | 1.67× faster |
| Output reuse: add | 512 × 3, float64 | 1,140.0 | 680.0 | 1.68× faster |
| integer negative | 1,024 elements, int64 | 621.6 | 369.5 | 1.68× faster |
| fabs | 3 elements | 412.0 | 244.5 | 1.69× faster |
| Output reuse: log | 8 × 3, float64 | 540.1 | 320.0 | 1.69× faster |
| concatenate | 3 elements | 672.0 | 397.5 | 1.69× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 651.5 | 385.0 | 1.69× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D vector subtraction | pre-existing rows | 450.3 | 265.3 | 1.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Arguments: empty like shape | 512 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,040.0 | 610.0 | 1.70× faster |
| radians | 3 elements | 386.9 | 226.9 | 1.71× faster |
| deg2rad | 3 elements | 383.5 | 224.9 | 1.71× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 4,108.6 | 2,408.5 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| Array method: flatten | 3 elements | 297.2 | 174.1 | 1.71× faster |
| sin out | 8 elements | 480.0 | 280.0 | 1.71× faster |
| Array method: copy | 3 elements | 293.4 | 171.1 | 1.71× faster |
| empty like | 3 elements | 376.5 | 219.5 | 1.72× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,308.3 | 3,089.7 | 1.72× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 57,372.3 | 33,340.0 | 1.72× faster |
| sinh | 3 elements | 431.0 | 250.0 | 1.72× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,900.0 | 1,100.0 | 1.73× faster |
| Output reuse: isinf | 512 × 3, float64 | 760.0 | 440.0 | 1.73× faster |
| Output reuse: remainder | 8 × 3, float64 | 830.0 | 480.0 | 1.73× faster |
| greater | 1,024 elements | 625.4 | 361.5 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 900.0 | 520.0 | 1.73× faster |
| integer add | 3 elements, int64 | 405.1 | 232.8 | 1.74× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: expm1 | 8 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| isinf | 1,024 elements | 671.5 | 382.5 | 1.76× faster |
| logical xor | 3 elements | 408.3 | 231.8 | 1.76× faster |
| arcsinh | 3 elements | 454.5 | 257.0 | 1.77× faster |
| 3D vector subtraction | pre-existing rows | 460.8 | 260.5 | 1.77× faster |
| Output reuse: radians | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| Output reuse: degrees | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| integer multiply | 3 elements, int64 | 404.7 | 228.7 | 1.77× faster |
| random.seed | seed value | 1,694.5 | 957.5 | 1.77× faster |
| log2 | 3 elements | 410.0 | 231.5 | 1.77× faster |
| logical or | 3 elements | 412.6 | 232.6 | 1.77× faster |
| less | 1,024 elements | 630.3 | 354.6 | 1.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,600.0 | 900.0 | 1.78× faster |
| less equal | 1,024 elements | 643.1 | 361.5 | 1.78× faster |
| integer operator.subtract | 1,024 elements, int64 | 776.0 | 436.1 | 1.78× faster |
| Output reuse: arctan | 8 × 3, float64 | 570.0 | 320.0 | 1.78× faster |
| concatenate | 1,024 elements | 1,150.0 | 643.5 | 1.79× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,286.7 | 7,989.6 | 1.79× faster |
| frombuffer.writable | 3 elements | 303.5 | 169.5 | 1.79× faster |
| Output reuse: rint | 512 × 3, float64 | 860.0 | 480.0 | 1.79× faster |
| Output reuse: isfinite | 512 × 3, float64 | 790.0 | 440.0 | 1.80× faster |
| expm1 | 3 elements | 436.5 | 243.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| greater equal | 1,024 elements | 664.5 | 368.4 | 1.80× faster |
| log10 | 3 elements | 435.5 | 241.0 | 1.81× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,520.0 | 840.0 | 1.81× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,875.0 | 1,035.5 | 1.81× faster |
| Array method: astype | 1,024 elements | 921.3 | 507.2 | 1.82× faster |
| Array protocol: unpickle | 3 int64 elements | 4,796.5 | 2,639.4 | 1.82× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,977.6 | 4,389.1 | 1.82× faster |
| Output reuse: arcsin | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: trunc | 512 × 3, float64 | 920.0 | 505.0 | 1.82× faster |
| integer pow | 3 elements, int64 | 405.8 | 221.6 | 1.83× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| interp.unordered | 3 elements | 1,038.5 | 565.5 | 1.84× faster |
| integer operator.negative | 1,024 elements, int64 | 654.2 | 355.1 | 1.84× faster |
| arctan2 | 3 elements | 441.0 | 238.9 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,370.0 | 740.0 | 1.85× faster |
| Array method: min | 1,024 elements | 876.1 | 473.0 | 1.85× faster |
| Output reuse: vecdot | 8 × 3, float64 | 880.0 | 475.0 | 1.85× faster |
| integer mod | 3 elements, int64 | 429.2 | 231.3 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,450.0 | 780.0 | 1.86× faster |
| right shift | 3 elements | 395.6 | 212.8 | 1.86× faster |
| log | 3 elements | 432.5 | 232.5 | 1.86× faster |
| integer floor divide | 3 elements, int64 | 425.4 | 228.3 | 1.86× faster |
| Output reuse: exp | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| integer remainder | 3 elements, int64 | 433.1 | 231.7 | 1.87× faster |
| Arguments: fromiter count | 8 Python integers | 860.0 | 460.0 | 1.87× faster |
| squeeze | 1 × 16 × 64 | 342.0 | 182.5 | 1.87× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,750.0 | 2,000.0 | 1.88× faster |
| where(condition): 1d | 8 elements | 490.0 | 260.0 | 1.88× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,740.0 | 20,000.8 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 900.0 | 1.89× faster |
| negative | 1,024 elements | 663.0 | 350.9 | 1.89× faster |
| integer power | 3 elements, int64 | 408.0 | 215.9 | 1.89× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,850.5 | 1.89× faster |
| rint | 3 elements | 407.0 | 215.0 | 1.89× faster |
| signbit | 1,024 elements | 638.5 | 336.5 | 1.90× faster |
| integer absolute | 1,024 elements, int64 | 677.9 | 356.9 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| integer abs | 1,024 elements, int64 | 683.4 | 359.5 | 1.90× faster |
| integer subtract | 3 elements, int64 | 418.8 | 219.7 | 1.91× faster |
| Output reuse: log10 | 8 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| bitwise and | 3 elements | 408.2 | 213.2 | 1.91× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: square | 512 × 3, float64 | 865.0 | 450.0 | 1.92× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,000.0 | 520.0 | 1.92× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,000.0 | 520.0 | 1.92× faster |
| arcsin | 3 elements | 451.0 | 234.0 | 1.93× faster |
| Output reuse: log2 | 512 × 3, float64 | 7,710.1 | 3,995.0 | 1.93× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,435.1 | 740.0 | 1.94× faster |
| integer less equal | 1,024 elements, int64 | 768.1 | 395.4 | 1.94× faster |
| left shift | 3 elements | 404.7 | 208.3 | 1.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| exp | 3 elements | 459.0 | 235.0 | 1.95× faster |
| ndim | 1,024 elements | 280.5 | 143.5 | 1.95× faster |
| absolute | 1,024 elements | 665.4 | 340.3 | 1.96× faster |
| Output reuse: logical not | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.5 | 2,300.0 | 1.96× faster |
| logical and | 3 elements | 410.4 | 209.7 | 1.96× faster |
| abs | 1,024 elements | 667.8 | 341.0 | 1.96× faster |
| bitwise or | 3 elements | 405.9 | 207.2 | 1.96× faster |
| floor divide | 1,024 elements | 8,713.2 | 4,438.2 | 1.96× faster |
| trunc | 1,024 elements | 772.0 | 393.0 | 1.96× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 570.0 | 290.0 | 1.97× faster |
| integer greater | 1,024 elements, int64 | 733.7 | 372.7 | 1.97× faster |
| integer less | 1,024 elements, int64 | 738.4 | 374.0 | 1.97× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 850.0 | 430.0 | 1.98× faster |
| operator.divmod | 3 elements | 1,021.7 | 516.8 | 1.98× faster |
| fromiter | 3 elements | 797.0 | 403.0 | 1.98× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 60,644.4 | 30,650.9 | 1.98× faster |
| integer greater equal | 1,024 elements, int64 | 728.8 | 367.8 | 1.98× faster |
| frombuffer.writable | 1,024 elements | 333.0 | 168.0 | 1.98× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,716.6 | 4,900.6 | 1.98× faster |
| empty like | 1,024 elements | 429.5 | 216.5 | 1.98× faster |
| size | 3 elements | 316.5 | 159.5 | 1.98× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 59,747.3 | 30,103.4 | 1.98× faster |
| integer operator.absolute | 1,024 elements, int64 | 702.8 | 354.0 | 1.99× faster |
| integer divmod | 3 elements, int64 | 1,025.1 | 516.2 | 1.99× faster |
| ndim | 3 elements | 281.0 | 141.5 | 1.99× faster |
| 3D vector component-wise division | pre-existing rows | 439.1 | 219.9 | 2.00× faster |
| isscalar | 3 elements | 862.0 | 431.5 | 2.00× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,093.7 | 4,048.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,600.0 | 800.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 2,450.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 850.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| sqrt out | 8 elements | 480.0 | 240.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,460.0 | 730.0 | 2.00× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,320.0 | 1,160.0 | 2.00× faster |
| signbit | 3 elements | 429.0 | 214.5 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.5 | 2,000.0 | 2.00× faster |
| interp.periodic | 1,024 elements | 39,239.1 | 19,613.8 | 2.00× faster |
| isnan | 3 elements | 384.5 | 192.0 | 2.00× faster |
| hypot | 3 elements | 429.7 | 214.1 | 2.01× faster |
| integer equal | 3 elements, int64 | 403.9 | 200.9 | 2.01× faster |
| isscalar | 1,024 elements | 930.5 | 462.5 | 2.01× faster |
| size | 1,024 elements | 319.5 | 158.5 | 2.02× faster |
| multiply | 1,024 elements | 826.8 | 409.8 | 2.02× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 565.0 | 280.0 | 2.02× faster |
| isfinite | 3 elements | 415.5 | 205.5 | 2.02× faster |
| integer greater equal | 3 elements, int64 | 386.9 | 191.2 | 2.02× faster |
| isinf | 3 elements | 405.0 | 200.0 | 2.02× faster |
| integer less | 3 elements, int64 | 401.0 | 197.9 | 2.03× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,527.5 | 749.0 | 2.04× faster |
| integer greater | 3 elements, int64 | 406.8 | 199.3 | 2.04× faster |
| bitwise xor | 3 elements | 420.5 | 205.4 | 2.05× faster |
| less | 3 elements | 385.3 | 188.2 | 2.05× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,650.0 | 2,270.0 | 2.05× faster |
| 2D vector component-wise division | pre-existing rows | 444.4 | 216.8 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,000.0 | 2.05× faster |
| log2 | 1,024 elements | 5,651.1 | 2,753.5 | 2.05× faster |
| power | 3 elements | 443.0 | 215.8 | 2.05× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,150.0 | 560.0 | 2.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,800.1 | 1,360.1 | 2.06× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,946.5 | 18,415.8 | 2.06× faster |
| Output reuse: divide | 8 × 3, float64 | 680.0 | 330.0 | 2.06× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 660.0 | 320.0 | 2.06× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| integer operator.add | 3 elements, int64 | 461.5 | 223.5 | 2.06× faster |
| Array method: astype | 3 elements | 415.6 | 201.2 | 2.07× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| integer operator.add | 1,024 elements, int64 | 768.3 | 370.5 | 2.07× faster |
| Output reuse: clip | 512 × 3, float64 | 3,370.1 | 1,625.1 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.5 | 1,900.0 | 2.08× faster |
| pow | 3 elements | 443.9 | 213.3 | 2.08× faster |
| integer minimum | 3 elements, int64 | 405.0 | 194.3 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,570.1 | 2,190.0 | 2.09× faster |
| arccos | 3 elements | 388.6 | 186.2 | 2.09× faster |
| integer operator.less | 1,024 elements, int64 | 754.2 | 361.0 | 2.09× faster |
| copysign | 3 elements | 443.0 | 212.0 | 2.09× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 615.5 | 294.5 | 2.09× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: sign | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| Output reuse: add | 8 × 3, float64 | 690.0 | 330.0 | 2.09× faster |
| Output reuse: multiply | 8 × 3, float64 | 690.0 | 330.0 | 2.09× faster |
| integer operator.greater equal | 1,024 elements, int64 | 743.1 | 355.1 | 2.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 15,500.5 | 7,400.0 | 2.09× faster |
| Arguments: tobytes order | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| integer equal | 1,024 elements, int64 | 680.6 | 324.8 | 2.10× faster |
| integer less equal | 3 elements, int64 | 418.9 | 199.6 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| log1p | 1,024 elements | 6,834.1 | 3,253.1 | 2.10× faster |
| integer operator.greater | 1,024 elements, int64 | 743.4 | 353.5 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 664.3 | 314.9 | 2.11× faster |
| integer operator.remainder | 3 elements, int64 | 471.8 | 223.6 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| Output reuse: isnan | 512 × 3, float64 | 760.0 | 360.0 | 2.11× faster |
| frombuffer | 1,024 elements | 370.5 | 175.5 | 2.11× faster |
| greater | 3 elements | 416.9 | 197.3 | 2.11× faster |
| integer operator.multiply | 3 elements, int64 | 454.0 | 214.5 | 2.12× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 850.0 | 2.12× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 100,835.9 | 47,573.2 | 2.12× faster |
| Output reuse: subtract | 8 × 3, float64 | 700.0 | 330.0 | 2.12× faster |
| Array method: flatten | 1,024 elements | 521.8 | 245.8 | 2.12× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.5 | 800.0 | 2.13× faster |
| integer operator.power | 3 elements, int64 | 445.9 | 209.7 | 2.13× faster |
| maximum | 3 elements | 414.5 | 194.8 | 2.13× faster |
| Output reuse: log | 512 × 3, float64 | 7,365.1 | 3,460.0 | 2.13× faster |
| integer maximum | 3 elements, int64 | 411.5 | 193.2 | 2.13× faster |
| Output reuse: invert | 512 × 3, int64 | 810.1 | 380.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 1,500.0 | 2.13× faster |
| Arguments: transpose axes | 8 × 3, float64 | 640.0 | 300.0 | 2.13× faster |
| rint | 1,024 elements | 795.5 | 372.5 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 761.9 | 356.6 | 2.14× faster |
| true divide | 3 elements | 388.1 | 181.6 | 2.14× faster |
| Arguments: bincount weights | 8 elements | 620.0 | 290.0 | 2.14× faster |
| column stack | 1,024 elements | 3,119.5 | 1,458.5 | 2.14× faster |
| Output reuse: greater | 512 × 3, float64 | 920.0 | 430.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: floor | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Output reuse: isfinite | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Output reuse: abs | 8 × 3, float64 | 450.1 | 210.0 | 2.14× faster |
| floor | 3 elements | 410.3 | 191.2 | 2.15× faster |
| Output reuse: rint | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| sin | 3 elements | 398.7 | 185.4 | 2.15× faster |
| invert | 3 elements | 382.0 | 177.6 | 2.15× faster |
| equal | 3 elements | 422.3 | 196.3 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 650.0 | 2.15× faster |
| Output reuse: less | 512 × 3, float64 | 970.0 | 450.0 | 2.16× faster |
| tan | 3 elements | 404.2 | 187.5 | 2.16× faster |
| minimum | 3 elements | 419.7 | 194.5 | 2.16× faster |
| pow | 1,024 elements | 14,479.2 | 6,708.6 | 2.16× faster |
| bitwise or | 1,024 elements | 760.6 | 352.2 | 2.16× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,220.2 | 4,730.1 | 2.16× faster |
| divide | 3 elements | 387.9 | 179.3 | 2.16× faster |
| power | 1,024 elements | 14,499.7 | 6,697.8 | 2.16× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| integer multiply | 1,024 elements, int64 | 856.0 | 394.7 | 2.17× faster |
| bitwise not | 3 elements | 386.6 | 178.2 | 2.17× faster |
| fmax | 1,024 elements | 925.0 | 425.5 | 2.17× faster |
| atleast 1d | 1,024 elements | 346.5 | 159.0 | 2.18× faster |
| reshape | 1,024 elements | 1,004.0 | 460.5 | 2.18× faster |
| integer negative | 3 elements, int64 | 388.6 | 178.0 | 2.18× faster |
| atleast 1d | 3 elements | 347.5 | 159.0 | 2.19× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 800.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,400.0 | 4,750.5 | 2.19× faster |
| not equal | 3 elements | 431.4 | 197.0 | 2.19× faster |
| less equal | 3 elements | 428.3 | 195.3 | 2.19× faster |
| ceil | 3 elements | 418.1 | 190.6 | 2.19× faster |
| cos | 3 elements | 407.6 | 185.3 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: signbit | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: not equal | 512 × 3, float64 | 990.0 | 450.0 | 2.20× faster |
| fmin | 1,024 elements | 921.0 | 418.5 | 2.20× faster |
| integer not equal | 3 elements, int64 | 437.8 | 198.7 | 2.20× faster |
| bitwise and | 1,024 elements | 770.7 | 349.7 | 2.20× faster |
| Output reuse: equal | 512 × 3, float64 | 970.0 | 440.0 | 2.20× faster |
| Output reuse: sqrt | 8 × 3, float64 | 430.1 | 195.0 | 2.21× faster |
| Array method: all | 1,024 elements | 1,576.5 | 714.5 | 2.21× faster |
| integer not equal | 1,024 elements, int64 | 722.3 | 327.1 | 2.21× faster |
| Array method: copy | 1,024 elements | 526.0 | 238.2 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,400.0 | 2.21× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,550.0 | 700.0 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 465.0 | 210.0 | 2.21× faster |
| bitwise invert | 3 elements | 388.3 | 175.3 | 2.22× faster |
| integer operator.not equal | 3 elements, int64 | 455.1 | 205.4 | 2.22× faster |
| where(condition): 1d | 512 elements | 1,685.0 | 760.0 | 2.22× faster |
| trunc | 3 elements | 441.5 | 199.0 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,000.0 | 900.0 | 2.22× faster |
| integer operator.equal | 3 elements, int64 | 470.2 | 211.0 | 2.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 960.0 | 430.0 | 2.23× faster |
| frombuffer | 3 elements | 356.5 | 159.5 | 2.24× faster |
| operator.left shift | 3 elements | 459.1 | 205.4 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 47,000.5 | 21,000.0 | 2.24× faster |
| sign | 3 elements | 400.2 | 178.7 | 2.24× faster |
| operator.right shift | 3 elements | 455.3 | 203.3 | 2.24× faster |
| atleast 2d | 1,024 elements | 607.5 | 271.0 | 2.24× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 760.8 | 338.9 | 2.24× faster |
| sqrt | 3 elements | 376.1 | 167.4 | 2.25× faster |
| divmod | 3 elements | 1,007.2 | 448.2 | 2.25× faster |
| reshape | 3 elements | 908.5 | 404.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,950.5 | 2,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 47,100.5 | 20,900.0 | 2.25× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,510.0 | 670.0 | 2.25× faster |
| atleast 2d | 3 elements | 583.0 | 258.5 | 2.26× faster |
| floor divide | 3 elements | 427.1 | 189.3 | 2.26× faster |
| operator.floordiv | 3 elements | 476.8 | 211.3 | 2.26× faster |
| greater equal | 3 elements | 446.5 | 197.8 | 2.26× faster |
| expm1 | 1,024 elements | 5,512.6 | 2,441.5 | 2.26× faster |
| integer operator.equal | 1,024 elements, int64 | 731.2 | 323.7 | 2.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 771.7 | 340.7 | 2.27× faster |
| integer abs | 3 elements, int64 | 386.5 | 170.6 | 2.27× faster |
| logical not | 3 elements | 386.1 | 170.4 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 750.0 | 2.27× faster |
| where(condition): 2d | 8 × 2 | 840.0 | 370.0 | 2.27× faster |
| integer operator.subtract | 3 elements, int64 | 473.0 | 207.6 | 2.28× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,169.0 | 513.0 | 2.28× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,650.0 | 9,500.0 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 2,150.0 | 2.28× faster |
| bitwise xor | 1,024 elements | 775.6 | 340.2 | 2.28× faster |
| integer absolute | 3 elements, int64 | 389.4 | 170.8 | 2.28× faster |
| fmin | 3 elements | 472.0 | 207.0 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,750.5 | 4,700.0 | 2.29× faster |
| operator.xor | 1,024 elements | 736.3 | 321.7 | 2.29× faster |
| log | 1,024 elements | 5,460.6 | 2,384.5 | 2.29× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 895.0 | 390.0 | 2.29× faster |
| integer operator.greater | 3 elements, int64 | 421.6 | 183.7 | 2.30× faster |
| integer operator.bitwise or | 3 elements, int64 | 461.6 | 201.1 | 2.30× faster |
| cumprod | 1,024 elements | 5,475.2 | 2,384.5 | 2.30× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,760.0 | 1,200.0 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: ceil | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| integer operator.multiply | 1,024 elements, int64 | 846.9 | 368.1 | 2.30× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,101.0 | 9,601.0 | 2.30× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 650.0 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 650.0 | 2.31× faster |
| integer operator.bitwise and | 3 elements, int64 | 462.1 | 200.2 | 2.31× faster |
| fmin.different | 1,024 elements | 837.0 | 362.5 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| Arguments: astype dtype | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: positive | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 24,101.0 | 10,400.0 | 2.32× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 32,902.0 | 14,152.2 | 2.32× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,581.0 | 1,538.5 | 2.33× faster |
| integer operator.not equal | 1,024 elements, int64 | 730.7 | 313.7 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 900.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| Arguments: transpose axes | 512 × 3, float64 | 700.0 | 300.0 | 2.33× faster |
| add | 1,024 elements | 847.5 | 363.0 | 2.33× faster |
| fmax | 3 elements | 492.5 | 210.5 | 2.34× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 35,369.5 | 15,106.2 | 2.34× faster |
| positive | 3 elements | 396.7 | 169.4 | 2.34× faster |
| Output reuse: fabs | 8 × 3, float64 | 445.0 | 190.0 | 2.34× faster |
| Array protocol: pickle | 3 int64 elements | 7,543.5 | 3,214.2 | 2.35× faster |
| matmul | 1,024 elements | 876.2 | 373.2 | 2.35× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,320.1 | 3,540.1 | 2.35× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,750.0 | 1,170.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 850.0 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| integer positive | 3 elements, int64 | 384.0 | 163.2 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 23,800.0 | 10,100.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D vector absolute value | pre-existing rows | 406.1 | 171.4 | 2.37× faster |
| squared distance | 1,024 elements | 1,800.2 | 758.7 | 2.37× faster |
| operator.xor | 3 elements | 468.8 | 197.5 | 2.37× faster |
| integer operator.less | 3 elements, int64 | 451.6 | 190.2 | 2.37× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,850.0 | 1,200.0 | 2.38× faster |
| 3D vector absolute value | pre-existing rows | 409.1 | 172.2 | 2.38× faster |
| remainder | 3 elements | 418.8 | 175.9 | 2.38× faster |
| absolute | 3 elements | 389.8 | 163.3 | 2.39× faster |
| isnan | 1,024 elements | 662.5 | 276.5 | 2.40× faster |
| abs | 3 elements | 388.9 | 162.3 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 750.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: isnan | 8 × 3, float64 | 480.0 | 200.0 | 2.40× faster |
| Output reuse: isinf | 8 × 3, float64 | 480.0 | 200.0 | 2.40× faster |
| minimum | 1,024 elements | 775.7 | 323.1 | 2.40× faster |
| copysign | 1,024 elements | 1,401.5 | 581.5 | 2.41× faster |
| mod | 3 elements | 425.4 | 176.4 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,700.0 | 2.41× faster |
| integer operator.negative | 3 elements, int64 | 429.3 | 177.7 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,400.0 | 2.42× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,450.0 | 600.0 | 2.42× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,950.5 | 6,600.0 | 2.42× faster |
| Arguments: interp period | 512 elements | 18,100.2 | 7,485.1 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 22,750.5 | 9,400.0 | 2.42× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,950.0 | 7,000.0 | 2.42× faster |
| integer operator.less equal | 3 elements, int64 | 459.4 | 189.4 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| flip | 3 elements | 540.5 | 222.5 | 2.43× faster |
| logical and | 1,024 elements | 1,621.2 | 667.3 | 2.43× faster |
| round.decimals | 3 elements | 3,196.0 | 1,314.0 | 2.43× faster |
| flip | 1,024 elements | 542.5 | 223.0 | 2.43× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,400.0 | 7,150.5 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 31,401.0 | 12,900.0 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 2,300.0 | 2.43× faster |
| maximum | 1,024 elements | 781.2 | 320.5 | 2.44× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,340.1 | 3,420.0 | 2.44× faster |
| integer operator.greater equal | 3 elements, int64 | 455.5 | 186.7 | 2.44× faster |
| shape | 3 elements | 301.5 | 123.5 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 1,800.0 | 2.44× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 994.0 | 406.5 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| bincount | 3 elements | 429.0 | 174.5 | 2.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 22,901.0 | 9,300.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 22,900.0 | 9,300.0 | 2.46× faster |
| shape | 1,024 elements | 301.0 | 122.0 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: invert | 8 × 3, int64 | 470.0 | 190.0 | 2.47× faster |
| square | 1,024 elements | 753.0 | 304.0 | 2.48× faster |
| Array method: prod | 3 elements | 780.0 | 314.5 | 2.48× faster |
| Output reuse: less equal | 512 × 3, float64 | 980.0 | 395.1 | 2.48× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 670.0 | 270.0 | 2.48× faster |
| result type | 3 elements | 262.3 | 105.5 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 32,200.0 | 12,950.5 | 2.49× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,370.0 | 550.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,950.0 | 2.51× faster |
| arcsinh | 1,024 elements | 18,117.8 | 7,205.1 | 2.51× faster |
| result type | 1,024 elements | 263.1 | 104.4 | 2.52× faster |
| invert | 1,024 elements | 617.5 | 244.6 | 2.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.5 | 1,700.0 | 2.53× faster |
| Arguments: take clip | 512 × 3, float64 | 2,935.0 | 1,160.0 | 2.53× faster |
| bool | scalar 3 | 315.0 | 124.0 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,400.0 | 2.54× faster |
| column stack | 3 elements | 2,013.5 | 791.5 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 22,400.0 | 8,800.0 | 2.55× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,660.0 | 1,045.0 | 2.55× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,780.4 | 11,290.2 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| Output reuse: sign | 512 × 3, float64 | 1,740.0 | 680.1 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 24,700.0 | 9,650.5 | 2.56× faster |
| nonzero | 3 elements | 730.0 | 285.0 | 2.56× faster |
| 2D vector negation | pre-existing rows | 458.8 | 179.1 | 2.56× faster |
| integer minimum | 1,024 elements, int64 | 858.2 | 334.9 | 2.56× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,205.0 | 470.0 | 2.56× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 30,980.4 | 12,050.2 | 2.57× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,916.8 | 8,913.1 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,260.0 | 490.0 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,800.5 | 700.0 | 2.57× faster |
| bitwise invert | 1,024 elements | 638.5 | 248.2 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 24,700.0 | 9,600.5 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 31,650.5 | 12,300.0 | 2.57× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,000.0 | 6,600.5 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,900.0 | 2.58× faster |
| squeeze | 1 × 3 | 334.0 | 129.5 | 2.58× faster |
| 3D vector unary plus | pre-existing rows | 451.3 | 174.9 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| where | 1,024 elements | 1,805.4 | 698.8 | 2.58× faster |
| 2D vector unary plus | pre-existing rows | 447.2 | 173.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 33,100.5 | 12,800.5 | 2.59× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 37,620.5 | 14,540.2 | 2.59× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,050.0 | 405.0 | 2.59× faster |
| bitwise not | 1,024 elements | 640.2 | 246.9 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| in-place floor divide | 3 elements | 1,300.0 | 500.0 | 2.60× faster |
| integer operator.invert | 3 elements, int64 | 433.8 | 166.8 | 2.60× faster |
| Output reuse: hypot | 8 × 3, float64 | 860.1 | 330.0 | 2.61× faster |
| 3D vector negation | pre-existing rows | 451.2 | 173.1 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 31,600.0 | 12,100.0 | 2.61× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 6,200.0 | 2.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,300.0 | 2.62× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,240.5 | 474.0 | 2.62× faster |
| logical xor | 1,024 elements | 1,626.5 | 620.2 | 2.62× faster |
| negative | 3 elements | 436.6 | 166.4 | 2.62× faster |
| arctan | 1,024 elements | 6,573.6 | 2,505.0 | 2.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,120.1 | 1,950.0 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,050.5 | 400.0 | 2.63× faster |
| random.randint | 1,024 elements | 14,236.2 | 5,410.1 | 2.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,950.0 | 1,500.0 | 2.63× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,500.0 | 5,500.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.5 | 2,200.0 | 2.64× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 38,630.6 | 14,630.2 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,900.5 | 9,050.5 | 2.64× faster |
| around.decimals | 3 elements | 3,205.0 | 1,213.0 | 2.64× faster |
| integer operator.absolute | 3 elements, int64 | 436.8 | 165.3 | 2.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,400.0 | 2.64× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,330.2 | 3,530.0 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,900.0 | 1,850.0 | 2.65× faster |
| copy | 1,024 elements | 837.5 | 315.5 | 2.65× faster |
| sign | 1,024 elements | 1,237.3 | 466.0 | 2.66× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 6,500.0 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 30,750.5 | 11,550.5 | 2.66× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| in-place right shift | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| arange | 3 elements | 465.1 | 174.3 | 2.67× faster |
| arange | 1,024 elements | 709.7 | 264.4 | 2.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| searchsorted | 1,024 elements | 13,988.7 | 5,209.1 | 2.69× faster |
| arcsin | 1,024 elements | 6,550.1 | 2,437.5 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,800.0 | 5,500.0 | 2.69× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,269.5 | 13,839.2 | 2.69× faster |
| unravel index | 3 elements | 988.0 | 366.5 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 33,850.0 | 12,550.0 | 2.70× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,310.0 | 485.0 | 2.70× faster |
| diagonal | 1 × 3 | 940.5 | 348.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,850.0 | 2.70× faster |
| integer operator.invert | 1,024 elements, int64 | 650.1 | 240.5 | 2.70× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,790.0 | 1,400.0 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,600.5 | 7,600.0 | 2.71× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 23,350.0 | 8,600.5 | 2.71× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 1,800.0 | 2.72× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 260.0 | 2.73× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 710.0 | 260.0 | 2.73× faster |
| transpose | 1 × 3 | 521.5 | 190.5 | 2.74× faster |
| vstack | 1,024 elements | 2,969.5 | 1,084.0 | 2.74× faster |
| normalize | 1,024 elements | 3,237.3 | 1,180.5 | 2.74× faster |
| operator.left shift | 1,024 elements | 776.4 | 283.1 | 2.74× faster |
| integer operator.positive | 3 elements, int64 | 433.9 | 158.0 | 2.75× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,585.1 | 3,490.1 | 2.75× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,720.0 | 990.0 | 2.75× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.1 | 840.0 | 2.75× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 42,431.6 | 15,419.7 | 2.75× faster |
| integer maximum | 1,024 elements, int64 | 908.0 | 329.1 | 2.76× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,300.0 | 2.77× faster |
| operator.right shift | 1,024 elements | 860.8 | 310.7 | 2.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,855.0 | 1,030.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,550.0 | 2.77× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,860.2 | 4,635.0 | 2.77× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,500.0 | 6,300.5 | 2.78× faster |
| right shift | 1,024 elements | 858.6 | 309.0 | 2.78× faster |
| transpose | 16 × 64 | 517.0 | 186.0 | 2.78× faster |
| integer true divide | 3 elements, int64 | 968.2 | 348.1 | 2.78× faster |
| Array method: max | 3 elements | 653.7 | 234.9 | 2.78× faster |
| Output reuse: exp | 512 × 3, float64 | 7,405.1 | 2,660.0 | 2.78× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,408.1 | 2,658.5 | 2.79× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,600.0 | 6,300.0 | 2.79× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 500.0 | 2.80× faster |
| integer divide | 3 elements, int64 | 974.3 | 347.9 | 2.80× faster |
| dot | 1,024 elements | 740.6 | 264.3 | 2.80× faster |
| squared length | 1,024 elements | 772.9 | 275.8 | 2.80× faster |
| diagonal | 32 × 32 | 928.0 | 331.0 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.5 | 550.0 | 2.82× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 777.0 | 275.5 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 1,950.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 30,200.5 | 10,700.0 | 2.82× faster |
| Array method: min | 3 elements | 655.7 | 232.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 30,300.0 | 10,700.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: fmax | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 16,150.5 | 5,700.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,950.5 | 2,100.0 | 2.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,700.5 | 600.0 | 2.83× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,407.0 | 496.0 | 2.84× faster |
| Output reuse: fmin | 8 × 3, float64 | 710.0 | 250.0 | 2.84× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| arccos | 1,024 elements | 6,599.5 | 2,321.0 | 2.84× faster |
| Output reuse: cos | 512 × 3, float64 | 8,620.2 | 3,030.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,450.5 | 10,000.0 | 2.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 487.5 | 171.0 | 2.85× faster |
| count nonzero | 3 elements | 412.5 | 144.5 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,200.0 | 770.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.5 | 1,400.0 | 2.86× faster |
| exp | 1,024 elements | 5,497.1 | 1,923.5 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,450.5 | 10,300.0 | 2.86× faster |
| fmin.different | 3 elements | 413.5 | 144.5 | 2.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,150.5 | 1,100.0 | 2.86× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 22,650.5 | 7,901.0 | 2.87× faster |
| Output reuse: copysign | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Output reuse: positive | 512 × 3, float64 | 1,050.0 | 365.0 | 2.88× faster |
| argmax | 1,024 elements | 1,732.0 | 601.5 | 2.88× faster |
| interp | 3 elements | 937.5 | 325.5 | 2.88× faster |
| logical not | 1,024 elements | 1,099.8 | 381.7 | 2.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 6,300.0 | 2.89× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,140.0 | 740.0 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,450.0 | 500.0 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| outer | 1,024 elements | 12,156.7 | 4,175.6 | 2.91× faster |
| diag | 32 elements | 1,718.5 | 590.0 | 2.91× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,360.0 | 810.0 | 2.91× faster |
| integer positive | 1,024 elements, int64 | 675.2 | 231.7 | 2.91× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,750.5 | 600.0 | 2.92× faster |
| left shift | 1,024 elements | 783.1 | 268.4 | 2.92× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 14,600.0 | 5,000.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 15,500.0 | 5,300.0 | 2.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 2,150.0 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 1,500.0 | 2.93× faster |
| Output reuse: log10 | 512 × 3, float64 | 11,795.2 | 4,020.0 | 2.93× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 948.0 | 323.0 | 2.93× faster |
| operator.matmul | 1,024 elements | 892.0 | 303.5 | 2.94× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,470.0 | 500.0 | 2.94× faster |
| inner | 1,024 elements | 977.5 | 332.0 | 2.94× faster |
| where(condition): 2d | 512 × 2 | 5,960.1 | 2,020.1 | 2.95× faster |
| Output reuse: divmod | 512 × 3, float64 | 13,455.1 | 4,560.0 | 2.95× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 16,250.5 | 5,500.0 | 2.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,348.7 | 456.0 | 2.96× faster |
| intp | scalar 3 | 359.5 | 121.5 | 2.96× faster |
| intp | scalar 1,024 | 359.5 | 121.5 | 2.96× faster |
| interp | 1,024 elements | 6,692.1 | 2,259.5 | 2.96× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,230.0 | 415.0 | 2.96× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,470.0 | 495.0 | 2.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,650.5 | 1,900.0 | 2.97× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 28,550.5 | 9,600.0 | 2.97× faster |
| Output reuse: minimum | 8 × 3, float64 | 700.0 | 235.0 | 2.98× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 807.5 | 271.0 | 2.98× faster |
| fliplr | 1,024 elements | 468.0 | 157.0 | 2.98× faster |
| sort | 3 elements, non-monotonic | 1,036.5 | 347.5 | 2.98× faster |
| fliplr | 3 elements | 458.5 | 153.5 | 2.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,900.5 | 5,300.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,701.0 | 9,900.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,200.0 | 9,700.0 | 3.01× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,800.0 | 930.0 | 3.01× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,320.1 | 770.0 | 3.01× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 16,001.0 | 5,300.0 | 3.02× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 54,317.8 | 17,980.8 | 3.02× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,545.0 | 510.0 | 3.03× faster |
| log10 | 1,024 elements | 8,695.6 | 2,868.5 | 3.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,400.0 | 5,400.0 | 3.04× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,650.0 | 1,200.0 | 3.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 809.1 | 265.8 | 3.04× faster |
| Output reuse: less | 8 × 3, float64 | 670.0 | 220.0 | 3.05× faster |
| integer operator.positive | 1,024 elements, int64 | 681.6 | 223.1 | 3.06× faster |
| vstack | 3 elements | 2,345.5 | 766.5 | 3.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.5 | 1,600.0 | 3.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,050.5 | 2,300.0 | 3.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,800.0 | 4,500.0 | 3.07× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,950.5 | 6,500.0 | 3.07× faster |
| frombuffer.offset | 3 elements | 723.0 | 235.5 | 3.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,880.0 | 610.0 | 3.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,200.5 | 3.08× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,550.0 | 1,800.0 | 3.08× faster |
| random.rand | 3 elements | 748.0 | 242.5 | 3.08× faster |
| Output reuse: not equal | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,050.0 | 9,400.0 | 3.09× faster |
| Output reuse: less equal | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| Output reuse: greater | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,650.5 | 1,500.0 | 3.10× faster |
| Array method: prod | 1,024 elements | 1,983.5 | 639.5 | 3.10× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 737.0 | 237.5 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,450.0 | 3.10× faster |
| frombuffer.offset | 1,024 elements | 724.5 | 233.0 | 3.11× faster |
| integer operator.true divide | 3 elements, int64 | 978.0 | 314.5 | 3.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 15,600.5 | 5,000.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,150.0 | 1,650.0 | 3.12× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,280.1 | 410.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,750.0 | 1,200.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| eye | 2 × 2 | 1,267.5 | 404.5 | 3.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,800.0 | 4,400.0 | 3.14× faster |
| Output reuse: greater equal | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,370.1 | 755.0 | 3.14× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 23,600.0 | 7,500.0 | 3.15× faster |
| Output reuse: stack | 8 × 3, float64 | 2,895.0 | 920.0 | 3.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,100.0 | 1,300.0 | 3.15× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,230.0 | 390.0 | 3.15× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 760.0 | 240.0 | 3.17× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,625.1 | 1,460.0 | 3.17× faster |
| Output reuse: maximum | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,301.0 | 2,300.0 | 3.17× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,424.1 | 13,994.7 | 3.17× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,890.1 | 910.0 | 3.18× faster |
| int64 | scalar 1,024 | 388.0 | 122.0 | 3.18× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,400.0 | 440.0 | 3.18× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| int64 | scalar 3 | 384.0 | 120.5 | 3.19× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 16,900.0 | 5,300.0 | 3.19× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,850.0 | 1,200.0 | 3.21× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 770.0 | 240.0 | 3.21× faster |
| vecdot | 1,024 elements | 893.0 | 277.0 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 17,100.0 | 5,300.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,200.5 | 2,850.5 | 3.23× faster |
| Array method: any | 3 elements | 1,419.5 | 439.5 | 3.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 16,800.0 | 5,200.0 | 3.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| eye | 32 × 32 | 1,623.5 | 502.5 | 3.23× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 808.5 | 250.0 | 3.23× faster |
| Arguments: index range | 512 × 3, float64 | 27,225.3 | 8,395.1 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,300.5 | 7,801.0 | 3.24× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,400.1 | 740.0 | 3.24× faster |
| Array method: sum | 1,024 elements | 950.6 | 292.7 | 3.25× faster |
| sin out | 512 elements | 3,980.1 | 1,225.0 | 3.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 15,800.0 | 4,850.5 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 17,300.0 | 5,300.0 | 3.26× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 15,700.0 | 4,800.0 | 3.27× faster |
| Output reuse: right shift | 8 × 3, int64 | 820.0 | 250.0 | 3.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| array equiv | 1,024 elements | 2,587.5 | 787.5 | 3.29× faster |
| Output reuse: left shift | 8 × 3, int64 | 790.0 | 240.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,700.5 | 3.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 15,500.0 | 4,700.5 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.5 | 1,300.0 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.5 | 1,300.0 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 15,600.0 | 4,700.0 | 3.32× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 22,600.0 | 6,800.0 | 3.32× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,402.8 | 7,025.6 | 3.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 17,000.0 | 5,100.0 | 3.33× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 450.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| in-place power | 1,024 elements | 1,000.0 | 300.0 | 3.33× faster |
| array equal | 1,024 elements | 2,149.5 | 644.0 | 3.34× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,335.2 | 3,090.0 | 3.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,700.0 | 2,900.0 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,700.0 | 2,300.0 | 3.35× faster |
| logical or | 1,024 elements | 1,622.0 | 484.4 | 3.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,850.0 | 550.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,100.0 | 3.36× faster |
| array equiv | 3 elements | 1,922.0 | 570.5 | 3.37× faster |
| Output reuse: clip | 8 × 3, float64 | 2,460.0 | 730.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,500.5 | 4,300.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 15,850.5 | 4,700.0 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 5,915.1 | 1,750.0 | 3.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,200.0 | 3,900.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,600.0 | 4,300.0 | 3.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,600.5 | 3,700.0 | 3.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,450.5 | 1,600.0 | 3.41× faster |
| ptp | 1,024 elements | 3,063.0 | 899.0 | 3.41× faster |
| full | 1,024 elements | 1,143.0 | 335.0 | 3.41× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 18,100.0 | 5,300.0 | 3.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,760.0 | 515.0 | 3.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,540.0 | 450.0 | 3.42× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,020.0 | 590.0 | 3.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 1,400.0 | 3.43× faster |
| cos | 1,024 elements | 6,780.5 | 1,971.7 | 3.44× faster |
| isneginf | 1,024 elements | 2,141.5 | 622.5 | 3.44× faster |
| trace | 32 × 32 | 1,561.5 | 452.0 | 3.45× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 1,300.5 | 3.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| diag | 3 elements | 2,142.0 | 617.5 | 3.47× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 904.0 | 260.0 | 3.48× faster |
| Output reuse: sin | 512 × 3, float64 | 9,275.2 | 2,660.1 | 3.49× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,700.0 | 2,200.5 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 700.0 | 200.0 | 3.50× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,610.0 | 460.0 | 3.50× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,031.9 | 294.8 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,401.0 | 4,100.0 | 3.51× faster |
| broadcast arrays | 3 elements | 1,689.0 | 480.5 | 3.52× faster |
| Arguments: fromiter count | 512 Python integers | 10,335.2 | 2,940.0 | 3.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 18,500.5 | 5,250.5 | 3.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,800.0 | 3,900.0 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 18,400.0 | 5,200.0 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 18,300.0 | 5,150.5 | 3.55× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 450.0 | 3.56× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,600.0 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,900.0 | 3,900.0 | 3.56× faster |
| Array protocol: iter | 3 int64 elements | 768.0 | 215.3 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,850.5 | 3,600.0 | 3.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 18,650.5 | 5,200.0 | 3.59× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,830.0 | 510.0 | 3.59× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,760.1 | 490.0 | 3.59× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,910.0 | 810.0 | 3.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,750.5 | 1,600.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 16,200.5 | 4,500.0 | 3.60× faster |
| broadcast arrays | 1,024 elements | 1,686.5 | 468.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,450.0 | 400.0 | 3.62× faster |
| round.decimals | 1,024 elements | 5,006.1 | 1,379.5 | 3.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 1,100.0 | 3.64× faster |
| trace | 1 × 3 | 1,555.0 | 427.0 | 3.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| ravel multi index | 3 elements | 1,076.0 | 295.0 | 3.65× faster |
| sin | 1,024 elements | 6,600.7 | 1,809.5 | 3.65× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,070.8 | 292.8 | 3.66× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,100.1 | 299.9 | 3.67× faster |
| array equal | 3 elements | 1,620.0 | 441.5 | 3.67× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,560.0 | 970.0 | 3.67× faster |
| degrees | 1,024 elements | 1,762.1 | 479.5 | 3.67× faster |
| fromiter | 1,024 elements | 21,766.8 | 5,916.6 | 3.68× faster |
| around.decimals | 1,024 elements | 5,021.6 | 1,364.5 | 3.68× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,085.7 | 294.1 | 3.69× faster |
| ix  | 1,024 elements | 2,963.0 | 801.1 | 3.70× faster |
| integer operator.power | 1,024 elements, int64 | 2,027.8 | 547.7 | 3.70× faster |
| Output reuse: radians | 512 × 3, float64 | 2,370.1 | 640.0 | 3.70× faster |
| broadcast shapes | 1,024 elements | 1,421.0 | 383.0 | 3.71× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,125.1 | 303.1 | 3.71× faster |
| take | 1,024 elements | 2,489.0 | 670.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,900.0 | 4,000.0 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,065.7 | 285.6 | 3.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,500.0 | 3.73× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,111.2 | 297.6 | 3.73× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,561.6 | 1,754.0 | 3.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 20,600.0 | 5,500.0 | 3.75× faster |
| integer power | 1,024 elements, int64 | 2,064.6 | 551.1 | 3.75× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,200.0 | 3.75× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,600.0 | 960.0 | 3.75× faster |
| stack | 1,024 elements | 3,645.3 | 970.0 | 3.76× faster |
| matmul | 3 elements | 780.6 | 207.2 | 3.77× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,700.0 | 3,900.0 | 3.77× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 18,101.0 | 4,800.0 | 3.77× faster |
| copy | 3 elements | 860.0 | 228.0 | 3.77× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,350.5 | 3,800.0 | 3.78× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,600.0 | 3,600.0 | 3.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 17,200.5 | 4,550.0 | 3.78× faster |
| rad2deg | 1,024 elements | 1,771.6 | 468.6 | 3.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,400.5 | 3.78× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.5 | 1,400.0 | 3.79× faster |
| integer pow | 1,024 elements, int64 | 2,076.7 | 548.5 | 3.79× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 33,000.5 | 8,700.0 | 3.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,310.1 | 1,920.0 | 3.81× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 800.0 | 210.0 | 3.81× faster |
| Arguments: searchsorted right | 8 elements | 1,260.1 | 330.0 | 3.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,900.5 | 3,900.0 | 3.82× faster |
| isposinf | 1,024 elements | 2,527.5 | 661.0 | 3.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,119.7 | 291.9 | 3.84× faster |
| ix  | 3 elements | 2,981.3 | 774.9 | 3.85× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,200.1 | 1,350.0 | 3.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,150.0 | 4,450.0 | 3.85× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,240.1 | 1,100.0 | 3.85× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,350.0 | 350.0 | 3.86× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 1,500.0 | 3.87× faster |
| rollaxis | 1 × 3 | 816.5 | 211.0 | 3.87× faster |
| where | 3 elements | 863.5 | 223.1 | 3.87× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,301.0 | 5,500.5 | 3.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,119.1 | 288.8 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,550.5 | 400.0 | 3.88× faster |
| Arguments: searchsorted right | 512 elements | 1,280.1 | 330.0 | 3.88× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,117.1 | 287.9 | 3.88× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,750.5 | 3,800.0 | 3.88× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,000.0 | 3,600.0 | 3.89× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 17,500.5 | 4,500.0 | 3.89× faster |
| diff | 1,024 elements | 3,785.6 | 972.5 | 3.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,450.5 | 1,400.0 | 3.89× faster |
| distance | 1,024 elements | 2,891.7 | 742.5 | 3.89× faster |
| Output reuse: tan | 512 × 3, float64 | 11,300.2 | 2,900.1 | 3.90× faster |
| argmin | 1,024 elements | 1,621.5 | 415.5 | 3.90× faster |
| stack | 3 elements | 2,690.2 | 688.9 | 3.91× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,099.2 | 281.4 | 3.91× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,800.0 | 4,300.0 | 3.91× faster |
| Arguments: take clip | 8 × 3, float64 | 1,330.0 | 340.0 | 3.91× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,150.1 | 1,060.0 | 3.92× faster |
| moveaxis | 1 × 3 | 3,604.6 | 920.5 | 3.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,140.6 | 291.2 | 3.92× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,100.9 | 281.0 | 3.92× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,124.5 | 286.8 | 3.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.5 | 1,300.0 | 3.92× faster |
| rollaxis | 16 × 64 | 830.0 | 211.5 | 3.92× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 52,053.2 | 13,259.7 | 3.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,400.0 | 3.93× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,380.0 | 351.0 | 3.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,114.0 | 283.2 | 3.93× faster |
| flatnonzero | 3 elements | 1,490.0 | 378.5 | 3.94× faster |
| positive | 1,024 elements | 890.3 | 226.0 | 3.94× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 4,305.1 | 1,090.0 | 3.95× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 4,345.0 | 1,100.0 | 3.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 26,100.0 | 6,600.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 1,300.0 | 3.96× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 31,301.0 | 7,900.0 | 3.96× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,690.0 | 930.0 | 3.97× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,630.0 | 410.0 | 3.98× faster |
| vecdot | 3 elements | 754.5 | 189.5 | 3.98× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,160.9 | 290.8 | 3.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 750.5 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,200.0 | 1,300.0 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| cumsum | 1,024 elements | 4,515.6 | 1,122.5 | 4.02× faster |
| nanmax | 1,024 elements, finite/NaN | 3,840.1 | 952.0 | 4.03× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 5,050.1 | 1,250.0 | 4.04× faster |
| nanmin | 1,024 elements, finite/NaN | 3,871.1 | 957.5 | 4.04× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 838.0 | 207.0 | 4.05× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.0 | 1,600.0 | 4.06× faster |
| broadcast shapes | 3 elements | 1,404.0 | 345.5 | 4.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 44,750.5 | 11,000.0 | 4.07× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,630.0 | 400.0 | 4.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 1,100.0 | 4.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,700.0 | 3,100.0 | 4.10× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,270.0 | 310.0 | 4.10× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,935.1 | 960.0 | 4.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,800.0 | 1,900.0 | 4.11× faster |
| Array method: sum | 3 elements | 663.8 | 161.1 | 4.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 400.0 | 4.12× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,280.0 | 310.0 | 4.13× faster |
| bincount | 1,024 elements | 1,304.0 | 315.5 | 4.13× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,100.0 | 750.0 | 4.13× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,370.0 | 330.1 | 4.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,900.5 | 1,900.0 | 4.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,401.0 | 6,100.0 | 4.16× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| Output reuse: remainder | 512 × 3, float64 | 11,175.2 | 2,680.0 | 4.17× faster |
| 2D vector addition | existing row, tuple as left operand | 870.4 | 208.4 | 4.18× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 874.6 | 209.3 | 4.18× faster |
| diff | 3 elements | 2,851.5 | 682.0 | 4.18× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,600.5 | 1,100.0 | 4.18× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 31,801.0 | 7,600.0 | 4.18× faster |
| all | 1,024 elements | 2,888.6 | 690.0 | 4.19× faster |
| full | 3 elements | 803.0 | 191.5 | 4.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 878.9 | 209.6 | 4.19× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,698.5 | 404.5 | 4.20× faster |
| 2D vector subtraction | existing row, tuple as left operand | 863.3 | 205.4 | 4.20× faster |
| moveaxis | 16 × 64 | 3,726.1 | 886.5 | 4.20× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,390.0 | 330.0 | 4.21× faster |
| integer operator.matmul | 3 elements, int64 | 788.3 | 186.9 | 4.22× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,750.5 | 1,600.0 | 4.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 26,250.0 | 6,200.0 | 4.23× faster |
| full like | 1,024 elements | 1,377.0 | 325.0 | 4.24× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,420.0 | 335.0 | 4.24× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,350.1 | 790.0 | 4.24× faster |
| 3D vector subtraction | existing row, tuple as left operand | 890.8 | 209.6 | 4.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.5 | 1,200.0 | 4.25× faster |
| unique: return counts | 512 elements | 16,885.3 | 3,965.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 17,500.5 | 4,100.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,550.0 | 1,300.0 | 4.27× faster |
| identity | 2 × 2 | 1,920.0 | 449.5 | 4.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 26,501.0 | 6,200.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 17,200.0 | 4,000.0 | 4.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 1,300.0 | 4.31× faster |
| hstack | 1,024 elements | 2,350.3 | 545.0 | 4.31× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,200.1 | 970.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 900.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| repeat | 3 elements | 1,074.5 | 247.5 | 4.34× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 839.4 | 193.3 | 4.34× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 26,950.0 | 6,200.0 | 4.35× faster |
| 2D vector addition | existing row, tuple as right operand | 861.1 | 198.1 | 4.35× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,260.1 | 1,210.0 | 4.35× faster |
| ones | 1,024 elements | 1,274.8 | 292.8 | 4.35× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,100.0 | 1,400.0 | 4.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 27,050.5 | 6,200.0 | 4.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,300.0 | 4.38× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,380.5 | 7,586.6 | 4.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 750.0 | 4.40× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 27,301.0 | 6,200.0 | 4.40× faster |
| amax | 1,024 elements | 2,036.0 | 460.7 | 4.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,750.5 | 1,300.0 | 4.42× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 911.5 | 206.0 | 4.42× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 8,325.1 | 1,880.5 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.5 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.5 | 700.0 | 4.43× faster |
| 3D vector addition | existing row, tuple as left operand | 917.5 | 207.0 | 4.43× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,020.0 | 230.0 | 4.43× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,815.1 | 860.0 | 4.44× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 27,950.5 | 6,300.0 | 4.44× faster |
| deg2rad | 1,024 elements | 1,784.6 | 401.1 | 4.45× faster |
| 3D vector addition | existing row, tuple as right operand | 887.4 | 199.2 | 4.45× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 884.2 | 198.2 | 4.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 27,500.5 | 6,150.5 | 4.47× faster |
| tan | 1,024 elements | 8,883.0 | 1,985.2 | 4.47× faster |
| repeat | 1,024 elements | 2,807.0 | 626.5 | 4.48× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 879.1 | 196.2 | 4.48× faster |
| radians | 1,024 elements | 1,786.4 | 398.6 | 4.48× faster |
| fabs | 1,024 elements | 1,892.0 | 422.0 | 4.48× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 27,800.0 | 6,200.0 | 4.48× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,680.0 | 820.0 | 4.49× faster |
| 2D vector subtraction | existing row, tuple as right operand | 854.7 | 190.2 | 4.49× faster |
| count nonzero | 1,024 elements | 953.0 | 212.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,850.5 | 1,300.0 | 4.50× faster |
| full like | 3 elements | 1,013.0 | 224.5 | 4.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,900.0 | 1,750.0 | 4.51× faster |
| Arguments: index range | 8 × 3, float64 | 3,095.0 | 685.1 | 4.52× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,550.1 | 1,670.0 | 4.52× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 750.0 | 4.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,300.0 | 5,350.5 | 4.54× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| operator.matmul | 3 elements | 759.5 | 167.0 | 4.55× faster |
| Array protocol: reversed | 1,024 int64 elements | 35,156.0 | 7,726.6 | 4.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,200.0 | 1,800.0 | 4.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,100.0 | 900.0 | 4.56× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,600.1 | 790.0 | 4.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,850.5 | 1,500.5 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,000.1 | 875.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.5 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.5 | 700.0 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 1,200.0 | 4.58× faster |
| identity | 32 × 32 | 2,566.0 | 558.5 | 4.59× faster |
| Output reuse: round | 512 × 3, float64 | 1,980.0 | 430.0 | 4.60× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,865.1 | 1,050.0 | 4.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 700.5 | 4.64× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.5 | 1,400.0 | 4.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,150.5 | 5,200.0 | 4.64× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,040.1 | 1,300.0 | 4.65× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,790.1 | 600.0 | 4.65× faster |
| 3D vector subtraction | existing row, tuple as right operand | 895.5 | 192.5 | 4.65× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,689.5 | 361.0 | 4.68× faster |
| sinh | 1,024 elements | 11,717.2 | 2,499.0 | 4.69× faster |
| Array method: any | 1,024 elements | 1,999.5 | 426.0 | 4.69× faster |
| Arguments: unique equal nan | 512 elements | 13,710.2 | 2,915.0 | 4.70× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,400.0 | 510.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 842.9 | 178.5 | 4.72× faster |
| broadcast to | 1,024 elements | 3,169.0 | 671.0 | 4.72× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,400.2 | 3,680.0 | 4.73× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,930.1 | 830.0 | 4.74× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,410.0 | 720.0 | 4.74× faster |
| amin | 1,024 elements | 1,910.8 | 403.1 | 4.74× faster |
| 2D vector cross product | pre-existing rows | 549.2 | 115.8 | 4.74× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,350.5 | 700.0 | 4.79× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 879.6 | 183.5 | 4.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,000.0 | 4.80× faster |
| zeros like: dtype=bool | 8 elements | 1,440.0 | 300.0 | 4.80× faster |
| in-place left shift | 3 elements | 1,200.0 | 250.0 | 4.80× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,160.0 | 450.0 | 4.80× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,600.5 | 4,500.0 | 4.80× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,850.0 | 800.0 | 4.81× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,670.1 | 970.0 | 4.81× faster |
| Array protocol: repr | 1,024 int64 elements | 50,217.4 | 10,430.1 | 4.81× faster |
| Output reuse: stack | 512 × 3, float64 | 7,805.1 | 1,620.1 | 4.82× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,700.0 | 1,800.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 1,300.5 | 4.84× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| interp.unordered | 1,024 elements | 57,366.3 | 11,797.2 | 4.86× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 4,185.1 | 860.0 | 4.87× faster |
| arctan2 | 1,024 elements | 15,369.2 | 3,149.8 | 4.88× faster |
| Array protocol: iter | 1,024 int64 elements | 36,072.5 | 7,391.8 | 4.88× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 900.0 | 4.89× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 1,400.0 | 4.89× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.5 | 1,400.0 | 4.89× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,690.1 | 1,160.0 | 4.91× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,505.1 | 2,140.0 | 4.91× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| unique: return index | 512 elements | 16,115.3 | 3,270.1 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,900.5 | 1,800.0 | 4.94× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 4,255.1 | 860.0 | 4.95× faster |
| nonzero | 1,024 elements | 3,242.5 | 653.0 | 4.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 30,600.5 | 6,150.0 | 4.98× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,900.0 | 4,600.0 | 4.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 49,300.5 | 9,900.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,500.0 | 900.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 400.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,000.0 | 400.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 800.0 | 5.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| expand dims | 3 elements | 2,195.0 | 439.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.5 | 1,400.0 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,000.5 | 1,200.0 | 5.00× faster |
| meshgrid | two 32-element vectors | 18,193.8 | 3,637.5 | 5.00× faster |
| linalg.norm | 1,024 elements | 1,715.5 | 341.6 | 5.02× faster |
| cross | 1,024 × 3 | 29,261.4 | 5,796.0 | 5.05× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,275.0 | 450.0 | 5.06× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,855.1 | 960.0 | 5.06× faster |
| zeros like: dtype=float | 8 elements | 1,420.0 | 280.0 | 5.07× faster |
| clip | 1,024 elements | 3,058.4 | 602.9 | 5.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.5 | 600.0 | 5.08× faster |
| inner | 3 elements | 930.0 | 182.0 | 5.11× faster |
| ravel multi index | 1,024 elements | 5,311.6 | 1,039.0 | 5.11× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,535.1 | 300.0 | 5.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,050.0 | 400.0 | 5.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,100.0 | 800.0 | 5.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 800.0 | 5.12× faster |
| Array method: all | 3 elements | 1,238.8 | 241.6 | 5.13× faster |
| Output reuse: sum | 512 × 3, float64 | 8,850.2 | 1,720.0 | 5.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,800.0 | 1,900.0 | 5.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,800.0 | 1,900.0 | 5.16× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 4,032.1 | 781.5 | 5.16× faster |
| linspace: dtype=int64 | 512 samples | 9,805.1 | 1,900.0 | 5.16× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 23,750.5 | 4,600.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,500.1 | 870.0 | 5.17× faster |
| zeros like: dtype=int | 8 elements | 1,450.1 | 280.0 | 5.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,200.0 | 1,000.0 | 5.20× faster |
| broadcast to | 3 elements | 2,981.0 | 572.5 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.5 | 1,400.0 | 5.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,300.0 | 1,200.0 | 5.25× faster |
| zeros like: dtype=bool | 512 elements | 1,580.0 | 300.0 | 5.27× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,350.5 | 1,200.0 | 5.29× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,960.1 | 935.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,865.2 | 2,790.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,600.0 | 1,800.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,240.1 | 420.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.5 | 600.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,950.5 | 1,300.0 | 5.35× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,977.1 | 743.5 | 5.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 800.0 | 5.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,700.0 | 1,800.0 | 5.39× faster |
| ones like | 1,024 elements | 1,842.0 | 341.0 | 5.40× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,065.0 | 565.5 | 5.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,300.0 | 1,900.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,250.5 | 1,150.0 | 5.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,800.0 | 1,800.0 | 5.44× faster |
| Output reuse: std | 512 × 3, float64 | 30,460.4 | 5,590.1 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,300.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 1,300.0 | 5.46× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,110.0 | 750.0 | 5.48× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 1,300.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| in-place mod | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| around | 1,024 elements | 1,991.5 | 362.0 | 5.50× faster |
| flatnonzero | 1,024 elements | 4,090.1 | 742.0 | 5.51× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,650.0 | 480.0 | 5.52× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,550.0 | 1,900.0 | 5.55× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,610.1 | 650.0 | 5.55× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,240.1 | 1,660.0 | 5.57× faster |
| outer | 3 elements | 2,173.5 | 390.0 | 5.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,301.0 | 950.0 | 5.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,600.0 | 1,000.0 | 5.60× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,440.2 | 1,860.0 | 5.61× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,750.5 | 1,200.0 | 5.63× faster |
| prod | 1,024 elements | 2,992.0 | 531.0 | 5.63× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 45,963.2 | 8,155.1 | 5.64× faster |
| zeros like: dtype=int | 512 elements | 1,810.0 | 320.0 | 5.66× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,100.0 | 900.0 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,700.0 | 300.0 | 5.67× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,825.5 | 5,430.1 | 5.68× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,855.5 | 5,420.1 | 5.69× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,860.2 | 1,380.0 | 5.70× faster |
| meshgrid | two 3-element vectors | 16,272.7 | 2,855.5 | 5.70× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 1,000.0 | 5.70× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,835.2 | 1,550.0 | 5.70× faster |
| zeros like: dtype=float | 512 elements | 1,770.0 | 310.1 | 5.71× faster |
| linspace: dtype=float64 | 512 samples | 8,060.1 | 1,410.0 | 5.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| take | 3 elements | 1,346.0 | 234.0 | 5.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,701.0 | 3,900.0 | 5.82× faster |
| 3D vector dot product | pre-existing rows | 676.2 | 115.7 | 5.84× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,550.1 | 1,460.0 | 5.86× faster |
| Arguments: std correction | 512 × 3, float64 | 31,135.5 | 5,300.1 | 5.87× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 800.0 | 5.88× faster |
| expand dims | 1,024 elements | 2,516.5 | 428.0 | 5.88× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,030.2 | 1,530.1 | 5.90× faster |
| ptp | 3 elements | 2,321.5 | 393.0 | 5.91× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,110.2 | 1,540.0 | 5.92× faster |
| dot | 3 elements | 630.3 | 106.3 | 5.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,750.0 | 800.0 | 5.94× faster |
| array split | 1,024 elements | 10,087.6 | 1,696.0 | 5.95× faster |
| indices | 32 × 32 | 4,072.1 | 680.0 | 5.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,150.5 | 6.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,800.0 | 1,800.0 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 800.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 800.0 | 6.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,645.1 | 1,270.0 | 6.02× faster |
| 2D vector dot product | pre-existing rows | 689.3 | 114.4 | 6.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 23,501.0 | 3,900.0 | 6.03× faster |
| round | 1,024 elements | 1,987.1 | 327.7 | 6.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,200.0 | 6.08× faster |
| argwhere | 1,024 elements | 6,229.5 | 1,019.8 | 6.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 800.0 | 6.13× faster |
| split | 1,024 elements | 11,165.2 | 1,820.0 | 6.13× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,490.0 | 890.0 | 6.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 1,100.0 | 6.23× faster |
| ones | 3 elements | 933.2 | 149.5 | 6.24× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 800.0 | 6.25× faster |
| Array method: mean | 1,024 elements | 3,620.0 | 576.0 | 6.28× faster |
| array split | 3 elements | 8,977.6 | 1,427.5 | 6.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,000.5 | 6.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,200.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 900.0 | 6.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,750.0 | 900.0 | 6.39× faster |
| ones like | 3 elements | 1,442.0 | 225.0 | 6.41× faster |
| Output reuse: var | 512 × 3, float64 | 29,315.4 | 4,570.0 | 6.41× faster |
| determinant | 32 × 32 | 10,699.1 | 1,665.8 | 6.42× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,101.0 | 2,500.0 | 6.44× faster |
| array | 1,024 elements | 27,849.9 | 4,321.2 | 6.44× faster |
| linspace | 1,024 elements | 6,625.1 | 1,026.0 | 6.46× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.5 | 400.0 | 6.50× faster |
| around | 3 elements | 1,412.5 | 217.0 | 6.51× faster |
| 3D vector squared length | pre-existing rows | 740.4 | 113.2 | 6.54× faster |
| Output reuse: all | 512 × 3, float64 | 8,380.1 | 1,280.0 | 6.55× faster |
| linalg.det | 32 × 32 | 10,646.7 | 1,625.7 | 6.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 41,950.5 | 6,400.5 | 6.55× faster |
| split | 3 elements | 10,238.6 | 1,560.0 | 6.56× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,870.1 | 890.0 | 6.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: amax | 512 × 3, float64 | 18,225.2 | 2,760.1 | 6.60× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 14,600.0 | 2,200.0 | 6.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,300.0 | 1,100.0 | 6.64× faster |
| searchsorted | 3 elements | 1,166.5 | 175.5 | 6.65× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,730.1 | 260.0 | 6.65× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 21,447.8 | 3,219.5 | 6.66× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 300.0 | 6.67× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,680.0 | 250.0 | 6.72× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,255.2 | 2,120.0 | 6.72× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,297.8 | 3,012.5 | 6.74× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| hstack | 3 elements | 1,645.4 | 243.7 | 6.75× faster |
| Output reuse: take | 512 × 3, float64 | 4,130.1 | 610.0 | 6.77× faster |
| Arguments: interp period | 8 elements | 11,270.1 | 1,660.0 | 6.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| Output reuse: round | 8 × 3, float64 | 1,360.0 | 200.0 | 6.80× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,360.0 | 200.0 | 6.80× faster |
| linspace: retstep=True | 512 samples | 7,385.1 | 1,080.0 | 6.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 700.0 | 6.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 700.0 | 6.86× faster |
| 2D vector squared length | pre-existing rows | 750.7 | 109.2 | 6.87× faster |
| remainder | 1,024 elements | 7,636.9 | 1,109.2 | 6.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,450.5 | 500.0 | 6.90× faster |
| mod | 1,024 elements | 7,649.0 | 1,108.3 | 6.90× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,860.4 | 4,320.0 | 6.91× faster |
| argmin | 3 elements | 1,442.5 | 208.5 | 6.92× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,470.4 | 4,240.1 | 6.95× faster |
| argsort | 3 elements, non-monotonic | 1,673.5 | 240.5 | 6.96× faster |
| Output reuse: sum | 8 × 3, float64 | 2,230.0 | 320.0 | 6.97× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,370.1 | 340.0 | 6.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 800.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 800.0 | 7.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 300.0 | 7.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,100.0 | 300.0 | 7.00× faster |
| Output reuse: amin | 512 × 3, float64 | 18,240.3 | 2,605.1 | 7.00× faster |
| Arguments: var correction | 512 × 3, float64 | 30,025.4 | 4,280.1 | 7.02× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,455.0 | 490.0 | 7.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,950.5 | 700.0 | 7.07× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 13,001.2 | 1,834.0 | 7.09× faster |
| zeros like | 1,024 elements | 1,520.5 | 214.4 | 7.09× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 77,771.1 | 10,960.1 | 7.10× faster |
| sum | 1,024 elements | 1,996.5 | 280.9 | 7.11× faster |
| argmax | 3 elements | 1,451.0 | 204.0 | 7.11× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,560.0 | 500.0 | 7.12× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,850.0 | 400.0 | 7.12× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,850.0 | 400.0 | 7.12× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,850.0 | 400.0 | 7.12× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,625.2 | 1,210.0 | 7.13× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 78,851.1 | 11,060.1 | 7.13× faster |
| squared length | 3 elements | 725.4 | 101.5 | 7.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.5 | 500.0 | 7.20× faster |
| zeros like | 3 elements | 1,141.4 | 158.2 | 7.21× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,660.0 | 230.0 | 7.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 900.0 | 7.22× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| interp.periodic | 3 elements | 11,163.7 | 1,539.5 | 7.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,650.0 | 500.0 | 7.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,300.0 | 1,000.0 | 7.30× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 67,181.0 | 9,200.1 | 7.30× faster |
| Output reuse: take | 8 × 3, float64 | 1,980.1 | 270.0 | 7.33× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 6,170.0 | 840.1 | 7.34× faster |
| isneginf | 3 elements | 1,450.0 | 197.0 | 7.36× faster |
| Array protocol: contains | 1,024 int64 elements | 2,268.7 | 308.2 | 7.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,900.0 | 800.0 | 7.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,600.0 | 1,300.0 | 7.38× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,880.1 | 390.0 | 7.38× faster |
| Array method: mean | 3 elements | 3,032.5 | 410.5 | 7.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| diagflat | 32 elements | 5,388.6 | 726.0 | 7.42× faster |
| mean method: out | 8 × 4 × 3, float64 | 6,090.1 | 820.0 | 7.43× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,095.2 | 1,620.0 | 7.47× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 800.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: prod | 8 × 3, float64 | 2,250.0 | 300.0 | 7.50× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 73,206.0 | 9,755.2 | 7.50× faster |
| Output reuse: amax | 8 × 3, float64 | 2,440.1 | 325.0 | 7.51× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,410.0 | 320.0 | 7.53× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,855.1 | 910.0 | 7.53× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 65,790.9 | 8,730.1 | 7.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,900.0 | 650.0 | 7.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,100.0 | 1,600.0 | 7.56× faster |
| random.uniform | 3 elements | 2,194.0 | 289.5 | 7.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 950.0 | 7.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 500.0 | 7.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,901.0 | 1,300.0 | 7.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,100.0 | 800.0 | 7.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,050.0 | 400.0 | 7.62× faster |
| linspace: dtype=bool | 512 samples | 11,230.2 | 1,470.0 | 7.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,950.5 | 1,300.0 | 7.65× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 36,945.5 | 4,823.6 | 7.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,600.0 | 600.0 | 7.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,895.2 | 1,550.0 | 7.67× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 5,410.1 | 700.0 | 7.73× faster |
| Output reuse: amin | 8 × 3, float64 | 2,475.0 | 320.0 | 7.73× faster |
| linspace: endpoint=False | 512 samples | 7,735.2 | 1,000.0 | 7.74× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 800.0 | 7.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,200.5 | 800.0 | 7.75× faster |
| cumsum | 3 elements | 1,874.0 | 241.5 | 7.76× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,330.0 | 300.0 | 7.77× faster |
| operator.divmod | 1,024 elements | 9,520.9 | 1,225.2 | 7.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,500.0 | 450.0 | 7.78× faster |
| Output reuse: mean | 512 × 3, float64 | 12,320.1 | 1,580.0 | 7.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,975.1 | 765.0 | 7.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,250.5 | 800.0 | 7.81× faster |
| indices | 2 × 2 | 2,876.5 | 367.5 | 7.83× faster |
| integer divmod | 1,024 elements, int64 | 9,578.5 | 1,219.1 | 7.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 700.0 | 7.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 400.0 | 7.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 27,700.0 | 3,500.0 | 7.91× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 2,007.5 | 253.5 | 7.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,550.5 | 700.0 | 7.93× faster |
| Output reuse: all | 8 × 3, float64 | 2,310.0 | 290.0 | 7.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,800.0 | 600.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 500.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,705.1 | 460.0 | 8.05× faster |
| round | 3 elements | 1,410.4 | 174.0 | 8.11× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,285.0 | 280.0 | 8.16× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,550.5 | 3,350.0 | 8.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 400.0 | 8.25× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,560.1 | 305.1 | 8.39× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 2,225.0 | 265.0 | 8.40× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,550.5 | 3,400.0 | 8.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,905.1 | 820.0 | 8.42× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,599.0 | 308.0 | 8.44× faster |
| diagflat | 3 elements | 4,813.6 | 568.0 | 8.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 53,400.5 | 6,300.0 | 8.48× faster |
| Output reuse: any | 8 × 3, float64 | 2,460.0 | 290.0 | 8.48× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,950.0 | 700.0 | 8.50× faster |
| prod | 3 elements | 1,685.5 | 197.0 | 8.56× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,580.1 | 300.0 | 8.60× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,310.4 | 3,635.0 | 8.61× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,347.1 | 502.5 | 8.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 1,650.0 | 8.73× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 400.0 | 8.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 400.0 | 8.75× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,351.6 | 492.5 | 8.84× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,770.1 | 200.0 | 8.85× faster |
| Arguments: unique options | 512 elements | 34,285.5 | 3,860.1 | 8.88× faster |
| linspace: dtype=int64 | 8 samples | 8,145.1 | 910.1 | 8.95× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,615.1 | 850.0 | 8.96× faster |
| clip | 3 elements | 2,369.1 | 264.3 | 8.96× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,065.2 | 1,230.0 | 9.00× faster |
| tile | 1,024 elements | 4,401.6 | 489.0 | 9.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,600.5 | 400.0 | 9.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,960.1 | 760.0 | 9.16× faster |
| isposinf | 3 elements | 1,844.5 | 201.0 | 9.18× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,495.3 | 2,120.0 | 9.20× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,395.0 | 260.0 | 9.21× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,800.0 | 300.0 | 9.33× faster |
| unique: return index | 8 elements | 6,640.1 | 710.0 | 9.35× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 7,150.1 | 760.0 | 9.41× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,580.0 | 380.0 | 9.42× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,130.1 | 225.0 | 9.47× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 2,658.5 | 280.5 | 9.48× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 400.0 | 9.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 400.0 | 9.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 400.0 | 9.50× faster |
| cumprod | 3 elements | 1,904.0 | 199.0 | 9.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 13,400.0 | 1,400.0 | 9.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,500.0 | 1,300.0 | 9.62× faster |
| linspace: dtype=bool | 8 samples | 7,855.1 | 815.0 | 9.64× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,410.0 | 250.0 | 9.64× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D vector squared distance | pre-existing rows | 1,250.5 | 129.3 | 9.67× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,500.0 | 360.0 | 9.72× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,920.1 | 710.0 | 9.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 400.0 | 9.75× faster |
| linspace: dtype=float64 | 8 samples | 7,120.1 | 730.0 | 9.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,700.0 | 1,400.0 | 9.79× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,950.0 | 300.0 | 9.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,950.5 | 300.0 | 9.84× faster |
| unique: return index, return counts, return inverse | 512 elements | 41,500.6 | 4,185.0 | 9.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,000.0 | 1,400.0 | 10.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 400.0 | 10.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,001.0 | 1,400.0 | 10.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,100.0 | 1,400.0 | 10.07× faster |
| amin | 3 elements | 1,668.7 | 165.3 | 10.09× faster |
| 3D vector squared distance | pre-existing rows | 1,216.9 | 120.5 | 10.10× faster |
| Output reuse: prod | 512 × 3, float64 | 8,635.2 | 850.0 | 10.16× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 31,635.4 | 3,112.0 | 10.17× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,696.5 | 263.0 | 10.25× faster |
| amax | 3 elements | 1,742.5 | 169.7 | 10.27× faster |
| squared distance | 3 elements | 1,141.0 | 109.6 | 10.41× faster |
| linspace: endpoint=False | 8 samples | 5,735.1 | 550.0 | 10.43× faster |
| std | 1,024 elements | 14,607.7 | 1,391.5 | 10.50× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,360.1 | 320.0 | 10.50× faster |
| sum | 3 elements | 1,696.9 | 160.7 | 10.56× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,350.3 | 1,825.1 | 10.60× faster |
| var | 1,024 elements | 13,968.7 | 1,313.5 | 10.63× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,943.1 | 368.5 | 10.70× faster |
| any | 3 elements | 2,613.0 | 243.5 | 10.73× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,907.5 | 269.5 | 10.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 500.0 | 10.80× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,920.1 | 270.0 | 10.82× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 3,150.1 | 290.0 | 10.86× faster |
| determinant | 3 × 3 | 3,300.9 | 303.3 | 10.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,450.5 | 500.0 | 10.90× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 4,756.6 | 433.5 | 10.97× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,650.1 | 785.0 | 11.02× faster |
| linalg.det | 3 × 3 | 3,339.8 | 302.2 | 11.05× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,305.1 | 840.1 | 11.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 16,800.0 | 1,500.0 | 11.20× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 44,190.7 | 3,925.0 | 11.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 17,001.0 | 1,500.0 | 11.33× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 3,077.5 | 271.5 | 11.34× faster |
| mean | 1,024 elements | 4,065.1 | 357.5 | 11.37× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,898.1 | 679.2 | 11.63× faster |
| any | 1,024 elements | 2,829.0 | 243.0 | 11.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 16,900.5 | 1,450.0 | 11.66× faster |
| 2D vector distance | pre-existing rows | 2,251.6 | 192.4 | 11.70× faster |
| integer mod | 1,024 elements, int64 | 7,953.7 | 679.6 | 11.70× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 16,525.2 | 1,410.0 | 11.72× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,620.0 | 305.0 | 11.87× faster |
| integer remainder | 1,024 elements, int64 | 8,042.1 | 676.8 | 11.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 18,000.5 | 1,500.0 | 12.00× faster |
| distance | 3 elements | 2,037.8 | 168.5 | 12.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,050.5 | 500.0 | 12.10× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 32,560.5 | 2,690.1 | 12.10× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,520.1 | 455.0 | 12.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 17,100.5 | 1,400.0 | 12.21× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 5,505.1 | 450.0 | 12.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,480.9 | 5,270.1 | 12.24× faster |
| integer floor divide | 1,024 elements, int64 | 8,037.8 | 655.5 | 12.26× faster |
| 3D vector distance | pre-existing rows | 2,270.0 | 185.1 | 12.26× faster |
| Output reuse: any | 512 × 3, float64 | 7,745.1 | 630.1 | 12.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,150.0 | 500.0 | 12.30× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 31,440.5 | 2,540.1 | 12.38× faster |
| isclose | 1,024 elements | 21,395.8 | 1,727.0 | 12.39× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 34,425.5 | 2,775.0 | 12.41× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 65,415.9 | 5,255.1 | 12.45× faster |
| 2D vector length (norm) | pre-existing rows | 1,644.1 | 131.9 | 12.46× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,930.1 | 310.0 | 12.68× faster |
| operator.floordiv | 1,024 elements | 7,901.7 | 622.7 | 12.69× faster |
| linalg.norm | 3 elements | 1,509.6 | 117.6 | 12.84× faster |
| 3D vector length (norm) | pre-existing rows | 1,694.4 | 130.5 | 12.98× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 400.0 | 13.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 18,200.0 | 1,400.0 | 13.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 67,601.0 | 5,200.0 | 13.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 18,251.0 | 1,400.0 | 13.04× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,160.0 | 240.0 | 13.17× faster |
| all | 3 elements | 2,366.2 | 179.4 | 13.19× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 67,730.9 | 5,135.0 | 13.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 400.0 | 13.25× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 11,617.2 | 866.5 | 13.41× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,600.0 | 2,200.0 | 13.45× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 70,911.0 | 5,270.1 | 13.46× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,900.0 | 1,850.0 | 13.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 18,850.0 | 1,400.0 | 13.46× faster |
| roll | 1,024 elements | 9,761.1 | 720.0 | 13.56× faster |
| mean | 3 elements | 3,433.6 | 252.5 | 13.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 72,316.0 | 5,310.1 | 13.62× faster |
| linspace: retstep=True | 8 samples | 8,255.2 | 600.0 | 13.76× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 62,695.9 | 4,520.1 | 13.87× faster |
| Output reuse: ptp | 512 × 3, float64 | 35,590.5 | 2,550.0 | 13.96× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,036.0 | 215.5 | 14.09× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,501.0 | 1,800.0 | 14.17× faster |
| unravel index | 1,024 elements | 15,425.2 | 1,078.0 | 14.31× faster |
| normalize | 3 elements | 2,292.1 | 160.1 | 14.32× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 74,216.1 | 5,175.0 | 14.34× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,700.0 | 2,000.0 | 14.35× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 76,766.1 | 5,330.1 | 14.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,850.0 | 400.0 | 14.62× faster |
| vector norm: ord=0, axis=0 | 8 elements | 4,000.0 | 270.0 | 14.81× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 77,931.1 | 5,260.0 | 14.82× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 31,425.5 | 2,120.0 | 14.82× faster |
| nansum | 1,024 elements, finite/NaN | 8,509.6 | 572.0 | 14.88× faster |
| allclose | 1,024 elements | 24,548.9 | 1,650.0 | 14.88× faster |
| argwhere | 3 elements | 2,889.5 | 193.4 | 14.94× faster |
| tile | 3 elements | 3,822.6 | 255.0 | 14.99× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 78,821.1 | 5,250.1 | 15.01× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,800.0 | 1,050.0 | 15.05× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 3,283.0 | 216.5 | 15.16× faster |
| 2D vector normalization | pre-existing rows | 2,629.6 | 173.2 | 15.18× faster |
| 3D vector normalization | pre-existing rows | 2,658.6 | 175.1 | 15.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| Output reuse: var | 8 × 3, float64 | 10,880.2 | 700.0 | 15.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,700.0 | 1,000.0 | 15.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,800.0 | 1,000.0 | 15.80× faster |
| roll | 3 elements | 9,018.6 | 565.0 | 15.96× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,100.0 | 1,000.0 | 16.10× faster |
| Output reuse: mean | 8 × 3, float64 | 5,205.1 | 320.0 | 16.27× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,845.6 | 232.0 | 16.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,600.5 | 1,000.0 | 16.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,700.0 | 1,000.0 | 16.70× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,680.1 | 280.0 | 16.71× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,805.3 | 1,000.0 | 16.81× faster |
| linspace | 3 elements | 5,258.8 | 308.4 | 17.05× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 92,256.3 | 5,360.1 | 17.21× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,759.1 | 333.0 | 17.29× faster |
| mean method: out | 512 × 4 × 3, float64 | 68,666.0 | 3,875.0 | 17.72× faster |
| Output reuse: std | 8 × 3, float64 | 11,610.1 | 650.0 | 17.86× faster |
| sum function: out | 512 × 4 × 3, float64 | 61,680.9 | 3,440.0 | 17.93× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 69,491.0 | 3,810.0 | 18.24× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 68,111.0 | 3,720.1 | 18.31× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,100.0 | 1,200.0 | 18.42× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,880.1 | 319.0 | 18.43× faster |
| nanmax | 3 elements, finite/NaN | 3,407.5 | 183.5 | 18.57× faster |
| mean function: out | 512 × 4 × 3, float64 | 70,426.0 | 3,750.1 | 18.78× faster |
| nanmin | 3 elements, finite/NaN | 3,435.0 | 182.5 | 18.82× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,035.0 | 320.0 | 18.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 17,250.0 | 900.0 | 19.17× faster |
| linspace: array endpoints, axis=1 | 512 samples | 37,985.5 | 1,970.0 | 19.28× faster |
| unique: axis=0, return index | 512 × 2 | 274,553.9 | 14,190.2 | 19.35× faster |
| unique | 1,024 elements | 12,178.2 | 626.9 | 19.43× faster |
| Array protocol: contains | 3 int64 elements | 1,968.9 | 101.3 | 19.44× faster |
| unique: axis=0, return counts | 512 × 2 | 266,008.8 | 13,545.2 | 19.64× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 340,124.8 | 17,270.2 | 19.69× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 21,950.5 | 1,100.0 | 19.96× faster |
| in-place mod | 1,024 elements | 8,100.0 | 400.0 | 20.25× faster |
| linspace: array endpoints, axis=1 | 8 samples | 30,580.5 | 1,495.0 | 20.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,450.0 | 700.0 | 20.64× faster |
| Arguments: unique equal nan | 8 elements | 11,290.2 | 540.0 | 20.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,700.0 | 600.0 | 21.17× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 315,654.5 | 14,905.2 | 21.18× faster |
| random.randint | 3 elements | 7,081.6 | 332.5 | 21.30× faster |
| unique: return counts | 8 elements | 13,245.2 | 610.0 | 21.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 15,400.0 | 700.0 | 22.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,510.2 | 520.0 | 22.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 15,600.0 | 700.0 | 22.29× faster |
| Arguments: var correction | 8 × 3, float64 | 11,435.2 | 500.0 | 22.87× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,920.1 | 520.0 | 22.92× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,375.2 | 480.0 | 23.70× faster |
| Arguments: std correction | 8 × 3, float64 | 11,935.2 | 490.0 | 24.36× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,955.2 | 480.0 | 24.91× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,001.0 | 600.0 | 25.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,050.0 | 600.0 | 25.08× faster |
| unique | 3 elements | 9,201.0 | 365.9 | 25.15× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,536.1 | 259.5 | 25.19× faster |
| Arguments: unique options | 8 elements | 22,555.3 | 840.0 | 26.85× faster |
| nansum | 3 elements, finite/NaN | 4,928.1 | 183.0 | 26.93× faster |
| sum method: out | 512 × 4 × 3, float64 | 61,290.8 | 2,210.0 | 27.73× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,750.5 | 600.0 | 27.92× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,950.0 | 600.0 | 28.25× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 60,450.9 | 2,020.1 | 29.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 30,000.5 | 1,000.0 | 30.00× faster |
| isclose | 3 elements | 17,414.2 | 576.5 | 30.21× faster |
| unique: return index, return counts, return inverse | 8 elements | 42,035.6 | 1,090.0 | 38.56× faster |
| std | 3 elements | 12,621.2 | 249.0 | 50.69× faster |
| allclose | 3 elements | 20,001.3 | 373.5 | 53.55× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 54,290.8 | 970.0 | 55.97× faster |
| var | 3 elements | 11,628.2 | 190.5 | 61.04× faster |
| unique: axis=0, return index | 8 × 2 | 54,130.7 | 860.0 | 62.94× faster |
| unique: axis=0, return counts | 8 × 2 | 62,705.9 | 930.0 | 67.43× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 74,506.0 | 1,100.0 | 67.73× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 31,134.4 | 285.5 | 109.05× faster |
| cross | 3 elements | 21,608.3 | 164.3 | 131.52× faster |
| 3D vector cross product | pre-existing rows | 23,713.3 | 176.1 | 134.66× faster |
| Array protocol: repr | 3 int64 elements | 30,881.4 | 165.1 | 187.05× faster |
| coplanar | 4 points | 30,377.4 | 73.0 | 416.13× faster |
| coplanar | 1,024 points | 1,400,376.5 | 1,831.5 | 764.61× faster |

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

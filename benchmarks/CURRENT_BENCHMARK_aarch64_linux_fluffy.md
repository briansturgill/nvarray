# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-26 15:27 MST on **fluffy**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4758/5042**
Output reuse at or above 2.0× NumPy: **701/1372**
Median nvarray vs NumPy: **2.40× faster** · Average nvarray vs NumPy: **3.43× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,040.0 | 37,209.2 | 2.85× slower |
| bitwise xor: rank 1, same shape, in-place **NumPy wins** | 300,000, int64 | 66,463.9 | 161,579.7 | 2.43× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 22,495.1 | 54,427.5 | 2.42× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 67,109.9 | 162,281.7 | 2.42× slower |
| bitwise xor: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, int64 | 66,788.9 | 159,885.2 | 2.39× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, int64 | 68,783.9 | 164,535.7 | 2.39× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, int64 | 66,885.2 | 159,826.8 | 2.39× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, int64 | 66,009.1 | 155,004.7 | 2.35× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 66,995.2 | 157,200.8 | 2.35× slower |
| divide: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, float64 | 80,111.4 | 181,221.1 | 2.26× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 81,937.4 | 179,269.1 | 2.19× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 84,633.9 | 176,904.0 | 2.09× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 82,973.4 | 172,535.0 | 2.08× slower |
| divide: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, float64 | 92,629.8 | 184,785.6 | 1.99× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 9,900.0 | 1.98× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,515.7 | 2,983.2 | 1.97× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 79,985.9 | 156,323.7 | 1.95× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,824.0 | 28,767.4 | 1.94× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,824.0 | 28,747.4 | 1.94× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,724.0 | 28,527.4 | 1.94× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,963.8 | 28,887.6 | 1.93× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,283.6 | 25,746.8 | 1.80× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,383.8 | 25,746.8 | 1.79× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,303.8 | 25,566.6 | 1.79× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,283.8 | 25,506.6 | 1.79× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 315.0 | 561.5 | 1.78× slower |
| Temporary arrays: subtract **NumPy wins** | 35,937 elements, float64, vector/scalar | 6,537.3 | 11,582.1 | 1.77× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,870.5 | 3,313.2 | 1.77× slower |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,472.8 | 11,407.1 | 1.76× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 77,381.3 | 134,088.3 | 1.73× slower |
| Output reuse: nanmax across rows **Below 2.0×** | 512 × 64, float64 | 11,849.1 | 20,240.9 | 1.71× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 9,000.0 | 1.70× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 360.0 | 610.0 | 1.69× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,878.8 | 3,158.5 | 1.68× slower |
| bitwise or: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, int64 | 65,443.1 | 109,691.9 | 1.68× slower |
| interp **NumPy wins** | 1,024 elements | 3,358.1 | 5,479.2 | 1.63× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 68,117.9 | 110,623.8 | 1.62× slower |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 66,613.2 | 106,001.8 | 1.59× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 80,853.4 | 126,514.2 | 1.56× slower |
| argsort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,614.7 | 7,198.4 | 1.56× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 4,746.2 | 7,206.6 | 1.52× slower |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,114.6 | 3,192.2 | 1.51× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,181.3 | 1,762.2 | 1.49× slower |
| Temporary arrays: subtract **NumPy wins** | 9,801 elements, float64, vector/scalar | 2,156.1 | 3,185.2 | 1.48× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 5,871.5 | 8,642.2 | 1.47× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,204.2 | 1,759.4 | 1.46× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 449.3 | 652.9 | 1.45× slower |
| 2D vector addition **NumPy wins** | pre-existing rows | 277.3 | 400.0 | 1.44× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 14,978.5 | 21,574.2 | 1.44× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 5,850.5 | 1.43× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 5,400.0 | 1.42× slower |
| sort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 4,901.2 | 6,850.1 | 1.40× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 14,923.5 | 20,832.9 | 1.40× slower |
| sort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,158.9 | 7,142.9 | 1.38× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,943.2 | 17,904.6 | 1.38× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,303.8 | 19,665.2 | 1.37× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,063.4 | 17,944.6 | 1.37× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,423.8 | 19,765.0 | 1.37× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 63.8 | 87.3 | 1.37× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 63.2 | 86.4 | 1.37× slower |
| Column-major output: square **NumPy wins** | 15 × 9, float64, transposed | 373.2 | 503.1 | 1.35× slower |
| 2D vector dot product **NumPy wins** | pre-existing rows | 370.9 | 500.0 | 1.35× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 2,130.0 | 2,865.0 | 1.35× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,923.4 | 17,364.6 | 1.34× slower |
| Column-major output: less equal **NumPy wins** | 16 × 8, float64, transposed | 365.8 | 490.8 | 1.34× slower |
| Strided predicates: signbit **NumPy wins** | 16 × 8, float64, transposed, column-major output | 242.3 | 325.0 | 1.34× slower |
| Column-major output: less **NumPy wins** | 15 × 9, float64, transposed | 355.9 | 477.4 | 1.34× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,643.4 | 18,284.8 | 1.34× slower |
| Column-major output: subtract **NumPy wins** | 16 × 8, float64, transposed | 375.6 | 502.6 | 1.34× slower |
| Column-major output: greater **NumPy wins** | 16 × 8, float64, transposed | 364.1 | 487.1 | 1.34× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 349.6 | 465.3 | 1.33× slower |
| Column-major output: equal **NumPy wins** | 15 × 9, float64, transposed | 366.4 | 487.4 | 1.33× slower |
| Column-major output: bitwise xor **NumPy wins** | 16 × 8, int64, transposed | 369.2 | 490.1 | 1.33× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,303.8 | 18,984.8 | 1.33× slower |
| Column-major output: greater equal **NumPy wins** | 16 × 8, float64, transposed | 367.3 | 487.3 | 1.33× slower |
| divide: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 65,919.1 | 87,439.5 | 1.33× slower |
| Column-major output: less **NumPy wins** | 16 × 8, float64, transposed | 366.1 | 484.6 | 1.32× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,323.8 | 18,945.0 | 1.32× slower |
| Column-major output: equal **NumPy wins** | 16 × 8, float64, transposed | 364.3 | 481.8 | 1.32× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,239.3 | 2,954.9 | 1.32× slower |
| Column-major output: add **NumPy wins** | 16 × 8, int64, transposed | 356.2 | 468.6 | 1.32× slower |
| Column-major output: less equal **NumPy wins** | 15 × 9, float64, transposed | 366.9 | 481.9 | 1.31× slower |
| Column-major output: multiply **NumPy wins** | 16 × 8, float64, transposed | 373.1 | 489.6 | 1.31× slower |
| Column-major output: greater **NumPy wins** | 15 × 9, float64, transposed | 366.9 | 480.9 | 1.31× slower |
| Column-major output: bitwise and **NumPy wins** | 16 × 8, int64, transposed | 374.7 | 490.9 | 1.31× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 2,390.0 | 3,130.0 | 1.31× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,741.1 | 7,497.9 | 1.31× slower |
| Column-major output: bitwise or **NumPy wins** | 16 × 8, int64, transposed | 375.9 | 489.9 | 1.30× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 78,409.8 | 102,147.8 | 1.30× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 352.1 | 457.6 | 1.30× slower |
| Strided predicates: isfinite **NumPy wins** | 16 × 8, float64, transposed, column-major output | 260.8 | 338.5 | 1.30× slower |
| Column-major output: bitwise xor **NumPy wins** | 15 × 9, int64, transposed | 382.3 | 495.6 | 1.30× slower |
| Column-major output: not equal **NumPy wins** | 16 × 8, float64, transposed | 369.6 | 478.6 | 1.29× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,622.8 | 7,280.4 | 1.29× slower |
| Column-major output: bitwise or **NumPy wins** | 15 × 9, int64, transposed | 384.3 | 496.6 | 1.29× slower |
| Column-major output: greater equal **NumPy wins** | 15 × 9, float64, transposed | 372.2 | 480.6 | 1.29× slower |
| Column-major output: add **NumPy wins** | 16 × 8, float64, transposed | 364.1 | 468.8 | 1.29× slower |
| Column-major output: not equal **NumPy wins** | 15 × 9, float64, transposed | 374.4 | 481.1 | 1.29× slower |
| Contour: read-only buffer **NumPy wins** | 1,000 × 2, float64 | 373.5 | 479.0 | 1.28× slower |
| Strided predicates: isinf **NumPy wins** | 16 × 8, float64, transposed, column-major output | 264.0 | 338.3 | 1.28× slower |
| Contour: read-only buffer **NumPy wins** | 100 × 2, float64 | 377.5 | 482.0 | 1.28× slower |
| Strided predicates: isnan **NumPy wins** | 16 × 8, float64, transposed, column-major output | 248.5 | 317.3 | 1.28× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 54,634.2 | 69,678.2 | 1.28× slower |
| Contour: read-only buffer **NumPy wins** | 36 × 2, float64 | 378.0 | 479.5 | 1.27× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,884.0 | 18,825.0 | 1.26× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 351.3 | 444.1 | 1.26× slower |
| 2D reflected multiplication **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 2,400.0 | 1.26× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 14,803.8 | 18,644.8 | 1.26× slower |
| Contour: read-only buffer **NumPy wins** | 12 × 2, float64 | 381.0 | 479.0 | 1.26× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,583.8 | 18,304.8 | 1.26× slower |
| Column-major output: add **NumPy wins** | 15 × 9, float64, transposed | 394.9 | 494.4 | 1.25× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,603.8 | 18,264.8 | 1.25× slower |
| Column-major output: divide **NumPy wins** | 15 × 9, float64, transposed | 393.4 | 490.9 | 1.25× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,224.6 | 21,405.4 | 1.24× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,204.2 | 20,125.2 | 1.24× slower |
| Column-major output: multiply **NumPy wins** | 15 × 9, float64, transposed | 396.9 | 492.4 | 1.24× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 347.6 | 430.6 | 1.24× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,484.4 | 20,405.4 | 1.24× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,583.8 | 18,044.6 | 1.24× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 49,432.8 | 61,096.0 | 1.24× slower |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 688.0 | 847.8 | 1.23× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 14,763.8 | 18,124.8 | 1.23× slower |
| Column-major output: bitwise and **NumPy wins** | 15 × 9, int64, transposed | 384.8 | 471.6 | 1.23× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,684.4 | 20,445.4 | 1.23× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,703.8 | 17,984.6 | 1.22× slower |
| Column-major output: add **NumPy wins** | 15 × 9, int64, transposed | 396.1 | 484.4 | 1.22× slower |
| Column-major output: subtract **NumPy wins** | 15 × 9, float64, transposed | 401.9 | 491.4 | 1.22× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,744.0 | 19,245.0 | 1.22× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,604.4 | 20,265.2 | 1.22× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 14,984.0 | 18,284.8 | 1.22× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,383.4 | 16,324.4 | 1.22× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,403.6 | 16,344.2 | 1.22× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,244.6 | 21,005.4 | 1.22× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,403.4 | 16,324.2 | 1.22× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,264.2 | 19,805.2 | 1.22× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,824.4 | 20,485.4 | 1.22× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,224.4 | 20,965.4 | 1.22× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,423.4 | 16,324.2 | 1.22× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 334.3 | 406.1 | 1.21× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,844.6 | 21,645.6 | 1.21× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 352.2 | 425.4 | 1.21× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,924.0 | 18,004.6 | 1.21× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,403.4 | 16,164.2 | 1.21× slower |
| ravel multi index **NumPy wins** | 3 elements | 638.5 | 769.0 | 1.20× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 14,743.8 | 17,744.6 | 1.20× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,863.8 | 17,884.6 | 1.20× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,403.6 | 16,104.2 | 1.20× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,403.6 | 16,084.2 | 1.20× slower |
| Column-major output: logical or **NumPy wins** | 15 × 9, float64, transposed | 398.9 | 478.4 | 1.20× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,404.4 | 20,865.4 | 1.20× slower |
| Slice assignment **NumPy wins** | 4 × 4 × 8, int64 to float64, reversed middle axis | 306.0 | 366.7 | 1.20× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 356.9 | 426.9 | 1.20× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,483.6 | 16,124.2 | 1.20× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 1,525.6 | 1,819.3 | 1.19× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 425.6 | 507.1 | 1.19× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,883.8 | 17,624.6 | 1.18× slower |
| Column-major output: invert **NumPy wins** | 15 × 9, int64, transposed | 344.6 | 406.1 | 1.18× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 40,330.4 | 47,312.4 | 1.17× slower |
| Column-major output: negative **NumPy wins** | 15 × 9, float64, transposed | 370.4 | 433.4 | 1.17× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 24,306.4 | 28,367.4 | 1.17× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 6,394.7 | 7,447.0 | 1.16× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 1,489.1 | 1,731.6 | 1.16× slower |
| concatenate: rank 4, float64, contiguous, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 813,761.8 | 945,935.0 | 1.16× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,615.1 | 6,503.8 | 1.16× slower |
| Column-major output: logical xor **NumPy wins** | 15 × 9, float64, transposed | 436.4 | 503.9 | 1.15× slower |
| Contour: bound column add **NumPy wins** | 1,000 × 2, float64 | 498.0 | 574.5 | 1.15× slower |
| divide: rank 1, same shape, in-place **NumPy wins** | 300,000, float64 | 63,313.9 | 72,977.9 | 1.15× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 6,551.0 | 7,547.9 | 1.15× slower |
| Column-major output: floor **NumPy wins** | 15 × 9, float64, transposed | 354.6 | 408.3 | 1.15× slower |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,802.9 | 6,679.8 | 1.15× slower |
| Column-major output: absolute **NumPy wins** | 15 × 9, float64, transposed | 354.9 | 408.4 | 1.15× slower |
| integer operator.power **NumPy wins** | 1,024 elements, int64 | 1,506.7 | 1,732.0 | 1.15× slower |
| Column-major output: sqrt **NumPy wins** | 15 × 9, float64, transposed | 368.4 | 423.4 | 1.15× slower |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 6,308.8 | 7,245.7 | 1.15× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 411.1 | 471.8 | 1.15× slower |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 6,279.2 | 7,190.1 | 1.15× slower |
| interp **NumPy wins** | 128 × 128, strided float64 queries, 2 samples | 46,541.9 | 53,247.9 | 1.14× slower |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 6,220.7 | 7,110.8 | 1.14× slower |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,657.0 | 6,451.9 | 1.14× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 49,993.0 | 56,734.8 | 1.13× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 21,837.3 | 24,771.0 | 1.13× slower |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,666.0 | 6,422.8 | 1.13× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 41,050.8 | 46,472.2 | 1.13× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 6,327.4 | 7,154.6 | 1.13× slower |
| Column-major output: logical and **NumPy wins** | 15 × 9, float64, transposed | 419.2 | 473.9 | 1.13× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 21,937.0 | 24,771.0 | 1.13× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 21,937.0 | 24,737.3 | 1.13× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 22,904.0 | 25,671.0 | 1.12× slower |
| Arguments: ravel multi index order **NumPy wins** | 8 coordinates, F order | 1,006.2 | 1,127.0 | 1.12× slower |
| in-place power **NumPy wins** | 1,024 elements | 900.0 | 1,000.0 | 1.11× slower |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 69,443.9 | 77,151.8 | 1.11× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 3,100.0 | 1.11× slower |
| bitwise xor: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 76,585.9 | 84,787.8 | 1.11× slower |
| concatenate: rank 4, int64, contiguous, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 815,757.8 | 902,338.8 | 1.11× slower |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 6,467.9 | 7,144.2 | 1.10× slower |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,633.4 | 6,192.8 | 1.10× slower |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,651.1 | 6,190.9 | 1.10× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 25,546.6 | 27,927.2 | 1.09× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 43,351.2 | 47,372.4 | 1.09× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,701.0 | 6,226.7 | 1.09× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 557.3 | 606.5 | 1.09× slower |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 79,443.8 | 86,433.8 | 1.09× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 7,079.5 | 7,702.0 | 1.09× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 23,886.2 | 25,846.8 | 1.08× slower |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,711.7 | 6,179.5 | 1.08× slower |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,524.1 | 9,213.1 | 1.08× slower |
| Column-major output: logical not **NumPy wins** | 16 × 8, float64, transposed | 385.9 | 415.9 | 1.08× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,006.8 | 28,027.2 | 1.08× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,211.9 | 6,671.0 | 1.07× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 25,386.6 | 27,227.2 | 1.07× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,261.6 | 6,708.3 | 1.07× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,163.3 | 3,385.5 | 1.07× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,755.6 | 9,338.5 | 1.07× slower |
| Contour: column slice add **NumPy wins** | 1,000 × 2, float64 | 742.5 | 791.0 | 1.07× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 45,952.0 | 48,952.8 | 1.07× slower |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,385.6 | 8,930.5 | 1.06× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 620.0 | 660.0 | 1.06× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,247.2 | 6,645.5 | 1.06× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 24,270.7 | 25,804.3 | 1.06× slower |
| hstack: rank 4, int64, reversed, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 939,347.6 | 995,641.2 | 1.06× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,146.8 | 27,647.4 | 1.06× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,372.0 | 1,446.0 | 1.05× slower |
| Column-major output: logical not **NumPy wins** | 15 × 9, float64, transposed | 393.8 | 414.8 | 1.05× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 25,246.4 | 26,547.0 | 1.05× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,800.0 | 12,400.0 | 1.05× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,111.7 | 6,420.0 | 1.05× slower |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,412.1 | 8,826.3 | 1.05× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,386.0 | 1,454.0 | 1.05× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,254.2 | 6,548.5 | 1.05× slower |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,468.9 | 8,858.3 | 1.05× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,386.0 | 8,757.1 | 1.04× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,318.6 | 6,594.4 | 1.04× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,327.0 | 27,447.2 | 1.04× slower |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,921.7 | 9,300.4 | 1.04× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,382.0 | 1,440.0 | 1.04× slower |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,479.7 | 8,828.3 | 1.04× slower |
| Arguments: tobytes order **NumPy wins** | 8 × 3, float64 | 244.5 | 254.5 | 1.04× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,475.2 | 6,731.5 | 1.04× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,382.0 | 1,436.0 | 1.04× slower |
| fmin **NumPy wins** | 1,024 elements | 487.5 | 506.3 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,900.0 | 1.04× slower |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,846.5 | 9,153.1 | 1.03× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 3,100.0 | 1.03× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 3,100.0 | 1.03× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 280,147.0 | 289,482.0 | 1.03× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,000.5 | 12,400.0 | 1.03× slower |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,290.0 | 1,330.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 65.8 | 67.8 | 1.03× slower |
| concatenate: rank 4, int64, stepped, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 1,106,526.0 | 1,140,134.0 | 1.03× slower |
| concatenate: rank 4, float64, reversed, axis=2 **NumPy wins** | 35,937 × 2 × 3 × 3 | 928,888.8 | 957,035.6 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.8 | 68.8 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.5 | 69.5 | 1.03× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 58,575.4 | 60,275.6 | 1.03× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 495,939.2 | 509,382.4 | 1.03× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,504.8 | 19,005.0 | 1.03× slower |
| logical xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 9,108.2 | 9,352.2 | 1.03× slower |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,394.7 | 8,596.3 | 1.02× slower |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,058.0 | 9,274.0 | 1.02× slower |
| bitwise xor: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 9,220.0 | 9,426.0 | 1.02× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 22,385.8 | 22,866.0 | 1.02× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,603.6 | 8,782.5 | 1.02× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 61,596.0 | 62,836.4 | 1.02× slower |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,405.7 | 8,559.8 | 1.02× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 9,810.2 | 9,984.2 | 1.02× slower |
| Contour: minimum identical **NumPy wins** | 4,096 elements | 843.7 | 858.3 | 1.02× slower |
| arccos **NumPy wins** | 1,024 elements | 4,276.0 | 4,341.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 67.3 | 68.3 | 1.01× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 28,427.4 | 28,707.4 | 1.01× slower |
| arctan2 **NumPy wins** | 1,024 elements | 8,384.7 | 8,466.2 | 1.01× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 15,569.3 | 15,702.7 | 1.01× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 9,726.2 | 9,800.2 | 1.01× slower |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,720.1 | 7,778.1 | 1.01× slower |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,568.2 | 8,625.6 | 1.01× slower |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,653.7 | 8,708.3 | 1.01× slower |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,854.8 | 10,909.3 | 1.01× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 24,126.4 | 24,226.4 | 1.00× slower |
| hstack: rank 4, int64, contiguous, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 831,781.6 | 834,282.2 | 1.00× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 14,802.3 | 14,835.7 | 1.00× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 22,405.8 | 22,445.8 | 1.00× slower |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,620.8 | 8,621.3 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.4 | 1.00× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,100.0 | 16,100.0 | 1.00× slower |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,825.0 | 18,825.0 | same speed |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | 1.00× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | 1.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,503.5 | 2,503.2 | 1.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.5 | 900.0 | 1.00× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 50,413.2 | 50,293.0 | 1.00× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,644.6 | 8,616.8 | 1.00× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 400.6 | 399.1 | 1.00× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 222,954.3 | 221,817.4 | 1.01× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 80,067.4 | 79,657.4 | 1.01× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,724.1 | 7,680.1 | 1.01× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,344.2 | 9,278.2 | 1.01× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,150.2 | 9,082.2 | 1.01× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 415.6 | 412.5 | 1.01× faster |
| fmin.different | 1,024 elements | 463.0 | 459.3 | 1.01× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,560.0 | 7,498.0 | 1.01× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 8,046.1 | 7,972.1 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 20,500.0 | 1.01× faster |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 61,367.1 | 60,755.0 | 1.01× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,529.3 | 2,503.5 | 1.01× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,525.8 | 22,265.8 | 1.01× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,906.1 | 10,778.2 | 1.01× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 25,226.6 | 24,926.4 | 1.01× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,718.0 | 7,626.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 16,100.0 | 1.01× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,160.2 | 9,042.1 | 1.01× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,625.0 | 18,384.8 | 1.01× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,431.8 | 9,296.8 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 13,300.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 13,200.0 | 1.02× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 22,285.8 | 21,945.6 | 1.02× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 9,696.0 | 9,546.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 18,800.5 | 1.02× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 44,507.7 | 43,807.7 | 1.02× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,674.2 | 9,518.2 | 1.02× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 402.6 | 396.1 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 12,000.0 | 1.02× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,822.5 | 5,724.0 | 1.02× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,756.1 | 7,624.1 | 1.02× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,346.2 | 22,946.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 11,301.0 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 11,200.0 | 1.02× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,895.7 | 4,809.2 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,900.0 | 1.02× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,984.1 | 7,836.1 | 1.02× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,591.5 | 7,448.0 | 1.02× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 8,000.1 | 7,848.1 | 1.02× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,685.0 | 18,324.8 | 1.02× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 11,122.2 | 10,900.0 | 1.02× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 311.6 | 305.3 | 1.02× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 424.6 | 416.1 | 1.02× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 422.7 | 414.1 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 18,900.5 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,300.0 | 1.02× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,606.0 | 7,440.0 | 1.02× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 34,939.3 | 34,172.7 | 1.02× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,674.0 | 7,504.0 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,826.5 | 9,607.7 | 1.02× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,542.8 | 9,325.3 | 1.02× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,643.7 | 11,370.2 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 20,601.0 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,819.5 | 5,679.7 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.5 | 12,000.0 | 1.03× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,137,913.6 | 1,109,266.6 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,769.2 | 6,597.7 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,300.0 | 1.03× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 423.5 | 412.5 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,101.0 | 14,700.0 | 1.03× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,721.5 | 7,515.5 | 1.03× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 422.1 | 410.6 | 1.03× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 235,563.1 | 229,058.7 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,598.1 | 71,543.6 | 1.03× faster |
| Array method: tolist | 3 elements | 128.0 | 124.4 | 1.03× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,372.0 | 9,108.0 | 1.03× faster |
| Array protocol: len | 3 int64 elements | 55.1 | 53.6 | 1.03× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 404.6 | 393.1 | 1.03× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 23,066.0 | 22,405.8 | 1.03× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,402.2 | 9,132.2 | 1.03× faster |
| take | 1,024 elements | 1,360.8 | 1,321.5 | 1.03× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,110.0 | 8,842.0 | 1.03× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 8,058.1 | 7,812.1 | 1.03× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,035.8 | 6,816.2 | 1.03× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,210.2 | 8,922.2 | 1.03× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,860.3 | 7,612.8 | 1.03× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 35,572.7 | 34,439.3 | 1.03× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,122.2 | 8,830.2 | 1.03× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 8,174.0 | 7,910.0 | 1.03× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,672.1 | 7,424.1 | 1.03× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 401.6 | 388.6 | 1.03× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,902.2 | 9,580.2 | 1.03× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 50,393.2 | 48,732.8 | 1.03× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 25,606.8 | 24,746.4 | 1.03× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 8,074.1 | 7,800.1 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,600.5 | 11,200.0 | 1.04× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,026.8 | 25,126.6 | 1.04× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 419.1 | 404.6 | 1.04× faster |
| minimum | 35,937 × 1, float64 | 9,498.3 | 9,167.3 | 1.04× faster |
| Contour: add row in-place | 31 × 3, float64 | 540.5 | 521.5 | 1.04× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 426.6 | 411.6 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.5 | 10,900.0 | 1.04× faster |
| log10 | 1,024 elements | 5,306.6 | 5,115.1 | 1.04× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 427.3 | 411.7 | 1.04× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 423.6 | 408.1 | 1.04× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 7,698.0 | 7,416.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 14,450.0 | 1.04× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,724.0 | 7,440.0 | 1.04× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,824.1 | 7,536.1 | 1.04× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 9,926.2 | 9,550.2 | 1.04× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,406.2 | 9,048.2 | 1.04× faster |
| cos | 1,024 elements | 4,211.1 | 4,050.1 | 1.04× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,466.2 | 22,565.8 | 1.04× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 910.9 | 875.6 | 1.04× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 25,586.8 | 24,586.4 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 209.3 | 200.8 | 1.04× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 40,976.5 | 39,294.4 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,300.0 | 1.04× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 595.0 | 570.3 | 1.04× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 430.5 | 412.5 | 1.04× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 429.7 | 411.7 | 1.04× faster |
| arcsin | 1,024 elements | 4,130.4 | 3,957.7 | 1.04× faster |
| arctan | 1,024 elements | 3,441.3 | 3,297.3 | 1.04× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 8,218.1 | 7,872.1 | 1.04× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 401.1 | 384.1 | 1.04× faster |
| expm1 | 1,024 elements | 3,872.9 | 3,706.4 | 1.04× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,326.2 | 8,924.2 | 1.05× faster |
| tan | 1,024 elements | 4,586.8 | 4,388.3 | 1.05× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,925.0 | 18,104.8 | 1.05× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 425.1 | 406.6 | 1.05× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 410.1 | 392.1 | 1.05× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 7,832.0 | 7,486.0 | 1.05× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 500,803.4 | 478,518.0 | 1.05× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 26,046.8 | 24,886.4 | 1.05× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,740.0 | 37,006.3 | 1.05× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 22,205.8 | 21,205.4 | 1.05× faster |
| sin | 1,024 elements | 3,918.2 | 3,741.4 | 1.05× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 16,764.4 | 16,004.2 | 1.05× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,806.1 | 7,452.1 | 1.05× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 407.6 | 389.1 | 1.05× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 982,718.2 | 938,027.4 | 1.05× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 317.7 | 303.2 | 1.05× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,973.3 | 37,173.0 | 1.05× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,101,771.6 | 1,050,518.8 | 1.05× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,220.2 | 8,790.2 | 1.05× faster |
| Contour: add row in-place | 36 × 2, float64 | 545.0 | 519.5 | 1.05× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 952,627.0 | 907,752.7 | 1.05× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 262,377.3 | 250,008.7 | 1.05× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 286,948.3 | 273,379.3 | 1.05× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 34,539.0 | 32,905.7 | 1.05× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 15,436.0 | 14,702.3 | 1.05× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 818.8 | 779.5 | 1.05× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,361.7 | 6,056.5 | 1.05× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,704.8 | 17,804.6 | 1.05× faster |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 12,081.6 | 11,496.6 | 1.05× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 35,439.3 | 33,705.7 | 1.05× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,880.1 | 7,494.1 | 1.05× faster |
| Contour: add row in-place | 32 × 3, float64 | 547.0 | 520.0 | 1.05× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 8,288.1 | 7,878.1 | 1.05× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,760.0 | 7,374.0 | 1.05× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,836.1 | 7,446.1 | 1.05× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,929.5 | 5,634.0 | 1.05× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 87,105.8 | 82,749.9 | 1.05× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,938.2 | 9,440.2 | 1.05× faster |
| arcsinh | 1,024 elements | 7,026.9 | 6,673.9 | 1.05× faster |
| log1p | 1,024 elements | 5,034.6 | 4,780.0 | 1.05× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 431.6 | 409.6 | 1.05× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 24,966.4 | 23,686.2 | 1.05× faster |
| sinh | 1,024 elements | 6,633.4 | 6,288.8 | 1.05× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,769.3 | 7,362.8 | 1.06× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 36,306.3 | 34,406.0 | 1.06× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 23,246.2 | 22,025.6 | 1.06× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 49,793.0 | 47,152.2 | 1.06× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,804.2 | 14,964.0 | 1.06× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 9,384.0 | 8,882.0 | 1.06× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,804.8 | 17,764.8 | 1.06× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 9,622.0 | 9,084.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,854.7 | 84,827.0 | 1.06× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 401.6 | 379.1 | 1.06× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 44,307.7 | 41,807.0 | 1.06× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 9,354.2 | 8,826.2 | 1.06× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,874.1 | 7,428.1 | 1.06× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,306.0 | 21,985.6 | 1.06× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 5,676.0 | 5,350.9 | 1.06× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 427.1 | 402.6 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,155.0 | 15,222.5 | 1.06× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 422.1 | 397.6 | 1.06× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 800.0 | 1.06× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,900.2 | 9,314.2 | 1.06× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 36,539.7 | 34,372.3 | 1.06× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 25,626.8 | 24,106.2 | 1.06× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 35,339.3 | 33,239.0 | 1.06× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 35,872.7 | 33,739.0 | 1.06× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,685.2 | 18,504.8 | 1.06× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 9,404.0 | 8,836.0 | 1.06× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,894.1 | 7,416.1 | 1.06× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 196,872.5 | 184,820.9 | 1.07× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 23,804.0 | 22,337.0 | 1.07× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 25,846.8 | 24,246.2 | 1.07× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 409.6 | 384.1 | 1.07× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 9,412.0 | 8,824.0 | 1.07× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 422.1 | 395.1 | 1.07× faster |
| Contour: add row in-place | 40 × 2, float64 | 554.0 | 518.5 | 1.07× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 243,347.2 | 227,574.6 | 1.07× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 39,607.0 | 37,039.7 | 1.07× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 4,482.5 | 4,191.6 | 1.07× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 24,006.4 | 22,445.8 | 1.07× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 167,401.2 | 156,498.6 | 1.07× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 434.7 | 406.2 | 1.07× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 400.1 | 373.6 | 1.07× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 42,274.0 | 39,406.7 | 1.07× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,091.8 | 6,610.7 | 1.07× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 427.6 | 398.6 | 1.07× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 39,706.7 | 37,006.0 | 1.07× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 18,805.0 | 17,524.6 | 1.07× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 965,777.8 | 899,481.6 | 1.07× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,892.1 | 7,348.1 | 1.07× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 26,026.8 | 24,226.4 | 1.07× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 404.6 | 376.6 | 1.07× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,177,290.2 | 1,095,750.0 | 1.07× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 35,939.7 | 33,439.0 | 1.07× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 401.6 | 373.6 | 1.07× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,844.8 | 17,524.6 | 1.08× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 19,365.2 | 18,004.6 | 1.08× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 962,397.0 | 894,500.4 | 1.08× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 63,603.9 | 59,111.9 | 1.08× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 24,506.4 | 22,766.0 | 1.08× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 36,073.0 | 33,506.0 | 1.08× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 407.1 | 378.1 | 1.08× faster |
| sin out **Below 2.0×** | 512 elements | 2,240.1 | 2,080.1 | 1.08× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,384.8 | 17,064.4 | 1.08× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 5,725.9 | 5,313.4 | 1.08× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 45,341.0 | 42,073.7 | 1.08× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 225,971.3 | 209,622.4 | 1.08× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 411.6 | 381.6 | 1.08× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 404.6 | 375.1 | 1.08× faster |
| Contour: add row in-place | 48 × 2, float64 | 568.0 | 526.5 | 1.08× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 246,637.8 | 228,508.7 | 1.08× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 24,337.3 | 22,537.0 | 1.08× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,005.0 | 17,584.6 | 1.08× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 162,199.0 | 150,076.0 | 1.08× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 16,784.4 | 15,524.2 | 1.08× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 3,050.0 | 1.08× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 3,000.0 | 1.08× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,165.5 | 7,536.0 | 1.08× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 427.6 | 394.6 | 1.08× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 439.6 | 405.6 | 1.08× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 14,863.8 | 13,683.6 | 1.09× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,604.4 | 15,284.0 | 1.09× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,824.2 | 14,563.8 | 1.09× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 5,588.4 | 5,138.4 | 1.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,850.0 | 1.09× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 24,771.0 | 22,770.7 | 1.09× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 14,824.0 | 13,623.6 | 1.09× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 19,405.0 | 17,824.6 | 1.09× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 16,684.4 | 15,324.0 | 1.09× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 24,937.7 | 22,903.7 | 1.09× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,724.2 | 15,344.0 | 1.09× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,604.4 | 15,224.0 | 1.09× faster |
| Arguments: array copy | 8 × 3, float64 | 111.3 | 102.0 | 1.09× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,950.0 | 6,370.0 | 1.09× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 16,744.4 | 15,344.0 | 1.09× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,724.4 | 15,324.0 | 1.09× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 229,057.0 | 209,870.4 | 1.09× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 42,607.0 | 39,006.7 | 1.09× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,854.5 | 1,697.2 | 1.09× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,524.8 | 16,944.4 | 1.09× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,784.2 | 14,423.8 | 1.09× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 234,829.9 | 214,568.2 | 1.09× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 229,880.7 | 209,580.1 | 1.10× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,944.0 | 14,523.6 | 1.10× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,803.8 | 13,483.6 | 1.10× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,803.8 | 13,483.6 | 1.10× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 46,674.7 | 42,507.3 | 1.10× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 16,744.4 | 15,243.8 | 1.10× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,824.0 | 14,403.6 | 1.10× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,843.5 | 1,677.5 | 1.10× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,924.2 | 14,483.6 | 1.10× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 4,609.9 | 4,191.6 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 11,606.5 | 10,549.1 | 1.10× faster |
| Array method: tobytes | 3 elements | 95.6 | 86.8 | 1.10× faster |
| Contour: add row in-place | 47 × 2, float64 | 575.5 | 522.5 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 76,282.9 | 69,252.8 | 1.10× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 407.1 | 369.1 | 1.10× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 16,024.2 | 14,503.8 | 1.10× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,827.0 | 1,652.0 | 1.11× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 11,880.9 | 10,741.8 | 1.11× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,803.8 | 13,383.6 | 1.11× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,847.2 | 1,670.0 | 1.11× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,800.0 | 1.11× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,884.2 | 14,343.8 | 1.11× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 426.6 | 385.1 | 1.11× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,851.5 | 1,670.7 | 1.11× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 14,903.8 | 13,443.4 | 1.11× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,823.8 | 13,363.6 | 1.11× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 434.1 | 391.1 | 1.11× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,154.3 | 2,841.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,159.4 | 2,843.0 | 1.11× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,931.3 | 2,637.2 | 1.11× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 14,903.8 | 13,403.6 | 1.11× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 26,104.3 | 23,470.7 | 1.11× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,850.5 | 1,663.0 | 1.11× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,383.6 | 12,903.2 | 1.11× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,044.2 | 14,383.8 | 1.12× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,044.2 | 14,383.8 | 1.12× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 5,788.5 | 5,188.4 | 1.12× faster |
| Contour: isfinite all | 16,384 elements | 2,725.0 | 2,441.7 | 1.12× faster |
| Contour: minimum identical | 10,000 elements | 2,355.0 | 2,110.0 | 1.12× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 12,562.8 | 11,255.3 | 1.12× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 92,716.0 | 83,047.3 | 1.12× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,044.2 | 14,363.8 | 1.12× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 14,383.6 | 12,863.4 | 1.12× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,084.2 | 14,383.8 | 1.12× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,363.8 | 12,843.4 | 1.12× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 16,064.2 | 14,363.8 | 1.12× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 4,637.2 | 4,146.2 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 112.5 | 100.5 | 1.12× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 19,805.2 | 17,684.6 | 1.12× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,320.4 | 8,321.1 | 1.12× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 14,483.8 | 12,923.4 | 1.12× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,182.7 | 9,081.5 | 1.12× faster |
| Contour: minimum identical | 2,048 elements | 532.0 | 474.2 | 1.12× faster |
| Output reuse: argmax **Below 2.0×** | 512 × 3, float64 | 2,139.2 | 1,906.5 | 1.12× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 427.1 | 380.6 | 1.12× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 16,164.2 | 14,403.8 | 1.12× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 16,164.2 | 14,403.6 | 1.12× faster |
| Contour: minimum identical | 16,384 elements | 3,825.0 | 3,408.3 | 1.12× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 239,975.5 | 213,709.8 | 1.12× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 93,449.3 | 83,214.3 | 1.12× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,144.0 | 13,463.4 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 4,800.0 | 1.12× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,912.2 | 2,585.7 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,225.9 | 1,086.9 | 1.13× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,855.9 | 2,530.0 | 1.13× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 14,423.6 | 12,763.4 | 1.13× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,423.8 | 12,763.4 | 1.13× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,608.0 | 42,107.3 | 1.13× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,602.5 | 1,415.7 | 1.13× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,118.8 | 1,869.9 | 1.13× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 42,674.0 | 37,639.7 | 1.13× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 15,502.7 | 13,669.0 | 1.13× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 14,403.8 | 12,683.4 | 1.14× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,249.0 | 3,738.2 | 1.14× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 407.1 | 358.1 | 1.14× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 47,974.7 | 42,107.0 | 1.14× faster |
| argsort | 64 × 64, bool, strided axis 0 | 25,968.7 | 22,788.1 | 1.14× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 16,891.4 | 14,813.7 | 1.14× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,493.4 | 8,322.6 | 1.14× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 9,389.1 | 8,226.4 | 1.14× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,888.9 | 2,529.4 | 1.14× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 25,404.3 | 22,237.0 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 94,916.3 | 83,047.7 | 1.14× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 28,287.4 | 24,746.4 | 1.14× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 414.1 | 362.1 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 224.8 | 196.3 | 1.15× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 12,698.6 | 11,082.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 196.3 | 171.3 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,710.0 | 52,917.6 | 1.15× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 416.1 | 362.6 | 1.15× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 45,741.3 | 39,840.0 | 1.15× faster |
| Arguments: ravel multi index modes | 8 elements | 680.5 | 591.7 | 1.15× faster |
| power | 1,024 elements | 6,808.2 | 5,914.8 | 1.15× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,383.4 | 11,623.0 | 1.15× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 414.8 | 359.8 | 1.15× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 13,403.6 | 11,623.0 | 1.15× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 3,954.1 | 3,427.8 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,812.0 | 1,570.0 | 1.15× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 12,819.6 | 11,088.5 | 1.16× faster |
| pow | 1,024 elements | 6,870.6 | 5,938.1 | 1.16× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 99,383.7 | 85,881.3 | 1.16× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 3,930.7 | 3,395.2 | 1.16× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 4,867.7 | 4,200.7 | 1.16× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 408.0 | 351.8 | 1.16× faster |
| Arguments: unique equal nan | 512 elements | 6,985.0 | 6,020.0 | 1.16× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 429.6 | 370.1 | 1.16× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,166.2 | 2,725.2 | 1.16× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,423.4 | 11,543.0 | 1.16× faster |
| fmax | 1,024 elements | 473.8 | 407.0 | 1.16× faster |
| Contour: isfinite all | 10,000 elements | 1,875.0 | 1,610.0 | 1.16× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,403.6 | 11,503.0 | 1.17× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,383.4 | 11,483.0 | 1.17× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 3,988.3 | 3,419.3 | 1.17× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 6,101.0 | 5,225.9 | 1.17× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 13,403.6 | 11,463.0 | 1.17× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,529.7 | 3,013.7 | 1.17× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,314.1 | 7,951.3 | 1.17× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 8,538.9 | 7,288.7 | 1.17× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 97,016.3 | 82,747.3 | 1.17× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 5,600.9 | 4,775.8 | 1.17× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 98,283.3 | 83,714.3 | 1.17× faster |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 14,648.0 | 12,475.9 | 1.17× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,554.6 | 3,025.9 | 1.17× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,326.6 | 7,938.9 | 1.17× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 436.1 | 371.1 | 1.18× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 45,374.7 | 38,606.7 | 1.18× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 8,539.0 | 7,263.6 | 1.18× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 394.7 | 335.5 | 1.18× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 48,241.3 | 40,940.0 | 1.18× faster |
| bincount | 1,024 elements | 1,263.7 | 1,072.2 | 1.18× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,314.0 | 7,901.4 | 1.18× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 396.3 | 336.0 | 1.18× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,173.3 | 33,172.3 | 1.18× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 8,789.0 | 7,438.7 | 1.18× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 401.2 | 339.5 | 1.18× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 13,383.4 | 11,322.8 | 1.18× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 99,750.3 | 84,381.0 | 1.18× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 339.1 | 286.8 | 1.18× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 9,776.6 | 8,263.9 | 1.18× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 6,892.1 | 5,819.2 | 1.18× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 439.6 | 371.1 | 1.18× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 396.8 | 334.7 | 1.19× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 98,317.0 | 82,914.0 | 1.19× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 4,300.0 | 1.19× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 343.3 | 289.3 | 1.19× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 6,892.1 | 5,801.0 | 1.19× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 13,483.6 | 11,343.0 | 1.19× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 9,801.6 | 8,226.4 | 1.19× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 43,240.7 | 36,273.0 | 1.19× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 437.6 | 367.1 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,870.7 | 3,243.9 | 1.19× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 398.7 | 334.0 | 1.19× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 4,528.1 | 3,791.5 | 1.19× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,351.6 | 7,826.4 | 1.19× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 344.3 | 288.1 | 1.20× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 15,502.7 | 12,968.7 | 1.20× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 365.1 | 305.3 | 1.20× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 11,156.4 | 9,327.8 | 1.20× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 205.5 | 171.8 | 1.20× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 49,275.0 | 41,174.0 | 1.20× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 953,717.0 | 796,817.8 | 1.20× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 8,501.4 | 7,101.3 | 1.20× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,401.6 | 7,851.3 | 1.20× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,389.1 | 7,838.9 | 1.20× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 339.3 | 283.1 | 1.20× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 6,992.1 | 5,828.3 | 1.20× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 414.6 | 345.6 | 1.20× faster |
| in-place power | 3 elements | 600.0 | 500.0 | 1.20× faster |
| zeros | 1,024 elements | 201.5 | 167.8 | 1.20× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,439.1 | 7,863.9 | 1.20× faster |
| Array method: reshape | 1,024 elements | 167.8 | 139.8 | 1.20× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,900.0 | 1.20× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 790.0 | 1.20× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 364.8 | 303.3 | 1.20× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,266.5 | 4,374.5 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 184.4 | 153.1 | 1.20× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 8,539.0 | 7,088.7 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 182.8 | 151.6 | 1.21× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 344.6 | 285.3 | 1.21× faster |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 15,198.5 | 12,572.9 | 1.21× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,908.0 | 1,578.0 | 1.21× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 362.5 | 299.8 | 1.21× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,440.0 | 33,439.0 | 1.21× faster |
| integer mod | 1,024 elements, int64 | 1,640.2 | 1,356.2 | 1.21× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,662.3 | 2,200.4 | 1.21× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 343.8 | 284.1 | 1.21× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 368.8 | 304.6 | 1.21× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,951.7 | 8,213.9 | 1.21× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,023.6 | 8,270.1 | 1.21× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,992.1 | 8,239.6 | 1.21× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 8,551.4 | 7,051.1 | 1.21× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 363.8 | 299.5 | 1.21× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 7,655.9 | 6,301.1 | 1.22× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 1,886.0 | 1,552.0 | 1.22× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 7,046.6 | 5,791.9 | 1.22× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 13,694.5 | 11,255.0 | 1.22× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 343.8 | 282.6 | 1.22× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,631.7 | 7,092.3 | 1.22× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,914.0 | 1,572.0 | 1.22× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 187.5 | 153.9 | 1.22× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 41,973.7 | 34,439.0 | 1.22× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 8,539.0 | 7,001.2 | 1.22× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,600.0 | 1.22× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 447,671.9 | 366,508.2 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 448,042.3 | 366,573.8 | 1.22× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,912.0 | 1,564.0 | 1.22× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,037,029.2 | 847,503.8 | 1.22× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,240.4 | 5,913.0 | 1.22× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,658.7 | 7,069.3 | 1.22× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,076.7 | 8,226.4 | 1.22× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 343.8 | 280.6 | 1.23× faster |
| log2 | 1,024 elements | 3,678.1 | 2,999.7 | 1.23× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 744.9 | 607.4 | 1.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,349.7 | 1,099.5 | 1.23× faster |
| unique | 1,024 elements | 8,172.9 | 6,656.9 | 1.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,362.5 | 1,109.7 | 1.23× faster |
| Arguments: bincount minlength | 512 elements | 860.0 | 700.0 | 1.23× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 394.2 | 320.8 | 1.23× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 188.3 | 153.1 | 1.23× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 43,141.0 | 35,072.7 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 146.5 | 119.0 | 1.23× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 363.6 | 295.3 | 1.23× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 755.5 | 613.0 | 1.23× faster |
| Array method: transpose | 3 elements | 210.3 | 170.5 | 1.23× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 6,213.6 | 5,038.4 | 1.23× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 18,744.8 | 15,183.8 | 1.23× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 6,646.6 | 5,382.8 | 1.23× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 444,876.4 | 360,231.7 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,684.3 | 1,363.8 | 1.24× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 8,639.0 | 6,988.6 | 1.24× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 6,673.8 | 5,391.8 | 1.24× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 4,038.8 | 3,262.5 | 1.24× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 761.0 | 614.0 | 1.24× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 189.9 | 153.1 | 1.24× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 347.1 | 279.8 | 1.24× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 11,833.0 | 9,537.6 | 1.24× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,681.9 | 1,355.2 | 1.24× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 767.5 | 618.0 | 1.24× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 6,658.3 | 5,358.1 | 1.24× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,137.6 | 5,737.4 | 1.24× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 4,053.0 | 3,257.7 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.5 | 8,600.0 | 1.24× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 352.8 | 283.0 | 1.25× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 4,673.5 | 3,746.1 | 1.25× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,269.0 | 4,220.0 | 1.25× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 4,076.9 | 3,262.4 | 1.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,250.0 | 1,000.0 | 1.25× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 1,000.0 | 1.25× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 350.0 | 280.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 457.5 | 366.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 800.0 | 1.25× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,174.0 | 5,737.4 | 1.25× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 11,637.6 | 9,305.6 | 1.25× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,201.3 | 5,755.5 | 1.25× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 7,501.3 | 5,991.9 | 1.25× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,183.1 | 5,737.4 | 1.25× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 6,728.4 | 5,373.6 | 1.25× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 6,728.5 | 5,373.6 | 1.25× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 64,511.0 | 51,475.7 | 1.25× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 11,218.1 | 8,950.5 | 1.25× faster |
| Arguments: identity dtype | 512 × 512, int64 | 19,550.0 | 15,579.9 | 1.25× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 4,091.1 | 3,257.7 | 1.26× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 452,139.3 | 359,869.5 | 1.26× faster |
| determinant | 32 × 32 | 6,222.3 | 4,952.4 | 1.26× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 6,719.3 | 5,346.4 | 1.26× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,537.7 | 5,991.9 | 1.26× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,173.0 | 3,316.7 | 1.26× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,546.8 | 5,992.0 | 1.26× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 778.0 | 617.5 | 1.26× faster |
| integer remainder | 1,024 elements, int64 | 1,713.9 | 1,359.6 | 1.26× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 6,201.0 | 4,913.4 | 1.26× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,174.0 | 5,682.8 | 1.26× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,164.9 | 5,673.7 | 1.26× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 323,177.6 | 255,781.4 | 1.26× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 52,142.0 | 41,240.3 | 1.26× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 754.5 | 596.5 | 1.26× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 15,569.3 | 12,302.3 | 1.27× faster |
| Array protocol: reversed | 3 int64 elements | 283.7 | 224.0 | 1.27× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,963.6 | 3,128.7 | 1.27× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,944.6 | 3,109.0 | 1.27× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,493.4 | 2,749.6 | 1.27× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 750.8 | 590.6 | 1.27× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 51,575.7 | 40,540.0 | 1.27× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 259,243.7 | 203,767.7 | 1.27× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 9,464.1 | 7,438.8 | 1.27× faster |
| Arguments: astype copy | 8 × 3, float64 | 128.5 | 101.0 | 1.27× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,410.0 | 1,108.0 | 1.27× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,219.5 | 5,664.6 | 1.27× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 755.5 | 592.5 | 1.28× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 351.0 | 275.3 | 1.28× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,201.2 | 5,646.5 | 1.28× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 6,855.7 | 5,373.6 | 1.28× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,422.0 | 1,114.0 | 1.28× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,173.8 | 5,618.4 | 1.28× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 61,810.7 | 48,408.3 | 1.28× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,226.1 | 4,875.7 | 1.28× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,151.1 | 4,813.4 | 1.28× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,416.0 | 1,108.0 | 1.28× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,412.0 | 1,104.0 | 1.28× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,412.0 | 1,104.0 | 1.28× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 9,414.1 | 7,351.2 | 1.28× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 52,909.0 | 41,307.0 | 1.28× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 731.5 | 571.0 | 1.28× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 362.0 | 282.2 | 1.28× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,659.8 | 2,851.6 | 1.28× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 52,642.3 | 40,973.7 | 1.28× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 982.3 | 764.5 | 1.28× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 62,944.3 | 48,975.0 | 1.29× faster |
| log | 1,024 elements | 3,670.9 | 2,850.2 | 1.29× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 6,201.1 | 4,813.4 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 195.3 | 151.6 | 1.29× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,393.1 | 5,736.6 | 1.29× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,922.1 | 5,366.2 | 1.29× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,404.3 | 5,734.6 | 1.29× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 4,413.3 | 3,413.0 | 1.29× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,876.6 | 2,997.3 | 1.29× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,036.3 | 5,439.6 | 1.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 850.0 | 1.29× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 62,710.7 | 48,408.0 | 1.30× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,672.6 | 2,833.6 | 1.30× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 75,619.6 | 58,255.2 | 1.30× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,947.6 | 5,343.4 | 1.30× faster |
| square | 1,024 elements | 416.8 | 320.6 | 1.30× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,962.1 | 5,345.6 | 1.30× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 4,413.3 | 3,388.0 | 1.30× faster |
| isclose | 128 × 128, strided int64, broadcast column | 48,778.3 | 37,436.4 | 1.30× faster |
| Array method: min | 1,024 elements | 472.9 | 362.8 | 1.30× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 311.0 | 238.5 | 1.30× faster |
| Array method: max | 1,024 elements | 456.5 | 349.7 | 1.31× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 491,107.1 | 375,918.6 | 1.31× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 326.8 | 250.0 | 1.31× faster |
| squared length | 16,384 values, packed bool | 805.5 | 616.2 | 1.31× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,263.5 | 4,788.4 | 1.31× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,673.8 | 5,091.8 | 1.31× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 434,594.8 | 331,517.0 | 1.31× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 702.2 | 535.0 | 1.31× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,988.3 | 5,321.9 | 1.31× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 798.8 | 608.2 | 1.31× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,574.0 | 3,482.5 | 1.31× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 63,649.1 | 48,456.9 | 1.31× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 31,839.0 | 24,237.3 | 1.31× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,692.1 | 5,091.7 | 1.31× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 4,746.3 | 3,609.7 | 1.31× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 12,356.0 | 9,394.6 | 1.32× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 764.8 | 581.2 | 1.32× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 2,500.0 | 1,900.0 | 1.32× faster |
| Array method: ravel | 3 elements | 113.9 | 86.6 | 1.32× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 503,892.2 | 381,902.3 | 1.32× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 6,746.6 | 5,110.0 | 1.32× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 501,453.0 | 379,575.4 | 1.32× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,155.5 | 874.3 | 1.32× faster |
| radians | 3 elements | 213.7 | 161.7 | 1.32× faster |
| count nonzero | 16,384 values, packed bool | 802.2 | 606.5 | 1.32× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 1,267,413.3 | 957,828.0 | 1.32× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 4,764.5 | 3,600.6 | 1.32× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 11,010.1 | 8,316.4 | 1.32× faster |
| Arguments: interp boundaries | 512 elements | 1,975.0 | 1,490.0 | 1.33× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 6,792.1 | 5,119.1 | 1.33× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,000.0 | 1.33× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 11,441.9 | 8,612.2 | 1.33× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 330.2 | 248.3 | 1.33× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 795.7 | 598.1 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Contour: same column | 10,000 × 2, float64 | 180.0 | 135.0 | 1.33× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 1,480.0 | 1,110.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 340.7 | 255.5 | 1.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,256.6 | 5,440.6 | 1.33× faster |
| rad2deg | 3 elements | 217.9 | 163.2 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 317.2 | 237.5 | 1.34× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 317.2 | 237.5 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 501,367.7 | 374,384.7 | 1.34× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 115,188.5 | 85,956.8 | 1.34× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 52,417.5 | 39,107.4 | 1.34× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,031.8 | 6,722.2 | 1.34× faster |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 82,769.8 | 61,469.9 | 1.35× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 510.7 | 379.0 | 1.35× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 311.1 | 230.7 | 1.35× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,414.1 | 6,976.3 | 1.35× faster |
| power | 3 elements | 258.6 | 191.6 | 1.35× faster |
| Arguments: take clip | 512 × 3, float64 | 1,890.0 | 1,400.0 | 1.35× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 600.0 | 1.35× faster |
| degrees | 3 elements | 218.5 | 161.8 | 1.35× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,006.8 | 6,662.2 | 1.35× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 842.3 | 623.0 | 1.35× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,455.0 | 1,075.6 | 1.35× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 311.3 | 230.0 | 1.35× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,489.3 | 1,099.5 | 1.35× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 209.5 | 154.5 | 1.36× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 314.8 | 232.0 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,000.0 | 1.36× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 950.0 | 700.0 | 1.36× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 31,838.7 | 23,437.3 | 1.36× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,564.1 | 7,038.8 | 1.36× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 319.8 | 235.2 | 1.36× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 323.0 | 237.2 | 1.36× faster |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 7,438.0 | 5,462.2 | 1.36× faster |
| deg2rad | 3 elements | 225.6 | 165.6 | 1.36× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 333.3 | 244.5 | 1.36× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 428,713.8 | 314,454.0 | 1.36× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 6,701.1 | 4,915.1 | 1.36× faster |
| pow | 3 elements | 261.4 | 191.2 | 1.37× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 309.8 | 226.5 | 1.37× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 7,329.4 | 5,351.8 | 1.37× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 306.5 | 223.8 | 1.37× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 687.1 | 501.6 | 1.37× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 315.2 | 230.0 | 1.37× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 120,373.9 | 87,815.3 | 1.37× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 11,137.3 | 8,119.1 | 1.37× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,235.0 | 900.0 | 1.37× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.37× faster |
| in-place true divide | 1,024 elements | 1,100.0 | 800.0 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| Array method: reshape | 3 elements | 167.6 | 121.8 | 1.38× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 393.7 | 286.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 342.2 | 248.4 | 1.38× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 298.5 | 216.5 | 1.38× faster |
| linalg.det | 32 × 32 | 6,950.0 | 5,038.9 | 1.38× faster |
| abs | 1,024 elements | 369.3 | 267.4 | 1.38× faster |
| absolute | 1,024 elements | 386.4 | 279.1 | 1.38× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 360.0 | 260.0 | 1.38× faster |
| Contour: same column | 40 × 2, float64 | 159.5 | 115.0 | 1.39× faster |
| integer multiply | 1,024 elements, int64 | 612.5 | 441.1 | 1.39× faster |
| hypot | 1,024 elements | 4,334.5 | 3,120.7 | 1.39× faster |
| floor | 1,024 elements | 369.6 | 266.1 | 1.39× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 297.0 | 213.5 | 1.39× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 9,628.9 | 6,919.5 | 1.39× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 294.0 | 211.3 | 1.39× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 343.0 | 246.1 | 1.39× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 345.3 | 247.7 | 1.39× faster |
| integer power | 3 elements, int64 | 239.0 | 171.4 | 1.39× faster |
| Array method: ravel | 1,024 elements | 120.0 | 86.0 | 1.40× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 317.3 | 226.8 | 1.40× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,647.1 | 6,892.1 | 1.40× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 9,710.8 | 6,928.5 | 1.40× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,638.0 | 6,874.0 | 1.40× faster |
| sqrt | 1,024 elements | 572.2 | 408.0 | 1.40× faster |
| ceil | 1,024 elements | 370.9 | 264.2 | 1.40× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 5,101.0 | 3,634.0 | 1.40× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,237.6 | 5,146.4 | 1.41× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,719.5 | 1,933.7 | 1.41× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,262.6 | 5,869.5 | 1.41× faster |
| Output reuse: take **Below 2.0×** | 512 × 3, float64 | 2,009.0 | 1,423.7 | 1.41× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 237,008.2 | 167,913.0 | 1.41× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,680.0 | 1,190.0 | 1.41× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,801.0 | 3,400.7 | 1.41× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 76,019.8 | 53,754.0 | 1.41× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 402.7 | 284.5 | 1.42× faster |
| where | 1,024 elements | 1,059.6 | 747.9 | 1.42× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,240.6 | 5,814.5 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,949.3 | 2,080.5 | 1.42× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 65,223.1 | 45,998.8 | 1.42× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 217.8 | 153.6 | 1.42× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 4,719.0 | 3,327.9 | 1.42× faster |
| integer negative | 1,024 elements, int64 | 377.0 | 265.7 | 1.42× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 31,738.7 | 22,337.0 | 1.42× faster |
| negative | 1,024 elements | 377.8 | 265.9 | 1.42× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 694.5 | 488.7 | 1.42× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,237.6 | 5,091.8 | 1.42× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 14,930.5 | 10,500.3 | 1.42× faster |
| exp | 1,024 elements | 3,253.5 | 2,284.9 | 1.42× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,786.3 | 4,056.8 | 1.43× faster |
| nvarray | 1,024 elements | 213.6 | 149.7 | 1.43× faster |
| rint | 1,024 elements | 410.8 | 287.8 | 1.43× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 31,805.3 | 22,270.7 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,264.8 | 5,082.7 | 1.43× faster |
| maximum | 1,024 elements | 434.0 | 303.7 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,701.2 | 1,189.9 | 1.43× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 290.7 | 203.2 | 1.43× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 44,374.0 | 31,005.3 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,817.2 | 1,968.4 | 1.43× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 276.0 | 192.7 | 1.43× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 340.6 | 237.5 | 1.43× faster |
| minimum | 1,024 elements | 433.3 | 301.7 | 1.44× faster |
| Arguments: empty dtype | 8 × 3, int64 | 217.7 | 151.5 | 1.44× faster |
| Output reuse: logical or **Below 2.0×** | 15 × 9, float64, column-major input and output | 400.8 | 278.8 | 1.44× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,401.3 | 5,146.3 | 1.44× faster |
| integer operator.multiply | 1,024 elements, int64 | 633.7 | 440.6 | 1.44× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 44,240.7 | 30,738.7 | 1.44× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 44,241.0 | 30,738.3 | 1.44× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 3,600.5 | 2,500.5 | 1.44× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,866.6 | 4,062.3 | 1.44× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 900.0 | 1.44× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,600.4 | 14,252.3 | 1.45× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,259.0 | 2,946.3 | 1.45× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,718.9 | 3,264.2 | 1.45× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 60,701.9 | 41,977.9 | 1.45× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,267.4 | 2,950.5 | 1.45× faster |
| integer pow | 3 elements, int64 | 251.1 | 173.6 | 1.45× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,737.2 | 3,273.3 | 1.45× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 44,574.3 | 30,772.0 | 1.45× faster |
| integer operator.negative | 1,024 elements, int64 | 376.3 | 259.7 | 1.45× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,304.9 | 2,971.3 | 1.45× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 35,706.0 | 24,637.7 | 1.45× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 400.0 | 1.45× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 502.2 | 346.3 | 1.45× faster |
| empty | 1,024 elements | 153.2 | 105.6 | 1.45× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,313.2 | 2,971.3 | 1.45× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,430.0 | 5,805.0 | 1.45× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,800.8 | 3,300.6 | 1.45× faster |
| Contour: same column | 1,000 × 2, float64 | 159.5 | 109.5 | 1.46× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 393.6 | 270.0 | 1.46× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,279.9 | 2,933.8 | 1.46× faster |
| arange: bool | 1 elements | 201.5 | 138.0 | 1.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 492.7 | 337.3 | 1.46× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,047.0 | 6,192.0 | 1.46× faster |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 63,341.9 | 43,327.9 | 1.46× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,028.8 | 6,173.8 | 1.46× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 36,106.3 | 24,671.0 | 1.46× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 572.7 | 391.0 | 1.46× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,284.0 | 2,917.2 | 1.47× faster |
| Contour: isfinite all | 4,096 elements | 1,095.8 | 745.8 | 1.47× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 9,165.3 | 6,237.5 | 1.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 495.7 | 337.2 | 1.47× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,329.9 | 2,942.2 | 1.47× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,459.1 | 3,025.5 | 1.47× faster |
| where(condition): 1d | 8 elements | 310.0 | 210.0 | 1.48× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,565.0 | 1,060.0 | 1.48× faster |
| isfinite | 1,024 elements | 378.8 | 256.5 | 1.48× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,359.1 | 2,950.5 | 1.48× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,737.6 | 5,237.3 | 1.48× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 325,440.2 | 220,254.2 | 1.48× faster |
| Array method: astype | 1,024 elements | 467.4 | 315.8 | 1.48× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 19,503.3 | 13,169.0 | 1.48× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 19,503.3 | 13,169.0 | 1.48× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,463.3 | 3,013.0 | 1.48× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,719.5 | 5,210.0 | 1.48× faster |
| random.seed | seed value | 1,495.0 | 1,008.5 | 1.48× faster |
| trunc | 1,024 elements | 425.6 | 287.0 | 1.48× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,728.5 | 5,210.0 | 1.48× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 425.4 | 286.7 | 1.48× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 5,024.0 | 3,386.0 | 1.48× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 38,106.3 | 25,671.0 | 1.48× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 330.0 | 1.48× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 66,036.6 | 44,411.2 | 1.49× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 2,913.0 | 1,958.7 | 1.49× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 409.8 | 275.6 | 1.49× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,488.3 | 3,017.2 | 1.49× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 9,292.5 | 6,246.5 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 485.5 | 326.2 | 1.49× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 6,400.0 | 4,300.0 | 1.49× faster |
| divmod | 1,024 elements | 5,197.7 | 3,490.8 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 481.0 | 323.0 | 1.49× faster |
| nvarray | 3 elements | 128.3 | 86.1 | 1.49× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 19,636.7 | 13,169.0 | 1.49× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 429.0 | 287.5 | 1.49× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,828.6 | 5,246.4 | 1.49× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,743.3 | 1,838.4 | 1.49× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 19,703.3 | 13,202.3 | 1.49× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 430.0 | 288.0 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 524.5 | 351.2 | 1.49× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,509.1 | 3,017.2 | 1.49× faster |
| arctan2 | 3 elements | 257.3 | 172.2 | 1.49× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 2,917.2 | 1,950.3 | 1.50× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,060.6 | 1,376.3 | 1.50× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,637.0 | 2,427.6 | 1.50× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 692.2 | 462.0 | 1.50× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| Arguments: empty dtype | 512 × 3, int64 | 270.0 | 180.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 480.0 | 320.0 | 1.50× faster |
| float64 | scalar 1,024 | 126.8 | 84.5 | 1.50× faster |
| concatenate | 3 elements | 403.8 | 269.0 | 1.50× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,039.9 | 2,688.4 | 1.50× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 2,938.0 | 1,954.5 | 1.50× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,011.5 | 5,326.3 | 1.50× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 56,342.7 | 37,439.7 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 524.7 | 348.5 | 1.51× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 71,279.2 | 47,268.8 | 1.51× faster |
| float64 | scalar 3 | 123.0 | 81.5 | 1.51× faster |
| Output reuse: radians **Below 2.0×** | 8 × 3, float64 | 218.3 | 144.3 | 1.51× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 418.5 | 276.5 | 1.51× faster |
| allclose | 128 × 128, strided float64, broadcast column | 48,222.5 | 31,853.4 | 1.51× faster |
| Output reuse: degrees **Below 2.0×** | 8 × 3, float64 | 220.5 | 145.5 | 1.52× faster |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 76,845.3 | 50,684.9 | 1.52× faster |
| Output reuse: greater equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 350.1 | 230.8 | 1.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,770.7 | 1,167.2 | 1.52× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 19,804.9 | 13,050.0 | 1.52× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 605.5 | 398.8 | 1.52× faster |
| arange: bool | 2 elements | 209.3 | 137.8 | 1.52× faster |
| signbit | 1,024 elements | 358.6 | 236.0 | 1.52× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 352.2 | 231.8 | 1.52× faster |
| Output reuse: greater **Below 2.0×** | 15 × 9, float64, column-major input and output | 367.1 | 241.5 | 1.52× faster |
| arange: integer step float dtype | 576 elements | 515.3 | 338.8 | 1.52× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,322.0 | 868.7 | 1.52× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 2,667.1 | 1,752.7 | 1.52× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 70,378.7 | 46,241.0 | 1.52× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 416,522.6 | 273,627.4 | 1.52× faster |
| Output reuse: less **Below 2.0×** | 15 × 9, float64, column-major input and output | 344.6 | 226.3 | 1.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 482.2 | 316.5 | 1.52× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 320.0 | 210.0 | 1.52× faster |
| integer minimum | 1,024 elements, int64 | 422.3 | 277.1 | 1.52× faster |
| concatenate | 1,024 elements | 730.1 | 478.8 | 1.52× faster |
| arcsinh | 3 elements | 254.0 | 166.3 | 1.53× faster |
| sinh | 3 elements | 251.8 | 164.8 | 1.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 538.8 | 352.5 | 1.53× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 348.2 | 227.8 | 1.53× faster |
| unravel index | 1,024 elements | 1,841.6 | 1,202.8 | 1.53× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 99,150.3 | 64,744.0 | 1.53× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 425.0 | 277.5 | 1.53× faster |
| integer maximum | 1,024 elements, int64 | 423.5 | 276.4 | 1.53× faster |
| isclose | 128 × 128, strided float64, broadcast column | 47,694.7 | 31,109.1 | 1.53× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 450.0 | 1.53× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 23,045.8 | 15,023.8 | 1.53× faster |
| integer operator.power | 3 elements, int64 | 259.5 | 168.9 | 1.54× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 346.9 | 225.8 | 1.54× faster |
| Output reuse: less equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 345.6 | 224.8 | 1.54× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 394.5 | 256.5 | 1.54× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 283.5 | 184.2 | 1.54× faster |
| Output reuse: equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 361.1 | 234.5 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,331.0 | 863.2 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,861.7 | 1,206.3 | 1.54× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 352.0 | 228.0 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,891.0 | 1,223.8 | 1.55× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 395.0 | 255.5 | 1.55× faster |
| Output reuse: not equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 376.3 | 243.3 | 1.55× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,657.0 | 9,474.4 | 1.55× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 398.0 | 257.2 | 1.55× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 978,819.2 | 632,574.6 | 1.55× faster |
| zeros | 3 elements | 128.4 | 82.9 | 1.55× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,629.8 | 9,447.1 | 1.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 500.0 | 322.7 | 1.55× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 413.2 | 266.7 | 1.55× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 38,273.3 | 24,704.0 | 1.55× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 419.1 | 270.5 | 1.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 32,305.7 | 20,837.0 | 1.55× faster |
| Output reuse: logical xor **Below 2.0×** | 15 × 9, float64, column-major input and output | 418.3 | 269.6 | 1.55× faster |
| Array method: astype | 3 elements | 230.2 | 148.3 | 1.55× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 344.1 | 221.5 | 1.55× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 344.4 | 221.5 | 1.55× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 767.8 | 493.8 | 1.55× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,861.0 | 1,196.1 | 1.56× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 311,054.8 | 199,868.0 | 1.56× faster |
| integer operator.positive | 1,024 elements, int64 | 449.7 | 288.9 | 1.56× faster |
| Array method: copy | 1,024 elements | 318.4 | 204.5 | 1.56× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,870.7 | 15,935.1 | 1.56× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 23,505.8 | 15,043.8 | 1.56× faster |
| subtract | 1,024 elements | 431.7 | 276.2 | 1.56× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 296,353.0 | 189,466.6 | 1.56× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 515.5 | 329.0 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,855.5 | 1,183.6 | 1.57× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 299.5 | 191.0 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 56,676.3 | 36,139.7 | 1.57× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 56,543.0 | 35,973.0 | 1.57× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 38,573.3 | 24,537.3 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 56,476.3 | 35,873.0 | 1.57× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,875.3 | 9,447.1 | 1.57× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 32,038.7 | 20,337.0 | 1.58× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 71,345.3 | 45,274.3 | 1.58× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 3,140.0 | 1,990.0 | 1.58× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 71,045.3 | 45,007.3 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 56,376.3 | 35,706.0 | 1.58× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 950.0 | 1.58× faster |
| integer positive | 1,024 elements, int64 | 436.9 | 276.6 | 1.58× faster |
| log10 | 3 elements | 243.5 | 154.0 | 1.58× faster |
| square | 3 elements | 241.8 | 152.8 | 1.58× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 56,476.3 | 35,673.0 | 1.58× faster |
| integer absolute | 1,024 elements, int64 | 440.6 | 278.3 | 1.58× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,848.1 | 9,365.3 | 1.59× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 38,640.0 | 24,370.7 | 1.59× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,640.0 | 24,370.7 | 1.59× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 32,339.0 | 20,370.0 | 1.59× faster |
| Arguments: bincount minlength | 8 elements | 323.5 | 203.5 | 1.59× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 32,505.7 | 20,436.7 | 1.59× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 14,185.7 | 8,918.2 | 1.59× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 72,245.7 | 45,374.3 | 1.59× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 376.0 | 236.0 | 1.59× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 56,743.0 | 35,606.0 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,944.2 | 1,219.5 | 1.59× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,806.3 | 24,337.3 | 1.59× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 14,169.0 | 8,868.2 | 1.60× faster |
| add | 1,024 elements | 436.0 | 272.8 | 1.60× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 65,044.3 | 40,673.3 | 1.60× faster |
| sqrt out **Below 2.0×** | 512 elements | 480.0 | 300.1 | 1.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 867.7 | 542.1 | 1.60× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 3,909.0 | 2,442.1 | 1.60× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 64,844.0 | 40,507.0 | 1.60× faster |
| empty | 3 elements | 130.5 | 81.5 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,919.9 | 1,198.4 | 1.60× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 914.2 | 570.1 | 1.60× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 56,676.3 | 35,339.3 | 1.60× faster |
| integer equal | 1,024 elements, int64 | 394.0 | 245.6 | 1.60× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 366,871.8 | 228,637.2 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 652.7 | 406.6 | 1.61× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 350.0 | 218.0 | 1.61× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 867.2 | 539.6 | 1.61× faster |
| arcsin | 3 elements | 242.8 | 151.0 | 1.61× faster |
| multiply | 1,024 elements | 445.2 | 276.8 | 1.61× faster |
| bincount | 3 elements | 257.3 | 159.8 | 1.61× faster |
| expm1 | 3 elements | 243.8 | 151.3 | 1.61× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 7,665.0 | 4,755.4 | 1.61× faster |
| Arguments: bincount weights | 8 elements | 347.5 | 215.5 | 1.61× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 65,111.0 | 40,373.3 | 1.61× faster |
| log1p | 3 elements | 246.3 | 152.5 | 1.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 520.0 | 322.0 | 1.61× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 19,503.3 | 12,068.7 | 1.62× faster |
| Output reuse: sign **Below 2.0×** | 512 × 3, float64 | 940.5 | 581.8 | 1.62× faster |
| log2 | 3 elements | 237.8 | 147.0 | 1.62× faster |
| integer add | 1,024 elements, int64 | 466.6 | 288.4 | 1.62× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 19,470.0 | 12,035.3 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 868.0 | 536.5 | 1.62× faster |
| integer less | 1,024 elements, int64 | 415.0 | 256.2 | 1.62× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 3,917.3 | 2,417.1 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,666.4 | 1,028.1 | 1.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 542.7 | 334.7 | 1.62× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 3,892.4 | 2,400.4 | 1.62× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 19,736.7 | 12,168.7 | 1.62× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 3,917.3 | 2,412.9 | 1.62× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 380.0 | 234.0 | 1.62× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 7,737.7 | 4,764.5 | 1.62× faster |
| isinf | 1,024 elements | 383.8 | 236.3 | 1.62× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 800.0 | 1.63× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 150,792.0 | 92,782.3 | 1.63× faster |
| iterable | 1,024 elements | 111.8 | 68.8 | 1.63× faster |
| arctan | 3 elements | 240.0 | 147.5 | 1.63× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 3,892.3 | 2,392.1 | 1.63× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 859.7 | 528.1 | 1.63× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 5,700.0 | 3,500.0 | 1.63× faster |
| Arguments: repeat counts | 8 × 3, float64 | 617.0 | 378.5 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,900.0 | 1.63× faster |
| searchsorted | 1,024 elements | 9,491.8 | 5,817.2 | 1.63× faster |
| integer less equal | 1,024 elements, int64 | 416.3 | 255.1 | 1.63× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 402.0 | 246.0 | 1.63× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 19,670.0 | 12,035.3 | 1.63× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,240.0 | 1,370.0 | 1.64× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 3,959.0 | 2,421.2 | 1.64× faster |
| invert | 1,024 elements | 432.5 | 264.4 | 1.64× faster |
| Column-major output: square | 99 × 331, float64, transposed | 5,681.5 | 3,472.9 | 1.64× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 550.0 | 1.64× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 19,370.0 | 11,835.3 | 1.64× faster |
| integer greater equal | 1,024 elements, int64 | 396.3 | 242.1 | 1.64× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 657.4 | 401.2 | 1.64× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 3,954.8 | 2,412.9 | 1.64× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 195,649.2 | 119,351.7 | 1.64× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 358.3 | 218.5 | 1.64× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 654.7 | 399.2 | 1.64× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,338.1 | 3,254.6 | 1.64× faster |
| sin out **Below 2.0×** | 8 elements | 320.0 | 195.0 | 1.64× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 367.3 | 223.8 | 1.64× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 289.7 | 176.5 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 873.5 | 532.0 | 1.64× faster |
| Contour: column slice add | 40 × 2, float64 | 569.0 | 346.5 | 1.64× faster |
| column stack | 1,024 elements | 1,683.5 | 1,024.7 | 1.64× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,240.8 | 3,182.3 | 1.65× faster |
| Arguments: ravel multi index modes | 512 elements | 2,380.0 | 1,445.0 | 1.65× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,196.0 | 1,940.1 | 1.65× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,701.4 | 4,673.5 | 1.65× faster |
| integer abs | 1,024 elements, int64 | 437.5 | 265.3 | 1.65× faster |
| integer greater | 1,024 elements, int64 | 397.8 | 241.2 | 1.65× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 4,000.7 | 2,425.4 | 1.65× faster |
| less | 1,024 elements | 401.9 | 243.6 | 1.65× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 19,703.3 | 11,935.3 | 1.65× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,737.6 | 4,682.6 | 1.65× faster |
| log | 3 elements | 240.5 | 145.5 | 1.65× faster |
| equal | 1,024 elements | 400.1 | 242.0 | 1.65× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,265.0 | 1,370.0 | 1.65× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 19,403.3 | 11,735.3 | 1.65× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 334.4 | 1.65× faster |
| integer operator.absolute | 1,024 elements, int64 | 451.6 | 273.0 | 1.65× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 188,466.8 | 113,853.8 | 1.66× faster |
| true divide | 1,024 elements | 474.6 | 286.6 | 1.66× faster |
| greater equal | 1,024 elements | 401.6 | 242.5 | 1.66× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,650.0 | 1,600.0 | 1.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,671.9 | 1,008.6 | 1.66× faster |
| divide | 1,024 elements | 452.3 | 272.8 | 1.66× faster |
| bitwise invert | 1,024 elements | 439.7 | 265.1 | 1.66× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 20,136.7 | 12,135.3 | 1.66× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 19,703.3 | 11,868.7 | 1.66× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 189,821.4 | 114,140.0 | 1.66× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,853.4 | 2,316.8 | 1.66× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 90,415.7 | 54,342.7 | 1.66× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 191,071.4 | 114,831.1 | 1.66× faster |
| exp | 3 elements | 241.5 | 145.0 | 1.67× faster |
| less equal | 1,024 elements | 403.5 | 242.2 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| in-place add | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| iterable | 3 elements | 113.8 | 68.3 | 1.67× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 446.8 | 268.0 | 1.67× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 413.7 | 248.0 | 1.67× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 19,470.0 | 11,668.7 | 1.67× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 880.7 | 527.6 | 1.67× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 374.0 | 224.0 | 1.67× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 4,144.2 | 2,480.9 | 1.67× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,319.1 | 1,388.3 | 1.67× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 19,570.0 | 11,702.0 | 1.67× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 1,382,899.7 | 826,372.3 | 1.67× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 490.0 | 292.7 | 1.67× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 91,015.7 | 54,376.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,756.3 | 1,048.4 | 1.68× faster |
| bitwise not | 1,024 elements | 447.6 | 267.1 | 1.68× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 95,983.0 | 57,243.0 | 1.68× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 184,182.4 | 109,816.8 | 1.68× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,319.0 | 1,978.1 | 1.68× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 148,758.3 | 88,614.7 | 1.68× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,343.3 | 800.1 | 1.68× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,452.7 | 2,055.1 | 1.68× faster |
| Output reuse: concatenate **Below 2.0×** | 8 × 3, float64 | 469.7 | 279.5 | 1.68× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 19,503.3 | 11,602.0 | 1.68× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 476.3 | 283.1 | 1.68× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,225.5 | 1,912.8 | 1.69× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 11,930.6 | 7,072.7 | 1.69× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 378.0 | 224.0 | 1.69× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 30,505.0 | 18,069.7 | 1.69× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 30,405.3 | 18,003.3 | 1.69× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 11,930.6 | 7,058.4 | 1.69× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 524.0 | 310.0 | 1.69× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 19,503.3 | 11,535.3 | 1.69× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 6,976.1 | 4,125.6 | 1.69× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 12,002.0 | 7,086.9 | 1.69× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 92,882.3 | 54,809.3 | 1.69× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 30,572.0 | 18,036.3 | 1.70× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,221.4 | 1,900.3 | 1.70× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 122,617,238.3 | 72,323,754.8 | 1.70× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,467.4 | 2,633.8 | 1.70× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 242,840.4 | 143,155.6 | 1.70× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 91,682.3 | 54,042.3 | 1.70× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 20,136.7 | 11,868.7 | 1.70× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 942.7 | 555.6 | 1.70× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,635.3 | 6,267.7 | 1.70× faster |
| left shift | 1,024 elements | 510.1 | 300.6 | 1.70× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,246.4 | 1,912.8 | 1.70× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 780,995.6 | 460,074.2 | 1.70× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 30,505.0 | 17,970.0 | 1.70× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 296.3 | 174.5 | 1.70× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 84,982.2 | 50,053.0 | 1.70× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,059.1 | 7,101.1 | 1.70× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 14,185.7 | 8,351.3 | 1.70× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 10,769.3 | 6,338.1 | 1.70× faster |
| Arguments: astype dtype | 8 × 3, float64 | 223.5 | 131.5 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| prod | 1,024 elements | 2,217.6 | 1,304.5 | 1.70× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 14,202.3 | 8,351.3 | 1.70× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 683.6 | 402.0 | 1.70× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 30,572.0 | 17,970.0 | 1.70× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,457.9 | 2,619.5 | 1.70× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 30,871.7 | 18,136.7 | 1.70× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,271.4 | 1,921.2 | 1.70× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,044.9 | 7,072.6 | 1.70× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,026.1 | 4,125.6 | 1.70× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 517.7 | 304.0 | 1.70× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 149,158.3 | 87,548.0 | 1.70× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 687.1 | 403.1 | 1.70× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 382.0 | 224.0 | 1.71× faster |
| 2D logical and with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 555.1 | 325.4 | 1.71× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 870.0 | 510.0 | 1.71× faster |
| sign | 1,024 elements | 695.9 | 407.8 | 1.71× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 12,073.4 | 7,072.6 | 1.71× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 309.0 | 181.0 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,524.6 | 2,648.1 | 1.71× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 400.0 | 234.0 | 1.71× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 5,820.0 | 3,402.5 | 1.71× faster |
| operator.right shift | 1,024 elements | 568.9 | 332.5 | 1.71× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,657.0 | 2,136.7 | 1.71× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 594.5 | 347.3 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 30,772.0 | 17,969.7 | 1.71× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,088.8 | 4,138.1 | 1.71× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 194,834.5 | 113,695.1 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,505.5 | 2,629.0 | 1.71× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,400.5 | 1,983.6 | 1.71× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| in-place multiply | 1,024 elements | 1,200.0 | 700.0 | 1.71× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 91,915.7 | 53,609.3 | 1.71× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 913.2 | 532.6 | 1.71× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,978.9 | 2,319.5 | 1.72× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 12,187.9 | 7,101.3 | 1.72× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,187.7 | 7,101.1 | 1.72× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,254.8 | 1,896.2 | 1.72× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,214.0 | 5,363.4 | 1.72× faster |
| isfinite | 3 elements | 242.3 | 141.0 | 1.72× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 70,117.8 | 40,784.9 | 1.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,675.0 | 974.2 | 1.72× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,779.3 | 2,198.0 | 1.72× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 7,201.3 | 4,188.2 | 1.72× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 84,482.0 | 49,132.8 | 1.72× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,943.5 | 3,455.9 | 1.72× faster |
| arange: float stop | 576 elements | 516.1 | 300.1 | 1.72× faster |
| integer subtract | 1,024 elements, int64 | 469.0 | 272.6 | 1.72× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,126.5 | 5,300.9 | 1.72× faster |
| Contour: fill rows | 40 × 2, float64 | 424.5 | 246.5 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 6,938.8 | 4,025.6 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 31,105.3 | 18,036.3 | 1.72× faster |
| integer operator.greater | 1,024 elements, int64 | 419.0 | 242.8 | 1.73× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,279.7 | 1,900.3 | 1.73× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 8,015.6 | 4,643.6 | 1.73× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 192,498.2 | 111,429.6 | 1.73× faster |
| Array method: flatten | 1,024 elements | 339.4 | 196.4 | 1.73× faster |
| greater | 1,024 elements | 429.1 | 248.3 | 1.73× faster |
| Output reuse: logical and **Below 2.0×** | 99 × 331, float64, column-major input and output | 15,547.6 | 8,992.2 | 1.73× faster |
| bitwise and | 1,024 elements | 475.6 | 275.0 | 1.73× faster |
| bitwise or | 1,024 elements | 473.7 | 273.9 | 1.73× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 985.3 | 569.6 | 1.73× faster |
| hypot | 3 elements | 243.6 | 140.8 | 1.73× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 7,987.1 | 4,615.1 | 1.73× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,275.5 | 1,892.0 | 1.73× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,525.2 | 6,075.6 | 1.73× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 170,618.8 | 98,481.9 | 1.73× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,283.9 | 1,892.0 | 1.74× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 93,716.0 | 53,976.0 | 1.74× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 411.8 | 237.1 | 1.74× faster |
| integer operator.invert | 1,024 elements, int64 | 452.0 | 260.2 | 1.74× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 94,382.7 | 54,309.0 | 1.74× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,217.9 | 3,001.7 | 1.74× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 187,777.9 | 108,013.8 | 1.74× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 711.7 | 409.4 | 1.74× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,596.0 | 2,643.3 | 1.74× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,449.1 | 113,543.3 | 1.74× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 7,001.2 | 4,025.8 | 1.74× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 561.3 | 322.6 | 1.74× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,114.0 | 5,238.4 | 1.74× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,577.0 | 2,629.0 | 1.74× faster |
| Output reuse: logical or **Below 2.0×** | 99 × 331, float64, column-major input and output | 15,439.9 | 8,862.7 | 1.74× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 10,051.6 | 5,763.5 | 1.74× faster |
| Arguments: unravel index order | 8 coordinates, F order | 691.7 | 396.3 | 1.75× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 412.0 | 236.0 | 1.75× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 123,294.7 | 70,594.7 | 1.75× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 171,245.0 | 98,029.8 | 1.75× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 5,711.4 | 3,269.2 | 1.75× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,230,845.2 | 1,276,111.8 | 1.75× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 186,513.7 | 106,608.2 | 1.75× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 751.5 | 429.5 | 1.75× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 420.0 | 240.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| in-place right shift | 1,024 elements | 1,050.0 | 600.0 | 1.75× faster |
| in-place subtract | 1,024 elements | 1,050.5 | 600.0 | 1.75× faster |
| multiply: rank 2, same shape, in-place | 100,000 × 3, float64 | 64,553.9 | 36,859.9 | 1.75× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 492.7 | 281.2 | 1.75× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 400.5 | 228.5 | 1.75× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 598.7 | 341.5 | 1.75× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 8,044.3 | 4,586.6 | 1.75× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,063.6 | 4,025.6 | 1.75× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 8,072.9 | 4,600.7 | 1.75× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 405.6 | 231.1 | 1.76× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 198,016.0 | 112,799.3 | 1.76× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,220.2 | 7,530.1 | 1.76× faster |
| right shift | 1,024 elements | 570.3 | 324.7 | 1.76× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,139.1 | 5,200.9 | 1.76× faster |
| integer operator.less | 1,024 elements, int64 | 439.0 | 249.8 | 1.76× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 192,733.6 | 109,613.3 | 1.76× faster |
| integer operator.equal | 1,024 elements, int64 | 417.4 | 237.1 | 1.76× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 404.1 | 229.6 | 1.76× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 188,547.6 | 107,100.8 | 1.76× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 574.2 | 326.2 | 1.76× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 192,760.0 | 109,483.5 | 1.76× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 565.6 | 321.1 | 1.76× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,414,578.8 | 2,505,472.2 | 1.76× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 8,258.6 | 4,686.4 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 1,900.0 | 1.76× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 8,144.3 | 4,615.1 | 1.76× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,715.1 | 2,671.9 | 1.76× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 846.0 | 479.3 | 1.77× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 188,032.8 | 106,506.4 | 1.77× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,700.8 | 2,662.3 | 1.77× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 691.1 | 391.3 | 1.77× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,176.2 | 4,063.2 | 1.77× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 8,526.4 | 4,825.9 | 1.77× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 8,526.4 | 4,825.9 | 1.77× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 8,526.4 | 4,825.8 | 1.77× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 8,230.0 | 4,657.9 | 1.77× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 9,014.0 | 5,100.9 | 1.77× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 5,775.4 | 3,268.1 | 1.77× faster |
| integer not equal | 1,024 elements, int64 | 432.1 | 244.3 | 1.77× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 8,538.9 | 4,825.8 | 1.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 635.0 | 358.5 | 1.77× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,325.7 | 2,442.1 | 1.77× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 521.2 | 294.2 | 1.77× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 10,101.7 | 5,701.0 | 1.77× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,927.5 | 3,345.0 | 1.77× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 8,551.5 | 4,825.8 | 1.77× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,827.6 | 2,159.3 | 1.77× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 596.9 | 336.7 | 1.77× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 409.6 | 231.1 | 1.77× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,720.7 | 6,046.0 | 1.77× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 410.6 | 231.6 | 1.77× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,354.9 | 2,454.6 | 1.77× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,050.1 | 7,355.1 | 1.77× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 409.1 | 230.6 | 1.77× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,334.1 | 2,442.1 | 1.77× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 256,003.6 | 144,195.8 | 1.78× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 423.1 | 238.1 | 1.78× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 329.0 | 185.0 | 1.78× faster |
| fabs | 3 elements | 235.8 | 132.5 | 1.78× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 403.1 | 226.6 | 1.78× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 400.6 | 225.1 | 1.78× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,568.7 | 5,934.3 | 1.78× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 402.6 | 226.1 | 1.78× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,840.8 | 1,595.0 | 1.78× faster |
| sqrt out **Below 2.0×** | 8 elements | 285.1 | 160.0 | 1.78× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 604.0 | 339.0 | 1.78× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 410.0 | 230.0 | 1.78× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 144,408.0 | 80,995.3 | 1.78× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 188,268.4 | 105,527.6 | 1.78× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,148.1 | 4,565.5 | 1.78× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 489.5 | 274.3 | 1.78× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 8,187.1 | 4,586.4 | 1.79× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 403.6 | 226.1 | 1.79× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 146,024.3 | 81,780.7 | 1.79× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 413.6 | 231.6 | 1.79× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,698.7 | 1,510.8 | 1.79× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 402.1 | 225.1 | 1.79× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 402.1 | 225.1 | 1.79× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 413.1 | 231.1 | 1.79× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 414.1 | 231.6 | 1.79× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 149,925.3 | 83,814.0 | 1.79× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 433.1 | 242.1 | 1.79× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 2,462.9 | 1,375.2 | 1.79× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 403.1 | 225.1 | 1.79× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 6,126.0 | 3,420.0 | 1.79× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,830.5 | 2,138.5 | 1.79× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 412.1 | 230.1 | 1.79× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,955.1 | 7,230.1 | 1.79× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 414.1 | 231.1 | 1.79× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 536.3 | 299.2 | 1.79× faster |
| 2D logical or with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 546.9 | 305.1 | 1.79× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 435.1 | 242.6 | 1.79× faster |
| 2D logical or with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 538.3 | 300.0 | 1.79× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 9,176.6 | 5,113.4 | 1.79× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,151.2 | 1,198.5 | 1.80× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 404.1 | 225.1 | 1.80× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 404.1 | 225.1 | 1.80× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,138.5 | 1,747.9 | 1.80× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 486.1 | 270.6 | 1.80× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 415.1 | 231.1 | 1.80× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 424.0 | 236.0 | 1.80× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 416.1 | 231.6 | 1.80× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,317.4 | 2,400.4 | 1.80× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 539.9 | 300.0 | 1.80× faster |
| operator.left shift | 1,024 elements | 533.6 | 296.5 | 1.80× faster |
| in-place true divide | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 165,001.7 | 91,666.0 | 1.80× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 564.1 | 313.3 | 1.80× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 265,365.4 | 147,376.4 | 1.80× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 408.1 | 226.6 | 1.80× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 409.1 | 227.1 | 1.80× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 410.1 | 227.6 | 1.80× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,946.6 | 3,297.0 | 1.80× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 415.1 | 230.1 | 1.80× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 2,600.0 | 1,440.0 | 1.81× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 419.1 | 232.1 | 1.81× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 722.7 | 400.0 | 1.81× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 408.6 | 226.1 | 1.81× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 420.6 | 232.6 | 1.81× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 15,521.0 | 8,580.7 | 1.81× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 430.6 | 238.1 | 1.81× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 417.1 | 230.6 | 1.81× faster |
| operator.xor | 1,024 elements | 511.2 | 282.3 | 1.81× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 417.6 | 230.6 | 1.81× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 540.6 | 298.4 | 1.81× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 410.6 | 226.6 | 1.81× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 538.3 | 296.9 | 1.81× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 537.9 | 296.5 | 1.81× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 165,524.6 | 91,228.9 | 1.81× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,463.1 | 1,907.8 | 1.82× faster |
| Array method: copy | 3 elements | 170.4 | 93.8 | 1.82× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 167,441.8 | 92,204.7 | 1.82× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 418.0 | 230.0 | 1.82× faster |
| round.decimals | 1,024 elements | 2,190.8 | 1,205.3 | 1.82× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 671.9 | 369.5 | 1.82× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,772.4 | 1,524.8 | 1.82× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 550.0 | 1.82× faster |
| bitwise xor | 1,024 elements | 499.5 | 274.6 | 1.82× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 412.1 | 226.6 | 1.82× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 419.6 | 230.6 | 1.82× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,001.3 | 3,846.1 | 1.82× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 18,919.8 | 10,385.2 | 1.82× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 527.5 | 289.5 | 1.82× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 410.1 | 225.1 | 1.82× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 441.1 | 242.1 | 1.82× faster |
| 2D logical and with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 553.1 | 303.5 | 1.82× faster |
| integer operator.subtract | 1,024 elements, int64 | 489.3 | 268.5 | 1.82× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,775.9 | 1,523.1 | 1.82× faster |
| arange: integer step float dtype | 10,000 elements | 3,738.6 | 2,051.1 | 1.82× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 18,936.5 | 10,385.2 | 1.82× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,728.8 | 4,786.9 | 1.82× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 425.1 | 233.1 | 1.82× faster |
| Arguments: divmod partial out **Below 2.0×** | 512 × 3, float64 | 7,280.0 | 3,990.0 | 1.82× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 235.3 | 128.7 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,562.1 | 854.3 | 1.83× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 6,983.0 | 3,818.8 | 1.83× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 450.0 | 246.0 | 1.83× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 418.1 | 228.6 | 1.83× faster |
| arange: fractional step | 576 elements | 549.8 | 300.6 | 1.83× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 413.6 | 226.1 | 1.83× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 19,036.5 | 10,401.7 | 1.83× faster |
| minimum | 512 × 1, float64 | 397.2 | 217.0 | 1.83× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 425.1 | 232.1 | 1.83× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 545.3 | 297.7 | 1.83× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 552.7 | 301.6 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 167,638.8 | 91,426.2 | 1.83× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 424.6 | 231.6 | 1.83× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 7, float64 | 153,818.4 | 83,866.0 | 1.83× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,775.4 | 1,513.2 | 1.83× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 416.6 | 227.1 | 1.83× faster |
| arange: fractional step | 10,000 elements | 3,803.1 | 2,071.1 | 1.84× faster |
| arange: descending float | 576 elements | 550.6 | 299.8 | 1.84× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 269.2 | 146.5 | 1.84× faster |
| column stack | 3 elements | 1,144.2 | 622.4 | 1.84× faster |
| Contour: isfinite all | 2,048 elements | 892.8 | 485.6 | 1.84× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 416.6 | 226.6 | 1.84× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 302.7 | 164.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 2,045.7 | 1,109.3 | 1.84× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 682.0 | 369.5 | 1.85× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 542.2 | 293.8 | 1.85× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 432.0 | 234.0 | 1.85× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 11,844.9 | 6,415.4 | 1.85× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 19,086.7 | 10,335.2 | 1.85× faster |
| tan | 3 elements | 230.8 | 124.9 | 1.85× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 419.6 | 227.1 | 1.85× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 304.5 | 164.7 | 1.85× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 610.0 | 330.0 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| integer operator.add | 1,024 elements, int64 | 497.1 | 268.5 | 1.85× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 220,158.0 | 118,820.4 | 1.85× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,627.2 | 2,497.1 | 1.85× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,751.0 | 3,100.5 | 1.85× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,454.2 | 6,713.3 | 1.86× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 576.2 | 310.5 | 1.86× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,333.5 | 7,185.3 | 1.86× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 2,475.5 | 1,333.5 | 1.86× faster |
| arange: float stop | 10,000 elements | 3,717.1 | 2,001.6 | 1.86× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 538.3 | 289.9 | 1.86× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 2,800.0 | 1.86× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 27,947.0 | 15,043.6 | 1.86× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,006.5 | 2,156.0 | 1.86× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 855.0 | 460.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,550.8 | 834.4 | 1.86× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,168.8 | 1,166.9 | 1.86× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 11,873.4 | 6,386.9 | 1.86× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,277.6 | 20,027.6 | 1.86× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 405.1 | 217.6 | 1.86× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 432.0 | 232.0 | 1.86× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,237.5 | 1,735.6 | 1.87× faster |
| integer operator.greater equal | 1,024 elements, int64 | 446.0 | 239.0 | 1.87× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 424.6 | 227.6 | 1.87× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 11,945.0 | 6,401.1 | 1.87× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,992.1 | 3,746.1 | 1.87× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 219,417.8 | 117,540.2 | 1.87× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,979.5 | 3,201.8 | 1.87× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 451.6 | 241.6 | 1.87× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,618.2 | 2,470.1 | 1.87× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 27,640.9 | 14,778.7 | 1.87× faster |
| not equal | 1,024 elements | 461.7 | 246.7 | 1.87× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 11,930.6 | 6,372.6 | 1.87× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 305.2 | 163.0 | 1.87× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,321.5 | 2,840.8 | 1.87× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 406.6 | 217.1 | 1.87× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 159,375.9 | 85,032.3 | 1.87× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,002.0 | 6,401.0 | 1.88× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 191,856.5 | 102,279.0 | 1.88× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,064.8 | 3,764.3 | 1.88× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,882.9 | 1,535.4 | 1.88× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 405.1 | 215.6 | 1.88× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 414.6 | 220.6 | 1.88× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 630.1 | 335.2 | 1.88× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 410.1 | 218.1 | 1.88× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 11,987.7 | 6,372.4 | 1.88× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 422.6 | 224.6 | 1.88× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 88,915.0 | 47,241.3 | 1.88× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 658.6 | 349.6 | 1.88× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 30,271.7 | 16,069.3 | 1.88× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 89,082.0 | 47,274.7 | 1.88× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 416.6 | 221.1 | 1.88× faster |
| integer operator.not equal | 1,024 elements, int64 | 476.6 | 252.8 | 1.89× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 88,948.3 | 47,174.7 | 1.89× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,137.7 | 1,663.7 | 1.89× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,102.1 | 6,415.4 | 1.89× faster |
| Output reuse: signbit **Below 2.0×** | 8 × 3, float64 | 220.2 | 116.8 | 1.89× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 30,271.7 | 16,036.3 | 1.89× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 30,338.7 | 16,069.3 | 1.89× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 422.1 | 223.6 | 1.89× faster |
| ravel multi index | 1,024 elements | 3,793.9 | 2,009.1 | 1.89× faster |
| cos | 3 elements | 218.1 | 115.5 | 1.89× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 432.6 | 229.1 | 1.89× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,362.6 | 2,309.9 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 409.1 | 216.6 | 1.89× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 410.1 | 217.1 | 1.89× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 402.6 | 213.1 | 1.89× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,524.4 | 1,865.1 | 1.89× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 30,305.3 | 16,036.0 | 1.89× faster |
| Output reuse: sqrt **Below 2.0×** | 8 × 3, float64 | 206.5 | 109.2 | 1.89× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 553.9 | 293.0 | 1.89× faster |
| 3D vector unary plus | pre-existing rows | 233.8 | 123.7 | 1.89× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,299.7 | 1,744.4 | 1.89× faster |
| ptp | 1,024 elements | 1,605.5 | 848.6 | 1.89× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 10,076.8 | 5,325.9 | 1.89× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 88,882.0 | 46,974.7 | 1.89× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,338.4 | 1,764.2 | 1.89× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 15,505.6 | 8,193.9 | 1.89× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 30,538.7 | 16,136.0 | 1.89× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 423.1 | 223.6 | 1.89× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 12,116.3 | 6,401.1 | 1.89× faster |
| frombuffer.writable | 1,024 elements | 190.3 | 100.5 | 1.89× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 546.5 | 288.7 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,555.1 | 821.1 | 1.89× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 411.1 | 217.1 | 1.89× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 30,438.3 | 16,069.3 | 1.89× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 10,089.1 | 5,325.9 | 1.89× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 30,505.3 | 16,102.7 | 1.89× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 547.7 | 289.1 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| 2D logical and with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 553.1 | 291.8 | 1.90× faster |
| Array method: flatten | 3 elements | 184.8 | 97.5 | 1.90× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 84,601.2 | 44,611.2 | 1.90× faster |
| Output reuse: positive **Below 2.0×** | 8 × 3, float64 | 216.3 | 114.0 | 1.90× faster |
| arange: descending float | 10,000 elements | 3,726.9 | 1,963.8 | 1.90× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 411.1 | 216.6 | 1.90× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 402.6 | 212.1 | 1.90× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 403.6 | 212.6 | 1.90× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 433.1 | 228.1 | 1.90× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,154.2 | 1,660.5 | 1.90× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 402.1 | 211.6 | 1.90× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 403.1 | 212.1 | 1.90× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,429.3 | 2,329.0 | 1.90× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 402.6 | 211.6 | 1.90× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 402.6 | 211.6 | 1.90× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,227.4 | 1,695.7 | 1.90× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 403.6 | 212.1 | 1.90× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 15,466.5 | 8,123.6 | 1.90× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 407.6 | 214.1 | 1.90× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 408.6 | 214.6 | 1.90× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 404.1 | 212.1 | 1.91× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 414.6 | 217.6 | 1.91× faster |
| frombuffer.writable | 3 elements | 193.0 | 101.3 | 1.91× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,052.5 | 2,124.5 | 1.91× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 404.6 | 212.1 | 1.91× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 415.1 | 217.6 | 1.91× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 416.1 | 218.1 | 1.91× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 553.5 | 290.0 | 1.91× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 90,115.3 | 47,208.0 | 1.91× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,857,217.2 | 2,542,216.2 | 1.91× faster |
| random.rand | 1,024 elements | 3,952.7 | 2,068.7 | 1.91× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,213.7 | 1,681.7 | 1.91× faster |
| 2D logical or with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 583.2 | 305.1 | 1.91× faster |
| Output reuse: fabs **Below 2.0×** | 8 × 3, float64 | 238.5 | 124.8 | 1.91× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,813.2 | 1,470.2 | 1.91× faster |
| sin | 3 elements | 220.5 | 115.2 | 1.91× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 416.6 | 217.6 | 1.91× faster |
| 2D logical and with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 556.6 | 290.6 | 1.92× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 84,181.0 | 43,940.7 | 1.92× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 436.1 | 227.6 | 1.92× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 418.1 | 218.1 | 1.92× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 639.8 | 333.6 | 1.92× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,181.7 | 1,658.7 | 1.92× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 518,654.0 | 270,379.0 | 1.92× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 418.6 | 218.1 | 1.92× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 217,837.6 | 113,459.6 | 1.92× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 724.3 | 377.0 | 1.92× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 418.1 | 217.6 | 1.92× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,411.7 | 1,775.1 | 1.92× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,772.4 | 1,442.4 | 1.92× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 407.6 | 212.1 | 1.92× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 420.1 | 218.6 | 1.92× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,821.5 | 1,466.9 | 1.92× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 218,157.6 | 113,419.6 | 1.92× faster |
| Arguments: empty like shape | 8 × 3, float64 | 296.2 | 154.0 | 1.92× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,384,122.6 | 1,239,262.8 | 1.92× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 419.6 | 218.1 | 1.92× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 419.6 | 218.1 | 1.92× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 407.1 | 211.6 | 1.92× faster |
| 2D logical or with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 579.7 | 301.2 | 1.92× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 448.6 | 233.1 | 1.92× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 2,262.9 | 1,175.2 | 1.93× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,894.9 | 1,503.5 | 1.93× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 419.1 | 217.6 | 1.93× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 553.9 | 287.5 | 1.93× faster |
| Output reuse: isnan **Below 2.0×** | 8 × 3, float64 | 225.0 | 116.8 | 1.93× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 90,482.0 | 46,941.3 | 1.93× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 553.5 | 287.1 | 1.93× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 553.5 | 287.1 | 1.93× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,900.2 | 1,502.5 | 1.93× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 91,615.3 | 47,441.7 | 1.93× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 3,091.0 | 1,600.3 | 1.93× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,496.0 | 2,324.2 | 1.93× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,367.4 | 2,257.5 | 1.93× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,760.2 | 1,426.7 | 1.93× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 582.0 | 300.8 | 1.94× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 412.6 | 213.1 | 1.94× faster |
| Output reuse: isfinite **Below 2.0×** | 8 × 3, float64 | 226.8 | 117.0 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 244.3 | 126.0 | 1.94× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 664.5 | 342.7 | 1.94× faster |
| arccos | 3 elements | 221.8 | 114.3 | 1.94× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,368.4 | 1,736.0 | 1.94× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 466.0 | 240.0 | 1.94× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 262,183.4 | 134,992.8 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 890.2 | 458.2 | 1.94× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 413.6 | 212.6 | 1.95× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 78,874.1 | 40,531.8 | 1.95× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 3, float64/float64 | 1,969.4 | 1,011.5 | 1.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,543,008.4 | 2,332,719.4 | 1.95× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 555.5 | 285.2 | 1.95× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,858.4 | 1,466.9 | 1.95× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,357.0 | 1,209.5 | 1.95× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 87,781.7 | 45,041.0 | 1.95× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 291,330.6 | 149,456.2 | 1.95× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 200.0 | 1.95× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 557.8 | 285.9 | 1.95× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,189.8 | 1,122.3 | 1.95× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 417.1 | 213.6 | 1.95× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,202.3 | 1,127.3 | 1.95× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 631.6 | 323.3 | 1.95× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,453.1 | 2,276.6 | 1.96× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 9,514.1 | 4,863.3 | 1.96× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,615.1 | 2,357.5 | 1.96× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 382.0 | 195.0 | 1.96× faster |
| Output reuse: isinf **Below 2.0×** | 8 × 3, float64 | 227.8 | 116.2 | 1.96× faster |
| Output reuse: logical not **Below 2.0×** | 8 × 3, float64 | 227.8 | 116.2 | 1.96× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 92,715.7 | 47,308.0 | 1.96× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 630.9 | 321.9 | 1.96× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,035.5 | 527.7 | 1.96× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 630.5 | 321.1 | 1.96× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,207.0 | 1,123.8 | 1.96× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 640.6 | 326.2 | 1.96× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 8,474.0 | 4,314.2 | 1.96× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,051.1 | 1,044.1 | 1.96× faster |
| integer operator.positive | 3 elements, int64 | 234.0 | 119.1 | 1.97× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 74,150.2 | 37,711.2 | 1.97× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,945.1 | 989.1 | 1.97× faster |
| around.decimals | 1,024 elements | 2,394.8 | 1,217.5 | 1.97× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 417.1 | 212.1 | 1.97× faster |
| Output reuse: invert **Below 2.0×** | 8 × 3, int64 | 210.5 | 107.0 | 1.97× faster |
| Output reuse: floor **Below 2.0×** | 8 × 3, float64 | 213.0 | 108.3 | 1.97× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 6,434.4 | 3,267.2 | 1.97× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 418.6 | 212.6 | 1.97× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 13,352.0 | 6,777.3 | 1.97× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 430.6 | 218.6 | 1.97× faster |
| signbit | 3 elements | 236.5 | 120.0 | 1.97× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 283,128.6 | 143,534.8 | 1.97× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 117,893.3 | 59,734.9 | 1.97× faster |
| unravel index | 3 elements | 526.8 | 266.8 | 1.97× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 4, float64 | 111,915.7 | 56,635.0 | 1.98× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,309.4 | 1,168.4 | 1.98× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,510.3 | 2,281.4 | 1.98× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,346.3 | 1,186.5 | 1.98× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,230.7 | 1,633.6 | 1.98× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 450.0 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,677.4 | 1,352.7 | 1.98× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 262,163.6 | 132,452.2 | 1.98× faster |
| Output reuse: rint **Below 2.0×** | 8 × 3, float64 | 218.3 | 110.2 | 1.98× faster |
| Output reuse: argmin **Below 2.0×** | 512 × 3, float64 | 2,330.5 | 1,177.2 | 1.98× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,191.8 | 1,107.0 | 1.98× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 473.6 | 239.1 | 1.98× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,751.0 | 2,900.5 | 1.98× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,407.9 | 20,372.2 | 1.98× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,999.8 | 3,024.1 | 1.98× faster |
| Output reuse: negative **Below 2.0×** | 8 × 3, float64 | 214.5 | 108.0 | 1.99× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 434.1 | 218.6 | 1.99× faster |
| squared length | 128 values, stepped bool | 222.5 | 112.0 | 1.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,581.7 | 796.1 | 1.99× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,290,413.6 | 1,152,608.6 | 1.99× faster |
| Output reuse: abs **Below 2.0×** | 8 × 3, float64 | 214.7 | 108.0 | 1.99× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 632.5 | 317.5 | 1.99× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,390.0 | 1.99× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,695.0 | 3,357.4 | 1.99× faster |
| copysign | 3 elements | 266.3 | 133.5 | 1.99× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,384.6 | 3,700.6 | 2.00× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 469.1 | 235.1 | 2.00× faster |
| fmax | 3 elements | 270.5 | 135.5 | 2.00× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 3, float64 | 98,637.9 | 49,379.9 | 2.00× faster |
| isnan | 1,024 elements | 405.1 | 202.8 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| empty like | 3 elements | 206.0 | 103.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| in-place add | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place subtract | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place multiply | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,364.9 | 1,180.5 | 2.00× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,638.9 | 2,314.7 | 2.00× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,159.3 | 3,072.5 | 2.00× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,375.1 | 5,673.7 | 2.00× faster |
| rint | 3 elements | 235.8 | 117.5 | 2.01× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 147,958.0 | 73,712.3 | 2.01× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,368.0 | 1,178.9 | 2.01× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 107,595.1 | 53,538.2 | 2.01× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,022.7 | 1,006.2 | 2.01× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 600.0 | 298.4 | 2.01× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 379.3 | 188.5 | 2.01× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 3,162.4 | 1,571.7 | 2.01× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 539.1 | 267.6 | 2.01× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 145,557.7 | 72,245.3 | 2.01× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 3,062.4 | 1,519.3 | 2.02× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 3,148.1 | 1,557.4 | 2.02× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 8, float64 | 469.1 | 232.1 | 2.02× faster |
| arange: integer step | 576 elements | 556.3 | 275.0 | 2.02× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 380.9 | 188.3 | 2.02× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 15,742.3 | 7,774.9 | 2.02× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 602.7 | 297.6 | 2.02× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,869.1 | 1,910.1 | 2.03× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,165.3 | 1,068.6 | 2.03× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 5,974.9 | 2,948.6 | 2.03× faster |
| vstack | 1,024 elements | 1,689.0 | 832.9 | 2.03× faster |
| Output reuse: fmax | 512 × 3, float64 | 757.5 | 373.5 | 2.03× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.4 | 283.6 | 2.03× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 603.9 | 296.9 | 2.03× faster |
| integer positive | 3 elements, int64 | 212.7 | 104.5 | 2.03× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 540.6 | 265.6 | 2.04× faster |
| isinf | 3 elements | 241.3 | 118.5 | 2.04× faster |
| count nonzero | 3 elements | 224.5 | 110.3 | 2.04× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,283.3 | 7,505.3 | 2.04× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 14,629.8 | 7,183.1 | 2.04× faster |
| Contour: readonly view | 12 × 2, float64 | 189.5 | 93.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,755.5 | 861.3 | 2.04× faster |
| arange: float dtype | 10,000 elements | 3,741.4 | 1,835.3 | 2.04× faster |
| fmin | 3 elements | 276.3 | 135.5 | 2.04× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 546.5 | 268.0 | 2.04× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,684.1 | 5,726.9 | 2.04× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 604.3 | 296.1 | 2.04× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 543.8 | 266.4 | 2.04× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,645.5 | 18,918.9 | 2.04× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 3,191.0 | 1,562.1 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 637.1 | 311.7 | 2.04× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.8 | 300.8 | 2.04× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 14,647.9 | 7,164.9 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 946.9 | 462.9 | 2.05× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 109,579.1 | 53,535.4 | 2.05× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,021.9 | 987.3 | 2.05× faster |
| Output reuse: ceil | 8 × 3, float64 | 213.0 | 104.0 | 2.05× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 547.7 | 267.2 | 2.05× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 547.7 | 267.2 | 2.05× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 385.9 | 188.3 | 2.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 669.5 | 326.6 | 2.05× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 8,448.7 | 4,116.1 | 2.05× faster |
| Output reuse: trunc | 8 × 3, float64 | 213.5 | 104.0 | 2.05× faster |
| squared length | 16,384 values, stepped bool | 5,104.7 | 2,486.5 | 2.05× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.0 | 280.9 | 2.05× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,367.2 | 1,638.4 | 2.06× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,076.7 | 1,495.5 | 2.06× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,029.9 | 1,958.7 | 2.06× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 16,115.8 | 7,832.8 | 2.06× faster |
| Array method: readonly_view | 3 elements | 184.3 | 89.5 | 2.06× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 292,503.0 | 142,040.5 | 2.06× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 173,313.5 | 84,144.1 | 2.06× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,000.4 | 971.0 | 2.06× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 578.1 | 280.5 | 2.06× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,929.6 | 936.1 | 2.06× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,895.7 | 5,769.7 | 2.06× faster |
| Array method: readonly_view | 1,024 elements | 184.8 | 89.5 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,716.0 | 831.3 | 2.06× faster |
| integer remainder | 3 elements, int64 | 239.1 | 115.7 | 2.07× faster |
| trunc | 3 elements | 241.3 | 116.8 | 2.07× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 694.5 | 335.9 | 2.07× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 15,517.9 | 7,505.3 | 2.07× faster |
| isnan | 3 elements | 244.0 | 118.0 | 2.07× faster |
| Contour: readonly view | 1,000 × 2, float64 | 193.5 | 93.5 | 2.07× faster |
| vstack | 3 elements | 1,266.2 | 611.6 | 2.07× faster |
| Arguments: transpose axes | 512 × 3, float64 | 435.0 | 210.0 | 2.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 718.8 | 346.9 | 2.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 696.5 | 335.9 | 2.07× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 552.4 | 266.4 | 2.07× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,319.6 | 1,600.2 | 2.07× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 551.2 | 265.6 | 2.08× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 465.1 | 224.1 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 667.6 | 321.5 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,309.4 | 1,110.9 | 2.08× faster |
| empty like | 1,024 elements | 237.0 | 114.0 | 2.08× faster |
| fromiter | 3 elements | 439.7 | 211.5 | 2.08× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 109,192.0 | 52,512.4 | 2.08× faster |
| Contour: readonly view | 100 × 2, float64 | 193.5 | 93.0 | 2.08× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,146.3 | 51,489.7 | 2.08× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,067.4 | 1,954.5 | 2.08× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 103,289.2 | 49,626.0 | 2.08× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 173,645.6 | 83,363.9 | 2.08× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 701.6 | 336.7 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,792.2 | 858.2 | 2.09× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 279,456.9 | 133,756.3 | 2.09× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,196.4 | 50,827.8 | 2.09× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 699.2 | 334.4 | 2.09× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,088.2 | 1,954.5 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 784.4 | 375.0 | 2.09× faster |
| Arguments: eye dtype | 512 × 3, int64 | 910.0 | 435.0 | 2.09× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 3,229.1 | 1,543.1 | 2.09× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,745.3 | 3,222.7 | 2.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.8 | 266.4 | 2.09× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 613.3 | 292.6 | 2.10× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,719.1 | 4,159.6 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 681.6 | 325.0 | 2.10× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,496.0 | 2,143.2 | 2.10× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,075.7 | 1,942.0 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 355.9 | 169.5 | 2.10× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 288,243.4 | 137,227.7 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 553.9 | 263.7 | 2.10× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,133.9 | 1,490.8 | 2.10× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 699.7 | 332.8 | 2.10× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,956.1 | 929.8 | 2.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 669.1 | 318.0 | 2.10× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,440.8 | 1,159.8 | 2.10× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 88,481.7 | 42,040.3 | 2.10× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 87,448.3 | 41,540.3 | 2.11× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 702.7 | 333.7 | 2.11× faster |
| Output reuse: right shift | 512 × 3, int64 | 700.0 | 332.3 | 2.11× faster |
| Contour: readonly view | 36 × 2, float64 | 197.0 | 93.5 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,800.0 | 1,328.1 | 2.11× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 354.2 | 168.0 | 2.11× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 6,317.3 | 2,995.7 | 2.11× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 784,348.6 | 371,729.4 | 2.11× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 154,610.6 | 73,255.3 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 673.1 | 318.7 | 2.11× faster |
| positive | 3 elements | 216.8 | 102.7 | 2.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,057.7 | 1,447.9 | 2.11× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 472.6 | 223.6 | 2.11× faster |
| Output reuse: fmin: paired column views, independent, separate | 512 rows, parent width 9, float64 | 509.6 | 241.1 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 633.6 | 299.2 | 2.12× faster |
| Output reuse: sign | 8 × 3, float64 | 232.0 | 109.5 | 2.12× faster |
| Output reuse: left shift | 512 × 3, int64 | 705.7 | 333.0 | 2.12× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 6,381.2 | 3,010.6 | 2.12× faster |
| Output reuse: fmax: paired column views, independent, separate | 512 rows, parent width 9, float64 | 514.1 | 242.6 | 2.12× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,070.9 | 976.7 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 612.9 | 289.1 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,845.7 | 870.3 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 573.4 | 270.3 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,514.9 | 1,184.4 | 2.12× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,436.9 | 1,618.5 | 2.12× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,176.8 | 1,495.5 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 578.5 | 272.3 | 2.12× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,396.3 | 1,127.7 | 2.12× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 400.0 | 2.12× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 4,800.0 | 2.12× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 4,800.0 | 2.12× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,969.9 | 926.7 | 2.13× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 8,573.0 | 4,032.2 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,453.9 | 1,153.9 | 2.13× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 542.6 | 255.1 | 2.13× faster |
| floor divide | 3 elements | 249.6 | 117.3 | 2.13× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 734.8 | 345.3 | 2.13× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,858.8 | 50,690.1 | 2.13× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,830.0 | 860.0 | 2.13× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,757.5 | 3,175.3 | 2.13× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,781.5 | 3,186.4 | 2.13× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,905.4 | 895.0 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 379.3 | 178.1 | 2.13× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 545.7 | 256.3 | 2.13× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 732.0 | 343.8 | 2.13× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 512.6 | 240.6 | 2.13× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 541.4 | 253.9 | 2.13× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,983.7 | 930.2 | 2.13× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 288,153.0 | 134,992.3 | 2.13× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 709.2 | 332.2 | 2.13× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 729.7 | 341.8 | 2.13× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,813.0 | 3,191.0 | 2.14× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,305.3 | 1,547.9 | 2.14× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 18,848.7 | 8,823.8 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 551.6 | 257.8 | 2.14× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,101.9 | 982.5 | 2.14× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 512.6 | 239.6 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 546.9 | 255.5 | 2.14× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 191,796.4 | 89,589.5 | 2.14× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 8, float64 | 493.6 | 230.6 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 610.5 | 285.2 | 2.14× faster |
| Output reuse: round | 512 × 3, float64 | 868.7 | 405.7 | 2.14× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 6,438.0 | 3,006.0 | 2.14× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,658.2 | 1,240.6 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 549.2 | 256.3 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,377.8 | 2,042.2 | 2.14× faster |
| Output reuse: positive | 512 × 3, float64 | 745.5 | 347.7 | 2.14× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 395.0 | 184.3 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 548.1 | 255.5 | 2.15× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 36,739.7 | 17,103.0 | 2.15× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 553.9 | 257.8 | 2.15× faster |
| remainder | 3 elements | 250.4 | 116.5 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,396.1 | 1,114.8 | 2.15× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 690.2 | 321.1 | 2.15× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,018.3 | 4,195.1 | 2.15× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 530,622.7 | 246,741.7 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,393.4 | 1,112.9 | 2.15× faster |
| mod | 3 elements | 262.4 | 122.0 | 2.15× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,985.2 | 50,639.1 | 2.15× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,148.1 | 1,462.1 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 238.7 | 110.8 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,403.1 | 1,116.0 | 2.15× faster |
| Arguments: full array fill | 8 × 3, float64 | 447.0 | 207.5 | 2.15× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,427.9 | 1,591.2 | 2.15× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 8,797.7 | 4,082.6 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,403.6 | 2,043.4 | 2.16× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 6,575.0 | 3,049.2 | 2.16× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 723.4 | 335.2 | 2.16× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,217.9 | 1,026.5 | 2.16× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,366.4 | 50,146.7 | 2.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 687.5 | 318.0 | 2.16× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,811.3 | 4,074.2 | 2.16× faster |
| Output reuse: maximum | 512 × 3, float64 | 754.5 | 348.5 | 2.16× faster |
| size | 1,024 elements | 196.0 | 90.5 | 2.17× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 158,339.9 | 73,071.4 | 2.17× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 506.1 | 233.6 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 643.4 | 296.9 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,055.5 | 1,409.4 | 2.17× faster |
| Output reuse: minimum | 512 × 3, float64 | 750.7 | 346.2 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,406.2 | 1,109.8 | 2.17× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,759.9 | 4,039.7 | 2.17× faster |
| ndim | 1,024 elements | 160.5 | 74.0 | 2.17× faster |
| array | 3 elements | 217.2 | 100.1 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 622.3 | 286.7 | 2.17× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 697.7 | 321.1 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 643.4 | 296.1 | 2.17× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 516,353.7 | 237,640.0 | 2.17× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,184.8 | 10,206.9 | 2.17× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,944.1 | 2,273.4 | 2.17× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 105,922.9 | 48,702.1 | 2.17× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 521.1 | 239.6 | 2.18× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,436.2 | 3,875.3 | 2.18× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 556.3 | 255.5 | 2.18× faster |
| integer mod | 3 elements, int64 | 239.3 | 109.9 | 2.18× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 408.5 | 187.5 | 2.18× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 27,638.9 | 12,681.6 | 2.18× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,908.9 | 875.6 | 2.18× faster |
| vecdot | 1,024 elements | 870.5 | 399.3 | 2.18× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,413.3 | 1,106.2 | 2.18× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,314.9 | 1,519.3 | 2.18× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,962.2 | 899.2 | 2.18× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,319.2 | 5,187.2 | 2.18× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 6,140.0 | 2,812.0 | 2.18× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 775.9 | 355.3 | 2.18× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 863.0 | 395.0 | 2.18× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 410.8 | 188.0 | 2.18× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,200.6 | 1,462.2 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 697.3 | 318.4 | 2.19× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,675.1 | 48,246.2 | 2.19× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 653.1 | 298.0 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 687.5 | 313.7 | 2.19× faster |
| positive | 1,024 elements | 605.2 | 276.1 | 2.19× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 566,928.7 | 258,643.7 | 2.19× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,505.7 | 1,142.3 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,641.4 | 1,203.9 | 2.19× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,251.4 | 49,337.1 | 2.19× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 531,022.7 | 241,940.7 | 2.19× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 637.1 | 290.2 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 652.0 | 296.9 | 2.20× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,572.2 | 2,081.0 | 2.20× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,550.0 | 4,800.0 | 2.20× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,747.6 | 3,066.4 | 2.20× faster |
| Arguments: transpose axes | 8 × 3, float64 | 385.3 | 175.0 | 2.20× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,128.9 | 966.8 | 2.20× faster |
| Column-major output: add | 99 × 331, int64, transposed | 8,483.2 | 3,852.5 | 2.20× faster |
| ndim | 3 elements | 160.8 | 73.0 | 2.20× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,615.4 | 3,912.2 | 2.20× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 6,690.0 | 3,036.0 | 2.20× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 106,578.1 | 48,355.3 | 2.20× faster |
| Column-major output: add | 99 × 331, float64, transposed | 8,773.8 | 3,980.4 | 2.20× faster |
| size | 3 elements | 196.8 | 89.3 | 2.20× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 308,777.4 | 140,059.7 | 2.20× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,287.9 | 1,037.6 | 2.20× faster |
| isscalar | 1,024 elements | 543.0 | 246.3 | 2.21× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,939.7 | 879.5 | 2.21× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,015.0 | 460.0 | 2.21× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,800.0 | 2.21× faster |
| isscalar | 3 elements | 547.5 | 247.8 | 2.21× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 298,485.4 | 134,945.7 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 727.7 | 328.9 | 2.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,491.8 | 1,126.2 | 2.21× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 526.1 | 237.6 | 2.21× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,923.7 | 868.5 | 2.22× faster |
| Output reuse: less | 512 × 3, float64 | 532.2 | 240.2 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 919.9 | 415.2 | 2.22× faster |
| nonzero | 3 elements | 413.8 | 186.8 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 778.9 | 351.6 | 2.22× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,365.9 | 6,028.4 | 2.22× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 6,373.1 | 2,874.3 | 2.22× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 8,764.3 | 3,949.8 | 2.22× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,356.8 | 6,019.3 | 2.22× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,347.7 | 6,010.1 | 2.22× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 5,316.4 | 2,393.6 | 2.22× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,008.5 | 904.2 | 2.22× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,356.8 | 6,010.1 | 2.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,634.0 | 1,185.2 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 725.0 | 326.2 | 2.22× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 637.9 | 286.7 | 2.22× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 2,482.9 | 1,116.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 2,925.8 | 1,314.9 | 2.23× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 6,555.4 | 2,944.7 | 2.23× faster |
| negative | 3 elements | 219.1 | 98.4 | 2.23× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 149,969.7 | 67,331.8 | 2.23× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 105,623.9 | 47,409.4 | 2.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,619.5 | 1,175.7 | 2.23× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 109,011.8 | 48,901.6 | 2.23× faster |
| 3D vector absolute value | pre-existing rows | 217.4 | 97.5 | 2.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 683.2 | 306.3 | 2.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 531.0 | 238.0 | 2.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 676.6 | 303.1 | 2.23× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 960.0 | 430.0 | 2.23× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 2,484.6 | 1,112.5 | 2.23× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 635.1 | 284.4 | 2.23× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,567.2 | 2,043.5 | 2.23× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,728.5 | 48,638.7 | 2.24× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 305,593.3 | 136,676.4 | 2.24× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,562.7 | 2,040.0 | 2.24× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 109,544.7 | 48,952.5 | 2.24× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 643.0 | 287.1 | 2.24× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,898.6 | 847.5 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 732.4 | 327.0 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 363.3 | 162.1 | 2.24× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 646.5 | 288.3 | 2.24× faster |
| Output reuse: less equal | 512 × 3, float64 | 535.7 | 238.5 | 2.25× faster |
| Output reuse: equal | 512 × 3, float64 | 535.8 | 238.5 | 2.25× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,629.9 | 2,505.6 | 2.25× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 6,426.1 | 2,858.8 | 2.25× faster |
| count nonzero | 1,024 elements | 504.6 | 224.3 | 2.25× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 389.3 | 173.0 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 673.4 | 299.2 | 2.25× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,596,100.6 | 708,509.0 | 2.25× faster |
| logical or | 3 elements | 245.1 | 108.8 | 2.25× faster |
| ceil | 3 elements | 216.6 | 96.1 | 2.25× faster |
| atleast 2d | 1,024 elements | 381.6 | 169.3 | 2.25× faster |
| sqrt | 3 elements | 211.6 | 93.8 | 2.26× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,701.2 | 2,084.5 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 668.8 | 296.5 | 2.26× faster |
| Column-major output: less | 99 × 331, float64, transposed | 6,418.4 | 2,844.8 | 2.26× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 109,317.7 | 48,411.0 | 2.26× faster |
| result type | 1,024 elements | 166.6 | 73.8 | 2.26× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 8,533.8 | 3,776.9 | 2.26× faster |
| atleast 1d | 1,024 elements | 204.0 | 90.3 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 741.8 | 328.1 | 2.26× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 460.0 | 2.26× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,440.2 | 637.0 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,462.1 | 1,087.5 | 2.26× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 796.0 | 351.5 | 2.26× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 306,437.3 | 135,302.3 | 2.26× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.1 | 271.1 | 2.27× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,364.1 | 1,043.0 | 2.27× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,212.5 | 534.8 | 2.27× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,282,728.4 | 565,355.8 | 2.27× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,352.4 | 1,036.7 | 2.27× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,413.7 | 1,063.3 | 2.27× faster |
| Contour: flatnonzero sparse | 16,384 elements | 2,933.3 | 1,291.7 | 2.27× faster |
| Output reuse: greater | 512 × 3, float64 | 541.8 | 238.5 | 2.27× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,902.1 | 3,917.6 | 2.27× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,935.7 | 47,940.3 | 2.27× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,447.9 | 637.0 | 2.27× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 607.8 | 267.2 | 2.27× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,801.7 | 3,869.0 | 2.27× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,830.3 | 1,244.1 | 2.28× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 510,619.3 | 224,271.3 | 2.28× faster |
| fmin.different | 3 elements | 248.8 | 109.3 | 2.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,210.2 | 1,408.6 | 2.28× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,362.9 | 1,036.7 | 2.28× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 18,734.6 | 8,218.4 | 2.28× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 794.5 | 348.5 | 2.28× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 557.6 | 244.6 | 2.28× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 379.8 | 166.5 | 2.28× faster |
| Arguments: fromiter count | 8 Python integers | 524.3 | 229.7 | 2.28× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 644.1 | 282.0 | 2.28× faster |
| logical or | 1,024 elements | 743.7 | 325.6 | 2.28× faster |
| integer maximum | 3 elements, int64 | 242.2 | 106.0 | 2.28× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,566.8 | 3,311.6 | 2.28× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,130.2 | 932.2 | 2.29× faster |
| Contour: multiply row | 31 × 3, float64 | 593.5 | 259.5 | 2.29× faster |
| atleast 1d | 3 elements | 207.0 | 90.5 | 2.29× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,642.5 | 2,029.5 | 2.29× faster |
| atleast 2d | 3 elements | 383.8 | 167.8 | 2.29× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,442,949.8 | 630,753.0 | 2.29× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,842.3 | 1,679.4 | 2.29× faster |
| Arguments: sort axis | 8 × 3, float64 | 782.7 | 342.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 662.1 | 289.1 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 847.7 | 369.5 | 2.29× faster |
| subtract | 3 elements | 246.1 | 107.2 | 2.30× faster |
| interp.periodic | 1,024 elements | 24,874.1 | 10,827.1 | 2.30× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 617.6 | 268.8 | 2.30× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,850.9 | 2,108.1 | 2.30× faster |
| Arguments: ones dtype | 512 × 3, int64 | 990.0 | 430.0 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 692.6 | 300.8 | 2.30× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 700.4 | 303.9 | 2.30× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 99,989.4 | 43,352.0 | 2.31× faster |
| Contour: multiply row | 32 × 3, float64 | 596.5 | 258.5 | 2.31× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 820.5 | 355.5 | 2.31× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 283,810.0 | 122,930.4 | 2.31× faster |
| logical and | 1,024 elements | 747.4 | 323.7 | 2.31× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 622.7 | 269.5 | 2.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,043.4 | 1,317.2 | 2.31× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 734.8 | 318.0 | 2.31× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 617.6 | 267.2 | 2.31× faster |
| diag | 32 elements | 960.7 | 415.6 | 2.31× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 819.5 | 354.0 | 2.32× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,130.0 | 920.0 | 2.32× faster |
| integer minimum | 3 elements, int64 | 240.9 | 104.0 | 2.32× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,416.7 | 1,906.6 | 2.32× faster |
| invert | 3 elements | 225.5 | 97.3 | 2.32× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 25,754.5 | 11,114.4 | 2.32× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 25,791.9 | 11,126.9 | 2.32× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 652.4 | 281.3 | 2.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,070.3 | 1,323.5 | 2.32× faster |
| bitwise not | 3 elements | 214.7 | 92.5 | 2.32× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,543.4 | 1,095.7 | 2.32× faster |
| floor | 3 elements | 216.9 | 93.4 | 2.32× faster |
| copysign | 1,024 elements | 734.3 | 316.3 | 2.32× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,875.2 | 42,141.2 | 2.32× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 36,939.7 | 15,902.7 | 2.32× faster |
| 2D vector absolute value | pre-existing rows | 228.4 | 98.3 | 2.32× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,051.2 | 3,033.8 | 2.32× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 73,479.0 | 31,605.3 | 2.32× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 355.7 | 153.0 | 2.33× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 99,377.1 | 42,734.0 | 2.33× faster |
| true divide | 3 elements | 237.0 | 101.9 | 2.33× faster |
| integer negative | 3 elements, int64 | 217.1 | 93.3 | 2.33× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 258,677.8 | 111,183.3 | 2.33× faster |
| integer abs | 3 elements, int64 | 217.1 | 93.3 | 2.33× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,821.5 | 1,641.9 | 2.33× faster |
| minimum | 3 elements | 244.2 | 104.9 | 2.33× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 6,455.6 | 2,773.2 | 2.33× faster |
| reshape | 1,024 elements | 511.1 | 219.5 | 2.33× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,520.1 | 1,941.2 | 2.33× faster |
| divide | 3 elements | 236.7 | 101.6 | 2.33× faster |
| arange | 3 elements | 268.9 | 115.5 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,418.4 | 1,037.5 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 420.7 | 180.5 | 2.33× faster |
| abs | 3 elements | 218.4 | 93.7 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,423.1 | 1,039.1 | 2.33× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 259,465.2 | 111,259.1 | 2.33× faster |
| where(condition): 2d | 512 × 2 | 4,175.0 | 1,790.0 | 2.33× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,901.2 | 814.7 | 2.33× faster |
| bitwise invert | 3 elements | 215.9 | 92.5 | 2.33× faster |
| absolute | 3 elements | 218.8 | 93.7 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,542.2 | 1,089.1 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,417.6 | 1,035.6 | 2.33× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 6,996.9 | 2,997.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 923.1 | 395.3 | 2.33× faster |
| maximum | 3 elements | 257.7 | 110.4 | 2.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,421.9 | 1,036.7 | 2.34× faster |
| Arguments: eye dtype | 8 × 3, int64 | 785.7 | 336.3 | 2.34× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 73,245.7 | 31,338.7 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 679.3 | 290.6 | 2.34× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,553.9 | 1,091.8 | 2.34× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 259,709.8 | 111,016.2 | 2.34× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,515.6 | 647.8 | 2.34× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 6,519.3 | 2,782.3 | 2.34× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,983.7 | 846.0 | 2.34× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 101,951.1 | 43,469.2 | 2.35× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 6,482.9 | 2,764.1 | 2.35× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,815.0 | 3,329.9 | 2.35× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 685.9 | 292.2 | 2.35× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 11,668.5 | 4,967.5 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 446.1 | 189.8 | 2.35× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,570.7 | 1,093.8 | 2.35× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 677.7 | 288.3 | 2.35× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 11,685.3 | 4,967.5 | 2.35× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,207.1 | 937.7 | 2.35× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 26,779.5 | 11,377.0 | 2.35× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 6,528.4 | 2,773.2 | 2.35× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,622.2 | 1,962.0 | 2.36× faster |
| bitwise and | 3 elements | 242.0 | 102.7 | 2.36× faster |
| Arguments: index tuple | 8 × 3, float64 | 968.5 | 411.0 | 2.36× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 26,792.0 | 11,364.4 | 2.36× faster |
| sign | 3 elements | 220.2 | 93.4 | 2.36× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,300.4 | 975.3 | 2.36× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 684.8 | 290.2 | 2.36× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 11,685.3 | 4,950.8 | 2.36× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,670.7 | 1,977.5 | 2.36× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 11,735.3 | 4,967.5 | 2.36× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 604.7 | 255.9 | 2.36× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 11,701.8 | 4,950.8 | 2.36× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 11,701.8 | 4,950.8 | 2.36× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 2,200.0 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 6,555.7 | 2,773.3 | 2.36× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 6,555.6 | 2,773.2 | 2.36× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 79,847.0 | 33,772.3 | 2.36× faster |
| Output reuse: clip | 512 × 3, float64 | 1,722.0 | 728.0 | 2.37× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,000.3 | 845.6 | 2.37× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 799.7 | 338.0 | 2.37× faster |
| bitwise or | 3 elements | 240.5 | 101.6 | 2.37× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,523.3 | 643.2 | 2.37× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,824.5 | 1,614.6 | 2.37× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 688.7 | 290.6 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 745.3 | 314.5 | 2.37× faster |
| bitwise xor | 3 elements | 240.6 | 101.5 | 2.37× faster |
| copy | 1,024 elements | 478.3 | 201.8 | 2.37× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,539.4 | 1,914.9 | 2.37× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,544.4 | 1,916.4 | 2.37× faster |
| random.uniform | 1,024 elements | 5,012.4 | 2,113.7 | 2.37× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,853.0 | 1,624.1 | 2.37× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,853.0 | 1,624.1 | 2.37× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,369.7 | 577.2 | 2.37× faster |
| Contour: multiply row | 36 × 2, float64 | 597.0 | 251.5 | 2.37× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 6,564.7 | 2,764.1 | 2.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 682.8 | 287.5 | 2.38× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,854.9 | 1,202.0 | 2.38× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,704.5 | 717.2 | 2.38× faster |
| Array method: prod | 3 elements | 460.5 | 193.8 | 2.38× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,295.6 | 1,807.2 | 2.38× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 91,279.8 | 38,396.8 | 2.38× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 263,213.7 | 110,692.4 | 2.38× faster |
| logical not | 3 elements | 232.6 | 97.8 | 2.38× faster |
| multiply | 3 elements | 244.9 | 102.9 | 2.38× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 613.3 | 257.4 | 2.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,198.5 | 502.8 | 2.38× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,840.0 | 1,610.0 | 2.39× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,862.6 | 1,619.3 | 2.39× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 553,460.0 | 231,939.3 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 699.2 | 293.0 | 2.39× faster |
| add | 3 elements | 243.2 | 101.9 | 2.39× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,170.0 | 490.0 | 2.39× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 800.0 | 335.0 | 2.39× faster |
| logical and | 3 elements | 259.8 | 108.8 | 2.39× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,023.2 | 2,102.8 | 2.39× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 6,583.0 | 2,755.0 | 2.39× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 825.4 | 344.9 | 2.39× faster |
| logical xor | 3 elements | 243.6 | 101.8 | 2.39× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 11,852.0 | 4,950.8 | 2.39× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,624.9 | 678.6 | 2.39× faster |
| Contour: multiply row | 40 × 2, float64 | 608.5 | 254.0 | 2.40× faster |
| Array protocol: unpickle | 3 int64 elements | 2,478.8 | 1,033.9 | 2.40× faster |
| left shift | 3 elements | 241.6 | 100.7 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 827.0 | 344.5 | 2.40× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 11,885.3 | 4,950.8 | 2.40× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,640.3 | 683.2 | 2.40× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,876.9 | 1,614.6 | 2.40× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 617.6 | 257.0 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,495.0 | 1,038.3 | 2.40× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,872.1 | 1,609.8 | 2.41× faster |
| mean: empty rows | 10,000 elements | 7,774.7 | 3,232.0 | 2.41× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,090.6 | 2.41× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,304.8 | 1,373.1 | 2.41× faster |
| integer absolute | 3 elements, int64 | 224.9 | 93.4 | 2.41× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 285.5 | 2.41× faster |
| integer less | 3 elements, int64 | 240.4 | 99.8 | 2.41× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,867.3 | 1,605.0 | 2.41× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,867.3 | 1,605.0 | 2.41× faster |
| frombuffer | 1,024 elements | 224.8 | 93.3 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,493.8 | 1,034.0 | 2.41× faster |
| operator.divmod | 3 elements | 564.2 | 233.9 | 2.41× faster |
| right shift | 3 elements | 243.0 | 100.7 | 2.41× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 102,085.0 | 42,318.6 | 2.41× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 817.3 | 338.8 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,090.3 | 1,280.9 | 2.41× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 801.0 | 332.0 | 2.41× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 98,865.9 | 40,977.6 | 2.41× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 36,973.0 | 15,302.3 | 2.42× faster |
| Contour: multiply row | 47 × 2, float64 | 627.5 | 259.5 | 2.42× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 652.7 | 269.9 | 2.42× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,207.4 | 912.4 | 2.42× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 5,000.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,900.0 | 2.42× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,962.3 | 810.1 | 2.42× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 655.5 | 270.3 | 2.42× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 20,136.7 | 8,301.3 | 2.43× faster |
| Contour: multiply row | 48 × 2, float64 | 631.0 | 260.0 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 650.4 | 268.0 | 2.43× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,564.9 | 644.7 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 621.1 | 255.9 | 2.43× faster |
| greater equal | 3 elements | 248.0 | 102.0 | 2.43× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,568.0 | 644.7 | 2.43× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,854.3 | 762.1 | 2.43× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 373.7 | 153.6 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 683.6 | 280.9 | 2.43× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,519.7 | 1,035.3 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 739.9 | 303.9 | 2.43× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 1,295.8 | 532.1 | 2.44× faster |
| integer less equal | 3 elements, int64 | 239.3 | 98.2 | 2.44× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 692,529.2 | 284,169.6 | 2.44× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 20,236.7 | 8,301.3 | 2.44× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 625.8 | 256.6 | 2.44× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,949.5 | 4,900.0 | 2.44× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 728.9 | 298.8 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 576.6 | 236.3 | 2.44× faster |
| diag | 3 elements | 751.4 | 307.8 | 2.44× faster |
| integer not equal | 3 elements, int64 | 240.8 | 98.6 | 2.44× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,667.6 | 1,910.9 | 2.44× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,432.2 | 995.7 | 2.44× faster |
| full | 1,024 elements | 735.1 | 300.8 | 2.44× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,352,553.2 | 553,416.4 | 2.44× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 81,647.3 | 33,405.7 | 2.44× faster |
| in-place mod | 1,024 elements | 2,200.0 | 900.0 | 2.44× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,864.3 | 1,989.9 | 2.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 660.9 | 270.3 | 2.45× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 80,814.0 | 33,039.0 | 2.45× faster |
| squared length | 128 values, packed bool | 197.0 | 80.5 | 2.45× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,512.7 | 1,026.5 | 2.45× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,676.6 | 1,093.4 | 2.45× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,633.8 | 1,075.6 | 2.45× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 82,614.0 | 33,739.0 | 2.45× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,075.5 | 2,889.2 | 2.45× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,540.7 | 1,037.1 | 2.45× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 656.6 | 268.0 | 2.45× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 532,122.7 | 217,136.7 | 2.45× faster |
| frombuffer | 3 elements | 226.8 | 92.5 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,462.1 | 1,003.9 | 2.45× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,202.0 | 4,567.3 | 2.45× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 575.0 | 234.4 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: not equal | 512 × 3, float64 | 585.7 | 238.5 | 2.46× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 660.2 | 268.8 | 2.46× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 79,880.3 | 32,505.3 | 2.46× faster |
| result type | 3 elements | 172.7 | 70.2 | 2.46× faster |
| transpose | 16 × 64 | 315.3 | 128.0 | 2.46× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,168.7 | 4,534.0 | 2.46× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 746.1 | 302.7 | 2.46× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,642.6 | 1,072.1 | 2.46× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,674.6 | 1,896.2 | 2.47× faster |
| integer multiply | 3 elements, int64 | 253.3 | 102.7 | 2.47× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,512.2 | 11,554.4 | 2.47× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,923.0 | 3,615.6 | 2.47× faster |
| integer operator.remainder | 3 elements, int64 | 274.2 | 111.1 | 2.47× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,003.6 | 2,025.8 | 2.47× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 744.9 | 301.6 | 2.47× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 662.1 | 268.0 | 2.47× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,905.8 | 1,985.4 | 2.47× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 663.3 | 268.4 | 2.47× faster |
| divmod | 3 elements | 578.9 | 234.1 | 2.47× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,130.2 | 861.5 | 2.47× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 745.7 | 301.6 | 2.47× faster |
| round.decimals | 3 elements | 1,565.1 | 632.8 | 2.47× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 748.8 | 302.7 | 2.47× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 703.5 | 284.4 | 2.47× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,004.0 | 2,022.7 | 2.47× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 82,080.7 | 33,172.0 | 2.47× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 92,628.2 | 37,426.6 | 2.47× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 5,951.0 | 2,400.4 | 2.48× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,110.0 | 850.0 | 2.48× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 11,131.3 | 4,482.9 | 2.48× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 753.5 | 303.1 | 2.49× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,035.0 | 4,034.0 | 2.49× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 91,915.7 | 36,939.3 | 2.49× faster |
| arange: float dtype | 576 elements | 509.1 | 204.5 | 2.49× faster |
| operator.floordiv | 3 elements | 264.4 | 106.2 | 2.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 700.8 | 281.3 | 2.49× faster |
| integer greater | 3 elements, int64 | 245.0 | 98.3 | 2.49× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,001.2 | 401.6 | 2.49× faster |
| integer subtract | 3 elements, int64 | 251.3 | 100.8 | 2.49× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,623.9 | 1,051.5 | 2.50× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 478.5 | 191.5 | 2.50× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,979.5 | 791.8 | 2.50× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,001.0 | 2,400.4 | 2.50× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,000.0 | 2.50× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,854.3 | 741.1 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 732.8 | 292.6 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 414.8 | 165.6 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 580.5 | 231.6 | 2.51× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 970.0 | 387.0 | 2.51× faster |
| integer add | 3 elements, int64 | 252.9 | 100.9 | 2.51× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 82,314.3 | 32,805.7 | 2.51× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 81,647.0 | 32,538.7 | 2.51× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 975.0 | 388.5 | 2.51× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 729.7 | 290.6 | 2.51× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 773.1 | 307.8 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 682.8 | 271.9 | 2.51× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 276,709.2 | 110,127.6 | 2.51× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 677.4 | 269.5 | 2.51× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.4 | 267.6 | 2.52× faster |
| around.decimals | 3 elements | 1,574.8 | 625.5 | 2.52× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 9,992.5 | 3,965.5 | 2.52× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,961.1 | 7,518.0 | 2.52× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 93,182.7 | 36,939.7 | 2.52× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,574.4 | 6,173.1 | 2.52× faster |
| less | 3 elements | 247.1 | 97.8 | 2.53× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 661.3 | 261.7 | 2.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 693.0 | 274.2 | 2.53× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,931.6 | 3,533.2 | 2.53× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,979.3 | 782.6 | 2.53× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 652.4 | 257.8 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,978.1 | 1,175.4 | 2.53× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 594.1 | 234.4 | 2.54× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 19,009.3 | 7,497.3 | 2.54× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 774.6 | 305.5 | 2.54× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 737.1 | 290.6 | 2.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 738.3 | 291.0 | 2.54× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 93,649.0 | 36,906.3 | 2.54× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 969.0 | 381.5 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,833.6 | 1,115.2 | 2.54× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 584.0 | 229.7 | 2.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 738.3 | 290.2 | 2.54× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,995.3 | 784.1 | 2.54× faster |
| equal | 3 elements | 246.8 | 97.0 | 2.54× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,144.5 | 51,123.4 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,470.3 | 970.3 | 2.55× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 981.5 | 385.5 | 2.55× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 13,011.4 | 5,110.0 | 2.55× faster |
| Arguments: tile reps | 512 × 3, float64 | 7,450.0 | 2,925.0 | 2.55× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,773.0 | 14,435.7 | 2.55× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,547.4 | 1,000.0 | 2.55× faster |
| Arguments: take clip | 8 × 3, float64 | 774.5 | 304.0 | 2.55× faster |
| repeat | 3 elements | 670.6 | 262.8 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,828.5 | 1,107.8 | 2.55× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.0 | 1,120.0 | 2.55× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,745.8 | 1,856.9 | 2.56× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 589.5 | 230.5 | 2.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 691.4 | 270.3 | 2.56× faster |
| Arguments: array dtype | 512 × 3, int64 | 82,634.9 | 32,295.0 | 2.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 694.1 | 271.1 | 2.56× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 8,555.4 | 3,341.0 | 2.56× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 279,870.0 | 109,247.4 | 2.56× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,841.4 | 1,109.0 | 2.56× faster |
| count nonzero | 128 values, packed bool | 195.5 | 76.2 | 2.56× faster |
| integer equal | 3 elements, int64 | 253.1 | 98.7 | 2.56× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,832.8 | 1,884.4 | 2.56× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 975.0 | 380.0 | 2.57× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,918.8 | 747.8 | 2.57× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,310.0 | 1,290.0 | 2.57× faster |
| bool | scalar 3 | 182.3 | 71.0 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 427.4 | 166.4 | 2.57× faster |
| greater | 3 elements | 248.0 | 96.4 | 2.57× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,730.4 | 3,394.1 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,838.3 | 1,103.1 | 2.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 596.1 | 231.6 | 2.57× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 13,011.4 | 5,055.4 | 2.57× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 1,918.8 | 744.8 | 2.58× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 675.8 | 262.1 | 2.58× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 968.5 | 375.5 | 2.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,835.2 | 1,098.8 | 2.58× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,480.0 | 573.5 | 2.58× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 3,810.2 | 1,476.4 | 2.58× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 3,517.3 | 1,362.7 | 2.58× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,068.3 | 3,900.7 | 2.58× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 3,508.9 | 1,358.5 | 2.58× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,928.0 | 746.3 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 667.2 | 258.2 | 2.58× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 3,521.4 | 1,362.8 | 2.58× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,924.9 | 744.7 | 2.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 8,730.4 | 3,376.9 | 2.59× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 291,809.8 | 112,865.4 | 2.59× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,105.6 | 814.2 | 2.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,991.1 | 1,156.3 | 2.59× faster |
| where(condition): 1d | 512 elements | 1,190.0 | 460.0 | 2.59× faster |
| full like | 1,024 elements | 870.4 | 336.3 | 2.59× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 3,834.0 | 1,481.2 | 2.59× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 295,372.7 | 114,097.3 | 2.59× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 3,517.2 | 1,358.5 | 2.59× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 270.3 | 2.59× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 594.1 | 229.3 | 2.59× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,106.8 | 813.0 | 2.59× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,934.2 | 746.3 | 2.59× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 3,815.0 | 1,471.7 | 2.59× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,903.3 | 734.1 | 2.59× faster |
| diagonal | 1 × 3 | 500.6 | 193.0 | 2.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,972.3 | 1,146.1 | 2.59× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 3,829.2 | 1,476.5 | 2.59× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 13,184.1 | 5,082.6 | 2.59× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,435.7 | 938.7 | 2.59× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 292,982.1 | 112,894.3 | 2.60× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,928.6 | 1,128.3 | 2.60× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,911.0 | 1,121.2 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,987.9 | 1,150.8 | 2.60× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 598.4 | 230.5 | 2.60× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 3,517.3 | 1,354.4 | 2.60× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 129,802.2 | 49,967.0 | 2.60× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,931.1 | 743.2 | 2.60× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 10,690.0 | 4,113.9 | 2.60× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 587,481.0 | 226,078.8 | 2.60× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 1,943.4 | 747.8 | 2.60× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 3,542.3 | 1,362.7 | 2.60× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 3,521.4 | 1,354.4 | 2.60× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,000.0 | 2.60× faster |
| integer greater equal | 3 elements, int64 | 255.8 | 98.4 | 2.60× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,009.4 | 772.1 | 2.60× faster |
| transpose | 1 × 3 | 317.6 | 122.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 662.9 | 254.7 | 2.60× faster |
| integer divmod | 3 elements, int64 | 540.0 | 207.4 | 2.60× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,700.5 | 1,037.0 | 2.60× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 3,542.3 | 1,358.6 | 2.61× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 429.0 | 164.5 | 2.61× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,063.9 | 791.0 | 2.61× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,625.2 | 1,006.1 | 2.61× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 13,338.7 | 5,109.9 | 2.61× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,941.9 | 743.2 | 2.61× faster |
| diagonal | 32 × 32 | 507.8 | 194.3 | 2.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,484.4 | 949.6 | 2.62× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 27,838.0 | 10,635.3 | 2.62× faster |
| bool | scalar 1,024 | 187.3 | 71.5 | 2.62× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,484.4 | 2,475.4 | 2.62× faster |
| shape | 1,024 elements | 182.8 | 69.8 | 2.62× faster |
| Arguments: diag offset | 512 × 3, float64 | 760.0 | 290.0 | 2.62× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,530.8 | 1,726.4 | 2.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 618.8 | 235.6 | 2.63× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 27,771.7 | 10,568.7 | 2.63× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,657.6 | 3,293.9 | 2.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,587.5 | 984.4 | 2.63× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 13,265.9 | 5,046.4 | 2.63× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 13,338.6 | 5,073.6 | 2.63× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,480.2 | 562.7 | 2.63× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,210.0 | 460.0 | 2.63× faster |
| not equal | 3 elements | 258.5 | 98.2 | 2.63× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 129,694.3 | 49,269.2 | 2.63× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 13,284.1 | 5,046.4 | 2.63× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 604.7 | 229.7 | 2.63× faster |
| Arguments: full array fill | 512 × 3, float64 | 2,030.0 | 770.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| integer operator.absolute | 3 elements, int64 | 232.9 | 88.3 | 2.64× faster |
| where | 3 elements | 485.9 | 184.2 | 2.64× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,474.6 | 937.7 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,376.2 | 900.4 | 2.64× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,651.2 | 625.5 | 2.64× faster |
| shape | 3 elements | 183.5 | 69.5 | 2.64× faster |
| round | 1,024 elements | 825.1 | 312.5 | 2.64× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 301,596.7 | 114,215.6 | 2.64× faster |
| logical xor | 1,024 elements | 851.5 | 322.4 | 2.64× faster |
| ones | 1,024 elements | 784.8 | 296.9 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,020.3 | 1,142.2 | 2.64× faster |
| reshape | 3 elements | 527.8 | 199.5 | 2.65× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 5,959.3 | 2,250.4 | 2.65× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,914.5 | 1,100.2 | 2.65× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 13,529.5 | 5,100.9 | 2.65× faster |
| Output reuse: hypot | 8 × 3, float64 | 406.0 | 153.0 | 2.65× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,716.3 | 1,023.0 | 2.66× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 298,369.9 | 112,359.6 | 2.66× faster |
| Arguments: take wrap | 8 × 3, float64 | 791.3 | 297.8 | 2.66× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,793.5 | 1,051.1 | 2.66× faster |
| 3D vector negation | pre-existing rows | 235.4 | 88.6 | 2.66× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 5,323.9 | 2,002.0 | 2.66× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,369.3 | 1,642.4 | 2.66× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,109.0 | 416.8 | 2.66× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,895.3 | 712.1 | 2.66× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,870.1 | 49,171.2 | 2.66× faster |
| integer operator.equal | 3 elements, int64 | 262.7 | 98.6 | 2.66× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 479.7 | 180.0 | 2.67× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,558.4 | 959.8 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 658.2 | 246.9 | 2.67× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,953,957.6 | 732,179.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 684.4 | 256.3 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 699.2 | 261.7 | 2.67× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 301,253.2 | 112,711.2 | 2.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,190.2 | 3,437.5 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 698.1 | 260.9 | 2.68× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 5,320.9 | 1,988.0 | 2.68× faster |
| integer operator.negative | 3 elements, int64 | 236.1 | 88.2 | 2.68× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 31,372.0 | 11,702.0 | 2.68× faster |
| less equal | 3 elements | 259.6 | 96.8 | 2.68× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,394.4 | 1,638.2 | 2.68× faster |
| 3D vector component-wise division | pre-existing rows | 258.7 | 96.4 | 2.68× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,784.0 | 1,408.6 | 2.69× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,075.7 | 772.2 | 2.69× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,788.1 | 1,408.6 | 2.69× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,114.7 | 785.9 | 2.69× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 291,673.0 | 108,307.2 | 2.69× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,337.5 | 3,467.2 | 2.69× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,176.2 | 1,178.1 | 2.70× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,484.2 | 2,033.7 | 2.70× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,096.8 | 777.3 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,195.0 | 1,184.4 | 2.70× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,335.1 | 1,606.9 | 2.70× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 297,254.4 | 109,987.6 | 2.70× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,364.9 | 1,615.0 | 2.70× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 9,201.9 | 3,403.1 | 2.70× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 31,371.7 | 11,601.7 | 2.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,192.2 | 1,180.5 | 2.70× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,024.3 | 748.1 | 2.71× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 31,305.3 | 11,568.7 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 697.7 | 257.8 | 2.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,358.6 | 3,457.4 | 2.71× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 921,047.0 | 340,143.8 | 2.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,950.4 | 1,089.1 | 2.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,953.2 | 1,089.9 | 2.71× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,957.8 | 1,091.4 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,955.9 | 1,090.6 | 2.71× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 294,531.4 | 108,606.2 | 2.71× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 31,405.3 | 11,568.7 | 2.71× faster |
| 2D vector component-wise division | pre-existing rows | 258.9 | 95.4 | 2.72× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 31,505.3 | 11,602.0 | 2.72× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 31,338.7 | 11,535.3 | 2.72× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 31,338.7 | 11,535.3 | 2.72× faster |
| 2D vector negation | pre-existing rows | 238.4 | 87.6 | 2.72× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,667.9 | 1,716.4 | 2.72× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,170.0 | 430.0 | 2.72× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,063,116.6 | 758,209.8 | 2.72× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 671.1 | 246.5 | 2.72× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,130.0 | 415.0 | 2.72× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 31,438.7 | 11,535.3 | 2.73× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 148,391.7 | 54,442.7 | 2.73× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 3,000.0 | 1,100.0 | 2.73× faster |
| integer operator.multiply | 3 elements, int64 | 263.4 | 96.6 | 2.73× faster |
| Arguments: sort axis | 512 × 3, float64 | 27,010.0 | 9,900.0 | 2.73× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 76,980.0 | 28,204.7 | 2.73× faster |
| arange | 1,024 elements | 625.6 | 229.2 | 2.73× faster |
| eye | 32 × 32 | 1,027.9 | 376.6 | 2.73× faster |
| Array protocol: pickle | 3 int64 elements | 3,891.8 | 1,425.2 | 2.73× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 10,301.9 | 3,772.1 | 2.73× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 289.5 | 106.0 | 2.73× faster |
| Output reuse: take | 8 × 3, float64 | 1,011.2 | 370.3 | 2.73× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,461.9 | 1,267.5 | 2.73× faster |
| eye | 2 × 2 | 747.4 | 273.5 | 2.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,239.5 | 1,185.6 | 2.73× faster |
| arange: integer step | 10,000 elements | 3,401.8 | 1,244.2 | 2.73× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,734.9 | 999.2 | 2.74× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 531.2 | 194.0 | 2.74× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 10,344.6 | 3,772.1 | 2.74× faster |
| operator.right shift | 3 elements | 269.0 | 98.1 | 2.74× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 72,879.0 | 26,571.0 | 2.74× faster |
| 3D vector subtraction | pre-existing rows | 264.1 | 96.3 | 2.74× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,686.4 | 979.1 | 2.74× faster |
| Arguments: interp period | 512 elements | 9,445.0 | 3,440.0 | 2.75× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,005.1 | 730.0 | 2.75× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 10,287.4 | 3,743.6 | 2.75× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 140,437.0 | 51,089.7 | 2.75× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,596.8 | 580.8 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 26,238.0 | 9,535.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 703.1 | 255.5 | 2.75× faster |
| Arguments: diag offset | 8 × 3, float64 | 707.0 | 256.8 | 2.75× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,137,587.6 | 1,502,533.2 | 2.75× faster |
| clip | 1,024 elements | 1,644.1 | 596.9 | 2.75× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,467.7 | 1,983.7 | 2.76× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,947,976.0 | 706,632.6 | 2.76× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 10,359.0 | 3,757.7 | 2.76× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,485.5 | 538.8 | 2.76× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,709.4 | 1,707.6 | 2.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,271.1 | 1,185.9 | 2.76× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,351.1 | 1,577.4 | 2.76× faster |
| around | 1,024 elements | 925.5 | 335.3 | 2.76× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 26,337.7 | 9,535.0 | 2.76× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 26,338.0 | 9,535.0 | 2.76× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,334.9 | 1,931.0 | 2.76× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,731.6 | 1,712.4 | 2.76× faster |
| integer operator.greater equal | 3 elements, int64 | 264.7 | 95.8 | 2.76× faster |
| integer operator.subtract | 3 elements, int64 | 265.7 | 96.2 | 2.76× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,662.6 | 1,686.9 | 2.76× faster |
| integer operator.invert | 3 elements, int64 | 243.8 | 88.2 | 2.77× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 178,055.4 | 64,388.7 | 2.77× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 405.0 | 2.77× faster |
| 3D vector component-wise multiplication | pre-existing rows | 267.2 | 96.6 | 2.77× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,679.1 | 1,691.9 | 2.77× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,644.6 | 1,678.2 | 2.77× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,419.6 | 1,235.5 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,013.3 | 1,088.3 | 2.77× faster |
| trace | 32 × 32 | 749.1 | 270.3 | 2.77× faster |
| integer operator.less | 3 elements, int64 | 263.5 | 95.0 | 2.77× faster |
| integer operator.not equal | 3 elements, int64 | 262.4 | 94.6 | 2.77× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 179,518.5 | 64,689.0 | 2.78× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,347.3 | 8,052.3 | 2.78× faster |
| integer operator.bitwise or | 3 elements, int64 | 266.5 | 96.0 | 2.78× faster |
| 2D vector subtraction | pre-existing rows | 265.2 | 95.5 | 2.78× faster |
| operator.xor | 3 elements | 267.6 | 96.3 | 2.78× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,737.8 | 625.1 | 2.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,275.4 | 1,178.1 | 2.78× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,203.4 | 24,171.2 | 2.78× faster |
| trace | 1 × 3 | 750.1 | 269.8 | 2.78× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 26,338.0 | 9,468.3 | 2.78× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,370.6 | 1,570.9 | 2.78× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,415.5 | 508.5 | 2.78× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,671.6 | 1,677.9 | 2.78× faster |
| 2D vector component-wise multiplication | pre-existing rows | 266.3 | 95.6 | 2.78× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,742.0 | 625.1 | 2.79× faster |
| operator.left shift | 3 elements | 270.3 | 97.0 | 2.79× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,680.0 | 2,035.0 | 2.79× faster |
| floor divide | 1,024 elements | 4,854.7 | 1,737.7 | 2.79× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,175.9 | 778.0 | 2.80× faster |
| integer operator.less equal | 3 elements, int64 | 264.6 | 94.6 | 2.80× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 140,723.1 | 50,282.6 | 2.80× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 28,838.3 | 10,301.7 | 2.80× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 76,913.0 | 27,471.3 | 2.80× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 500.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,523.4 | 1,615.2 | 2.80× faster |
| Arguments: interp boundaries | 8 elements | 953.3 | 340.0 | 2.80× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,646.3 | 8,433.3 | 2.80× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,408.6 | 1,571.2 | 2.81× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 14,338.9 | 5,110.0 | 2.81× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 27,138.0 | 9,668.3 | 2.81× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 27,138.0 | 9,668.3 | 2.81× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 13,900.1 | 4,952.0 | 2.81× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 27,138.0 | 9,668.0 | 2.81× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 27,171.0 | 9,668.3 | 2.81× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 27,171.3 | 9,668.3 | 2.81× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 27,171.3 | 9,668.0 | 2.81× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 30,268.8 | 10,769.8 | 2.81× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.4 | 96.2 | 2.81× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 465.3 | 165.5 | 2.81× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 14,366.1 | 5,109.9 | 2.81× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 77,046.7 | 27,404.7 | 2.81× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 922.9 | 328.1 | 2.81× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 27,204.3 | 9,668.3 | 2.81× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,773.0 | 13,069.0 | 2.81× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 74,112.3 | 26,304.7 | 2.82× faster |
| Arguments: reshape copy | 8 × 3, float64 | 723.5 | 256.3 | 2.82× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 970,959.2 | 343,364.6 | 2.83× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 579.0 | 204.7 | 2.83× faster |
| integer operator.greater | 3 elements, int64 | 267.2 | 94.3 | 2.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,343.3 | 1,179.8 | 2.83× faster |
| mod | 1,024 elements | 4,898.2 | 1,725.8 | 2.84× faster |
| flip | 3 elements | 348.1 | 122.5 | 2.84× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,336.7 | 6,801.0 | 2.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,711.1 | 1,656.4 | 2.84× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,898.1 | 1,721.9 | 2.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,248.6 | 1,141.0 | 2.85× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,683.8 | 1,643.4 | 2.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 3,750.0 | 2.85× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 78,146.3 | 27,338.0 | 2.86× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,201.7 | 3,567.3 | 2.86× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,201.7 | 3,567.3 | 2.86× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,696.7 | 942.5 | 2.86× faster |
| flip | 1,024 elements | 349.3 | 122.0 | 2.86× faster |
| 3D vector addition | pre-existing rows | 277.3 | 96.8 | 2.86× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,333.9 | 1,512.7 | 2.86× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,977.7 | 1,038.8 | 2.87× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,504.7 | 5,054.2 | 2.87× faster |
| fliplr | 1,024 elements | 282.8 | 98.5 | 2.87× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,287.6 | 1,143.0 | 2.88× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,487.6 | 1,211.7 | 2.88× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 11,887.7 | 4,129.3 | 2.88× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,386.9 | 1,871.0 | 2.88× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 20,070.0 | 6,968.0 | 2.88× faster |
| remainder | 1,024 elements | 5,116.0 | 1,774.7 | 2.88× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,080.5 | 721.4 | 2.88× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,688.8 | 1,625.7 | 2.88× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,260.8 | 783.5 | 2.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 8,691.4 | 3,005.8 | 2.89× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 11,887.7 | 4,100.7 | 2.90× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,500.8 | 1,207.4 | 2.90× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,336.7 | 6,667.7 | 2.90× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 735.9 | 253.5 | 2.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 3,650.0 | 2.90× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,490.2 | 12,200.7 | 2.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 5,346.4 | 1,836.6 | 2.91× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 24,903.3 | 8,553.2 | 2.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,357.6 | 1,152.8 | 2.91× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,227.5 | 764.7 | 2.91× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 12,030.7 | 4,129.3 | 2.91× faster |
| amin | 1,024 elements | 1,024.1 | 351.5 | 2.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,750.0 | 2.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,307.1 | 1,134.5 | 2.91× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,682.1 | 1,606.2 | 2.92× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 395.0 | 135.5 | 2.92× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 11,959.3 | 4,100.7 | 2.92× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,210.2 | 757.8 | 2.92× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 395.2 | 135.5 | 2.92× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 20,136.7 | 6,901.3 | 2.92× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,853.1 | 977.4 | 2.92× faster |
| fliplr | 3 elements | 284.0 | 97.3 | 2.92× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,102.1 | 4,143.6 | 2.92× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 323,438.4 | 110,726.8 | 2.92× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,035.0 | 3,434.0 | 2.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,217.0 | 758.5 | 2.92× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,469.0 | 94,546.4 | 2.92× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 5,926.0 | 2,025.4 | 2.93× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,225.4 | 760.5 | 2.93× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,670.0 | 1,595.0 | 2.93× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,135.3 | 3,800.7 | 2.93× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,135.3 | 3,800.7 | 2.93× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 11,973.4 | 4,086.4 | 2.93× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,068.7 | 3,434.0 | 2.93× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 31,664.6 | 10,797.8 | 2.93× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 4,386.5 | 1,495.5 | 2.93× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 750.0 | 2.93× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,231.6 | 760.5 | 2.93× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,227.5 | 758.5 | 2.94× faster |
| integer operator.add | 3 elements, int64 | 282.1 | 96.0 | 2.94× faster |
| Array method: sum | 1,024 elements | 526.5 | 179.2 | 2.94× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,235.8 | 760.5 | 2.94× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,629.9 | 1,574.6 | 2.94× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 12,016.3 | 4,086.3 | 2.94× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 12,144.9 | 4,129.3 | 2.94× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,663.2 | 2,605.2 | 2.94× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,283.6 | 1,115.7 | 2.94× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 5,191.8 | 1,763.9 | 2.94× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,150.0 | 730.0 | 2.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 3,700.0 | 2.95× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,051.5 | 3,072.3 | 2.95× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 14,429.7 | 4,891.8 | 2.95× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,244.1 | 760.5 | 2.95× faster |
| squeeze | 1 × 3 | 240.5 | 81.5 | 2.95× faster |
| random.rand | 3 elements | 472.2 | 160.0 | 2.95× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,710.9 | 2,610.0 | 2.95× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,501.4 | 508.1 | 2.95× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,714.3 | 580.1 | 2.96× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 14,457.1 | 4,891.7 | 2.96× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,356.3 | 1,473.2 | 2.96× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,664.1 | 1,576.7 | 2.96× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,149.5 | 726.4 | 2.96× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,356.6 | 1,134.2 | 2.96× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 7,629.9 | 2,576.6 | 2.96× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 297,625.1 | 100,487.6 | 2.96× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 5,926.0 | 2,000.3 | 2.96× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 260,144.0 | 87,714.7 | 2.97× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,284.4 | 2,117.1 | 2.97× faster |
| array equiv | 1,024 elements | 1,319.2 | 444.3 | 2.97× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 234,900.4 | 79,093.6 | 2.97× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,032.2 | 347.5 | 2.97× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 275,405.3 | 92,683.1 | 2.97× faster |
| unique: return index | 512 elements | 8,680.1 | 2,920.0 | 2.97× faster |
| copy | 3 elements | 306.3 | 103.0 | 2.97× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,763.2 | 2,610.0 | 2.97× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,706.3 | 573.1 | 2.98× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 493.2 | 165.5 | 2.98× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,532.7 | 2,527.0 | 2.98× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,753,999.2 | 588,007.2 | 2.98× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 5,942.7 | 1,992.0 | 2.98× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,133.8 | 1,050.2 | 2.98× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 7,734.7 | 2,590.9 | 2.99× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,450.0 | 820.0 | 2.99× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,104.0 | 704.2 | 2.99× faster |
| int64 | scalar 1,024 | 210.8 | 70.5 | 2.99× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,891.9 | 2,638.6 | 2.99× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 7,882.3 | 2,633.8 | 2.99× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,722.2 | 1,577.4 | 2.99× faster |
| array equal | 1,024 elements | 1,117.7 | 373.3 | 2.99× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,265.0 | 756.4 | 2.99× faster |
| Arguments: argsort axis | 512 × 3, float64 | 28,255.0 | 9,430.0 | 3.00× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,114.3 | 92,094.9 | 3.00× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 7,753.7 | 2,586.1 | 3.00× faster |
| intp | scalar 1,024 | 212.3 | 70.8 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 780.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,718,710.4 | 572,843.6 | 3.00× faster |
| int64 | scalar 3 | 211.0 | 70.3 | 3.00× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,365.4 | 1,120.5 | 3.00× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 281,460.9 | 93,704.6 | 3.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,394.2 | 1,462.3 | 3.00× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,624.6 | 1,538.3 | 3.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 298,686.8 | 99,347.1 | 3.01× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,396.6 | 1,460.0 | 3.01× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 62,377.0 | 20,703.7 | 3.01× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 238,081.0 | 78,993.6 | 3.01× faster |
| intp | scalar 3 | 212.5 | 70.5 | 3.01× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 13,685.9 | 4,540.0 | 3.01× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 294,333.6 | 97,624.3 | 3.01× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 19,040.7 | 6,313.6 | 3.02× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 19,040.7 | 6,313.5 | 3.02× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 14,702.5 | 4,873.5 | 3.02× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,181.1 | 722.9 | 3.02× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,315.2 | 1,429.6 | 3.02× faster |
| Output reuse: copysign | 512 × 3, float64 | 975.0 | 323.0 | 3.02× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,372.2 | 1,447.9 | 3.02× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 62,443.7 | 20,670.3 | 3.02× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 62,443.7 | 20,670.0 | 3.02× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,158.8 | 714.5 | 3.02× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,340.7 | 6,401.1 | 3.02× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,236.6 | 1,071.2 | 3.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,228.9 | 3,053.5 | 3.02× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,080.8 | 688.4 | 3.02× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 295,923.9 | 97,811.3 | 3.03× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,350.7 | 1,437.8 | 3.03× faster |
| squared distance | 1,024 elements | 1,284.8 | 424.5 | 3.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,111.4 | 697.7 | 3.03× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,401.1 | 1,123.7 | 3.03× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,239.5 | 739.9 | 3.03× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 62,377.3 | 20,603.7 | 3.03× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,429.3 | 1,462.2 | 3.03× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 30,305.3 | 10,001.7 | 3.03× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,244.8 | 410.8 | 3.03× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 19,140.8 | 6,313.6 | 3.03× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 2,822,375.3 | 930,623.3 | 3.03× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,330.1 | 1,427.2 | 3.03× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 36,873,935.0 | 12,151,169.5 | 3.03× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 19,128.2 | 6,301.0 | 3.04× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 30,371.7 | 10,002.0 | 3.04× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 30,472.0 | 10,035.0 | 3.04× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 30,271.7 | 9,968.3 | 3.04× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 19,328.4 | 6,363.5 | 3.04× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,559.1 | 1,500.9 | 3.04× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 8,850.7 | 2,913.3 | 3.04× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,515.0 | 1,486.0 | 3.04× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,530.0 | 5,110.0 | 3.04× faster |
| Array method: min | 3 elements | 356.9 | 117.4 | 3.04× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 30,505.3 | 10,035.0 | 3.04× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,203.3 | 6,313.5 | 3.04× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,905.2 | 626.2 | 3.04× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,762.8 | 579.3 | 3.04× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 30,338.7 | 9,968.3 | 3.04× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 30,338.7 | 9,968.3 | 3.04× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 30,572.0 | 10,035.0 | 3.05× faster |
| sort | 3 elements, non-monotonic | 579.8 | 190.3 | 3.05× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,406.6 | 1,117.0 | 3.05× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 234,760.4 | 76,973.4 | 3.05× faster |
| amax | 1,024 elements | 1,026.6 | 336.6 | 3.05× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 296,344.4 | 97,119.7 | 3.05× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,203.3 | 6,288.6 | 3.05× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 274,602.7 | 89,904.4 | 3.05× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 3,600.0 | 3.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 3,600.0 | 3.06× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 8,995.6 | 2,942.4 | 3.06× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,289.6 | 1,076.0 | 3.06× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 2,915.9 | 952.5 | 3.06× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 236,260.8 | 77,173.2 | 3.06× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,333.3 | 435.4 | 3.06× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,348.4 | 1,093.0 | 3.06× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,491.2 | 1,462.1 | 3.07× faster |
| vecdot | 3 elements | 449.3 | 146.3 | 3.07× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 279,194.4 | 90,876.4 | 3.07× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 835,929.4 | 272,048.2 | 3.07× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,282.8 | 1,068.3 | 3.07× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,396.1 | 454.3 | 3.07× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,584.2 | 1,816.8 | 3.07× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,254.5 | 733.5 | 3.07× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,629.4 | 1,505.0 | 3.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 8,850.7 | 2,876.9 | 3.08× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 2,902.0 | 943.2 | 3.08× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 294,347.3 | 95,593.9 | 3.08× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,783.6 | 579.2 | 3.08× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 2,975.9 | 966.3 | 3.08× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 266,811.7 | 86,614.3 | 3.08× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,666.8 | 1,514.2 | 3.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,849.5 | 600.0 | 3.08× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 3,600.0 | 3.08× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,888.3 | 2,880.5 | 3.09× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,742.3 | 564.1 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,295.6 | 1,065.0 | 3.09× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 277,160.9 | 89,549.6 | 3.10× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 89,048.3 | 28,738.3 | 3.10× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,856.3 | 19,961.6 | 3.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,068.7 | 2,926.2 | 3.10× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,588.0 | 512.4 | 3.10× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 292,974.4 | 94,457.8 | 3.10× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 88,981.7 | 28,671.7 | 3.10× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,533.1 | 1,138.0 | 3.10× faster |
| Arguments: full like array fill | 8 × 3, float64 | 559.5 | 180.0 | 3.11× faster |
| frombuffer.offset | 1,024 elements | 423.8 | 136.3 | 3.11× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,120.2 | 681.7 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 2,969.7 | 954.0 | 3.11× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 295,805.7 | 95,010.5 | 3.11× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 89,382.0 | 28,705.0 | 3.11× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,620.3 | 520.1 | 3.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 296,041.0 | 94,999.1 | 3.12× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 89,282.0 | 28,638.0 | 3.12× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 340.0 | 3.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,059.3 | 2,905.1 | 3.12× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,908.2 | 932.5 | 3.12× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 26,204.5 | 8,401.5 | 3.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,137.5 | 685.2 | 3.12× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 25,904.4 | 8,301.4 | 3.12× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,250.4 | 721.0 | 3.12× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,245.7 | 5,202.3 | 3.12× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,467.7 | 1,750.3 | 3.12× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 2,985.1 | 955.6 | 3.12× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,111.3 | 995.6 | 3.13× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,320.9 | 1,382.0 | 3.13× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,117.5 | 997.1 | 3.13× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 89,248.3 | 28,538.3 | 3.13× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,575.8 | 1,462.7 | 3.13× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,746.3 | 558.1 | 3.13× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,484.3 | 1,750.2 | 3.13× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 346.5 | 110.5 | 3.14× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 270,987.4 | 86,401.4 | 3.14× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,999.7 | 6,376.5 | 3.14× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,776.0 | 17,769.7 | 3.14× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,206.3 | 1,021.3 | 3.14× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,097.4 | 986.3 | 3.14× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 1,976.9 | 629.5 | 3.14× faster |
| frombuffer.offset | 3 elements | 424.3 | 135.0 | 3.14× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 55,643.0 | 17,703.0 | 3.14× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,935.0 | 1,570.0 | 3.14× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 919.6 | 292.5 | 3.14× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,468.1 | 1,420.5 | 3.15× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,124.6 | 675.3 | 3.15× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,843.0 | 17,736.3 | 3.15× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 55,843.0 | 17,736.3 | 3.15× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.0 | 2,210.0 | 3.15× faster |
| broadcast arrays | 1,024 elements | 928.9 | 294.8 | 3.15× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,524.6 | 1,435.4 | 3.15× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,196.1 | 696.5 | 3.15× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,011.0 | 2,856.7 | 3.15× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,501.5 | 4,279.6 | 3.15× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,025.0 | 324.8 | 3.16× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,077.5 | 341.3 | 3.16× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 90,415.3 | 28,638.3 | 3.16× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,209.7 | 17,803.0 | 3.16× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,009.7 | 17,736.3 | 3.16× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 65,177.7 | 20,637.0 | 3.16× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 55,809.7 | 17,669.7 | 3.16× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 65,211.0 | 20,636.7 | 3.16× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 65,577.7 | 20,737.0 | 3.16× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 26,054.5 | 8,238.9 | 3.16× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,100.5 | 980.2 | 3.16× faster |
| Output reuse: remainder | 8 × 3, float64 | 439.0 | 138.7 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 26,054.5 | 8,226.4 | 3.17× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 90,415.3 | 28,538.0 | 3.17× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 300,661.0 | 94,850.0 | 3.17× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,043.6 | 960.2 | 3.17× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,674.6 | 528.3 | 3.17× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 55,809.7 | 17,603.0 | 3.17× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,316.9 | 1,046.0 | 3.17× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 296,349.2 | 93,420.3 | 3.17× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,743.3 | 549.5 | 3.17× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,890.2 | 1,541.4 | 3.17× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 430,546.0 | 135,673.4 | 3.17× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,220.4 | 1,014.5 | 3.17× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,020.5 | 950.9 | 3.18× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,080.0 | 340.0 | 3.18× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,008.2 | 946.3 | 3.18× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,121.1 | 981.7 | 3.18× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,905.7 | 1,542.9 | 3.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,242.1 | 2,905.8 | 3.18× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,978.6 | 1,565.3 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,046.7 | 957.1 | 3.18× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 65,277.7 | 20,503.3 | 3.18× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,385.7 | 5,144.3 | 3.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,096.9 | 971.9 | 3.19× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,688.6 | 529.8 | 3.19× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 282,510.7 | 88,552.3 | 3.19× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,957.3 | 612.4 | 3.20× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 596,022.7 | 186,423.9 | 3.20× faster |
| hstack | 1,024 elements | 1,332.8 | 416.7 | 3.20× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,134.0 | 354.5 | 3.20× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,211.6 | 1,003.2 | 3.20× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,225.4 | 1,007.5 | 3.20× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,137.1 | 979.5 | 3.20× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,881.3 | 587.1 | 3.20× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 130,088.7 | 40,573.7 | 3.21× faster |
| repeat | 1,024 elements | 1,885.6 | 587.9 | 3.21× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 9,215.0 | 2,870.0 | 3.21× faster |
| Contour: bound column add | 40 × 2, float64 | 432.0 | 134.5 | 3.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,350.6 | 1,041.8 | 3.22× faster |
| Output reuse: logical not | 512 × 3, float64 | 911.5 | 283.3 | 3.22× faster |
| Array method: all | 1,024 elements | 780.8 | 242.5 | 3.22× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,855.3 | 576.1 | 3.22× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,485.7 | 461.2 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,782.3 | 553.1 | 3.22× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,000.4 | 620.7 | 3.22× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,783.3 | 553.1 | 3.22× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 855,494.2 | 265,026.4 | 3.23× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 3,065.1 | 949.4 | 3.23× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,003.1 | 619.5 | 3.23× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,879.3 | 581.1 | 3.23× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 25,491.7 | 7,876.4 | 3.24× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,286.3 | 1,014.1 | 3.24× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 25,529.4 | 7,876.4 | 3.24× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 1,991.0 | 614.1 | 3.24× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 131,555.3 | 40,540.3 | 3.25× faster |
| fromiter | 1,024 elements | 13,647.8 | 4,201.2 | 3.25× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 400.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 800.0 | 3.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,356.7 | 725.0 | 3.25× faster |
| logical not | 1,024 elements | 672.7 | 206.8 | 3.25× faster |
| Output reuse: floor divide | 8 × 3, float64 | 447.5 | 137.5 | 3.25× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 428,603.2 | 131,691.6 | 3.25× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,856.3 | 569.1 | 3.26× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,601.0 | 1,717.0 | 3.26× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 839.1 | 257.0 | 3.26× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 93,782.7 | 28,704.7 | 3.27× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 15,802.7 | 4,834.2 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 550.0 | 3.27× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 15,769.3 | 4,817.5 | 3.27× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,259.0 | 689.9 | 3.27× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,193.5 | 975.1 | 3.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,393.8 | 730.9 | 3.28× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,272.7 | 693.8 | 3.28× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,457.1 | 749.6 | 3.28× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 2,731.7 | 833.2 | 3.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,261.7 | 689.9 | 3.28× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 308,016.0 | 93,902.0 | 3.28× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,925.0 | 2,110.0 | 3.28× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,226.5 | 60,694.8 | 3.28× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,159.8 | 657.8 | 3.28× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,661.5 | 4,768.7 | 3.28× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 16,510.0 | 5,025.0 | 3.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,400.0 | 3.29× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 50,699.0 | 15,429.9 | 3.29× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,901.7 | 6,056.7 | 3.29× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,193.4 | 971.0 | 3.29× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,121.8 | 341.0 | 3.29× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 15,852.7 | 4,817.5 | 3.29× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,929.6 | 586.2 | 3.29× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,976.8 | 600.5 | 3.29× faster |
| Array protocol: iter | 3 int64 elements | 436.7 | 132.6 | 3.29× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,353.1 | 1,018.2 | 3.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| Arguments: full dtype | 8 × 3, int64 | 649.2 | 197.0 | 3.30× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 392,694.4 | 119,088.6 | 3.30× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 28,111.8 | 8,520.2 | 3.30× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 15,852.7 | 4,800.8 | 3.30× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 28,335.3 | 8,577.7 | 3.30× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,258.7 | 683.5 | 3.30× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,277.6 | 991.2 | 3.31× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,357.3 | 60,866.6 | 3.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,222.9 | 973.8 | 3.31× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 15,836.0 | 4,784.2 | 3.31× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 15,836.0 | 4,784.2 | 3.31× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 274,190.9 | 82,796.7 | 3.31× faster |
| 2D vector addition | indexed row, tuple as right operand | 510.3 | 154.1 | 3.31× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 496.8 | 150.0 | 3.31× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 7,033.3 | 2,123.1 | 3.31× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 381,931.8 | 115,207.6 | 3.32× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,184.5 | 960.6 | 3.32× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 844.9 | 254.7 | 3.32× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,971.3 | 594.1 | 3.32× faster |
| broadcast arrays | 3 elements | 945.4 | 284.8 | 3.32× faster |
| ones like | 1,024 elements | 1,048.4 | 315.8 | 3.32× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,054.3 | 618.7 | 3.32× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,544.1 | 2,271.8 | 3.32× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 284,731.2 | 85,661.4 | 3.32× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,296.7 | 991.7 | 3.32× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 16,019.3 | 4,817.5 | 3.33× faster |
| diff | 1,024 elements | 1,727.3 | 519.1 | 3.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,044.9 | 613.7 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 3,600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,100.1 | 330.0 | 3.33× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,222.3 | 966.6 | 3.33× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,606.0 | 2,281.3 | 3.33× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 275,561.1 | 82,615.7 | 3.34× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,169.9 | 650.0 | 3.34× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 18,990.8 | 5,688.4 | 3.34× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,053.3 | 5,701.0 | 3.34× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 839.1 | 250.8 | 3.35× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,070.3 | 82,510.4 | 3.35× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,110.8 | 929.6 | 3.35× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 257,564.4 | 76,953.2 | 3.35× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 295,372.8 | 88,221.6 | 3.35× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 262,977.7 | 78,480.0 | 3.35× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 510.3 | 152.2 | 3.35× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,253.3 | 5,738.5 | 3.36× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 16,169.3 | 4,817.5 | 3.36× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 258,364.4 | 76,973.4 | 3.36× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,685.3 | 60,384.7 | 3.36× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 852.4 | 253.9 | 3.36× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 844.5 | 251.6 | 3.36× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,278.3 | 82,286.0 | 3.36× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,652.3 | 492.1 | 3.36× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,677.5 | 2,286.1 | 3.36× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,115.7 | 5,688.5 | 3.36× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,109.6 | 627.5 | 3.36× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 801.1 | 238.3 | 3.36× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 275,647.5 | 81,984.1 | 3.36× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 19,003.3 | 5,651.0 | 3.36× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,907.3 | 567.1 | 3.36× faster |
| cumprod | 1,024 elements | 4,414.0 | 1,312.1 | 3.36× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 278,892.6 | 82,881.4 | 3.36× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,585.8 | 471.2 | 3.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,068.4 | 614.5 | 3.37× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,865.2 | 554.0 | 3.37× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,810.9 | 2,319.4 | 3.37× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,896.3 | 563.1 | 3.37× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,240.7 | 5,713.4 | 3.37× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,928.3 | 572.1 | 3.37× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,366.0 | 702.0 | 3.37× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 62,277.0 | 18,470.0 | 3.37× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,140.8 | 5,676.0 | 3.37× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,747.3 | 518.1 | 3.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.37× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,385.1 | 1,298.7 | 3.38× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,100.9 | 918.2 | 3.38× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 516.4 | 152.8 | 3.38× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 62,310.7 | 18,436.3 | 3.38× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,931.3 | 571.1 | 3.38× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,881.3 | 556.1 | 3.38× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,591.8 | 2,243.2 | 3.38× faster |
| Array protocol: repr | 1,024 int64 elements | 18,381.2 | 5,431.2 | 3.38× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,120.1 | 921.5 | 3.39× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,448.8 | 1,018.3 | 3.39× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 527.6 | 155.8 | 3.39× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 62,444.0 | 18,436.7 | 3.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,240.8 | 5,676.0 | 3.39× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,011.1 | 593.0 | 3.39× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 7,672.8 | 2,262.3 | 3.39× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,737.3 | 512.1 | 3.39× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,529.9 | 2,219.4 | 3.39× faster |
| Output reuse: amax | 512 × 3, float64 | 8,484.2 | 2,500.5 | 3.39× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,311.4 | 975.7 | 3.39× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 256,009.7 | 75,379.3 | 3.40× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,176.5 | 5,053.5 | 3.40× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 63,044.0 | 18,536.7 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 900.8 | 264.8 | 3.40× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,183.1 | 1,229.7 | 3.40× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 130,422.0 | 38,339.7 | 3.40× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,137.4 | 922.0 | 3.40× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 528.4 | 155.2 | 3.40× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 7,806.1 | 2,290.9 | 3.41× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 7,361.4 | 2,160.1 | 3.41× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 273,811.4 | 80,315.5 | 3.41× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,226.7 | 944.8 | 3.42× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,964.6 | 575.0 | 3.42× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,836.3 | 537.1 | 3.42× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 63,177.3 | 18,469.7 | 3.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| Array method: sum | 3 elements | 377.1 | 110.2 | 3.42× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,660.3 | 485.1 | 3.42× faster |
| 2D vector addition | indexed row, tuple as left operand | 513.6 | 150.0 | 3.42× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,632.2 | 476.4 | 3.43× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 324,541.2 | 94,663.8 | 3.43× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 63,110.7 | 18,403.0 | 3.43× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,763.3 | 514.1 | 3.43× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,231.9 | 942.2 | 3.43× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 515.6 | 150.3 | 3.43× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,109.9 | 1,198.0 | 3.43× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 324,721.4 | 94,643.6 | 3.43× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,329.7 | 970.0 | 3.43× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,046.4 | 596.0 | 3.43× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,851.3 | 539.1 | 3.43× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 286,751.8 | 83,480.8 | 3.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,180.5 | 634.8 | 3.44× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,301.8 | 1,543.4 | 3.44× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,200.0 | 60,286.5 | 3.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 800.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 800.0 | 3.44× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 816,934.8 | 237,556.8 | 3.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 3,400.0 | 3.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 3,400.0 | 3.44× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 509.5 | 147.9 | 3.45× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,930.3 | 560.1 | 3.45× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 216,312.0 | 62,755.0 | 3.45× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,831.1 | 4,011.3 | 3.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 198,396.8 | 57,525.1 | 3.45× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,215.8 | 80,085.1 | 3.45× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,991.3 | 577.1 | 3.45× faster |
| 3D vector addition | indexed row, tuple as left operand | 528.1 | 153.0 | 3.45× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| Array method: max | 3 elements | 384.7 | 111.3 | 3.46× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 273,563.7 | 79,087.3 | 3.46× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 32,539.0 | 9,401.7 | 3.46× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 13,806.3 | 3,988.6 | 3.46× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 63,477.3 | 18,336.3 | 3.46× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 508.4 | 146.8 | 3.46× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 528.6 | 152.7 | 3.46× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 52,884.4 | 15,271.7 | 3.46× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,201.8 | 924.6 | 3.46× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,420.4 | 58,131.9 | 3.46× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 7,216.9 | 2,082.0 | 3.47× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 32,505.7 | 9,368.3 | 3.47× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,491.5 | 57,443.4 | 3.47× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,510.6 | 721.9 | 3.48× faster |
| array equiv | 3 elements | 1,057.9 | 304.0 | 3.48× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,180.6 | 1,201.2 | 3.48× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,185.4 | 914.0 | 3.48× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 64,311.0 | 18,436.7 | 3.49× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,572.4 | 450.6 | 3.49× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,620.0 | 1,610.0 | 3.49× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 47,695.8 | 13,654.7 | 3.49× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,024.4 | 865.7 | 3.49× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 3,400.0 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,879.3 | 536.9 | 3.50× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 32,905.7 | 9,401.3 | 3.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,226.3 | 78,890.8 | 3.50× faster |
| stack | 1,024 elements | 1,931.1 | 551.0 | 3.50× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,309.2 | 57,684.6 | 3.51× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,430,029.0 | 692,307.6 | 3.51× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,476.0 | 15,802.7 | 3.51× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 554.1 | 157.7 | 3.51× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 7,520.5 | 2,140.6 | 3.51× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,304.7 | 371.1 | 3.52× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,023.4 | 4,272.1 | 3.52× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 322,055.6 | 91,575.8 | 3.52× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,593.1 | 452.6 | 3.52× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 25,904.5 | 7,351.3 | 3.52× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,576.0 | 15,769.3 | 3.52× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 55,476.0 | 15,736.0 | 3.53× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,241.3 | 919.3 | 3.53× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,743.0 | 15,802.7 | 3.53× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,105.3 | 880.1 | 3.53× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,094.9 | 4,278.1 | 3.53× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,543.0 | 15,736.0 | 3.53× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,064.6 | 584.8 | 3.53× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 198,558.0 | 56,233.6 | 3.53× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,077.1 | 871.5 | 3.53× faster |
| 3D vector addition | indexed row, tuple as right operand | 526.4 | 149.1 | 3.53× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 32,972.3 | 9,335.0 | 3.53× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,073.6 | 3,699.1 | 3.53× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 26,117.0 | 7,388.7 | 3.53× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 280.0 | 3.54× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 55,643.0 | 15,736.0 | 3.54× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,167,885.4 | 330,260.6 | 3.54× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 55,776.3 | 15,769.3 | 3.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 55,542.7 | 15,702.7 | 3.54× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,300.0 | 3.54× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 531.9 | 150.2 | 3.54× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,432,649.6 | 686,366.4 | 3.54× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,122.4 | 880.7 | 3.55× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 550.0 | 3.55× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,993.2 | 3,664.3 | 3.55× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,257.0 | 53,895.4 | 3.55× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,634.3 | 742.0 | 3.55× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 83,247.7 | 23,437.3 | 3.55× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,705,403.6 | 480,099.2 | 3.55× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,936.3 | 545.1 | 3.55× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,961.7 | 4,774.2 | 3.55× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,586.9 | 446.5 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,635.4 | 459.7 | 3.56× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,911.1 | 537.0 | 3.56× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,215.0 | 902.6 | 3.56× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 14,735.7 | 4,134.3 | 3.56× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,021.3 | 567.1 | 3.56× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,521.2 | 2,109.8 | 3.56× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 83,114.0 | 23,304.0 | 3.57× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,632.1 | 55,945.7 | 3.57× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 83,080.7 | 23,270.7 | 3.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 700.0 | 3.57× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 205,110.7 | 57,425.5 | 3.57× faster |
| rad2deg | 1,024 elements | 1,179.4 | 330.1 | 3.57× faster |
| Arguments: ones dtype | 8 × 3, int64 | 602.7 | 168.5 | 3.58× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 83,247.7 | 23,270.7 | 3.58× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,337.9 | 55,712.3 | 3.58× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,612.6 | 450.6 | 3.58× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 13,256.8 | 3,700.6 | 3.58× faster |
| rollaxis | 16 × 64 | 504.3 | 140.8 | 3.58× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 13,193.2 | 3,682.5 | 3.58× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,227.3 | 621.1 | 3.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,207.0 | 614.8 | 3.59× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 279,044.3 | 77,734.9 | 3.59× faster |
| ix | 1,024 elements | 1,652.0 | 460.0 | 3.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,969.9 | 548.4 | 3.59× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 2,000.7 | 557.0 | 3.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,073.9 | 577.4 | 3.59× faster |
| identity | 32 × 32 | 1,464.0 | 407.6 | 3.59× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,575.0 | 995.0 | 3.59× faster |
| radians | 1,024 elements | 1,182.4 | 329.0 | 3.59× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,089.1 | 53,988.7 | 3.59× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 26,704.6 | 7,426.2 | 3.60× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,184.8 | 607.4 | 3.60× faster |
| degrees | 1,024 elements | 1,187.5 | 330.1 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| deg2rad | 1,024 elements | 1,244.9 | 345.7 | 3.60× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 1,978.1 | 549.2 | 3.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,285.2 | 634.4 | 3.60× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,940.3 | 538.1 | 3.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,963.7 | 544.5 | 3.61× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 305.0 | 3.61× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,086.4 | 578.1 | 3.61× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,588.9 | 440.3 | 3.61× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,797.2 | 1,883.0 | 3.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,969.6 | 545.3 | 3.61× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,952.4 | 540.2 | 3.61× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 14,702.3 | 4,067.3 | 3.61× faster |
| Arguments: full like dtype | 8 × 3, int64 | 818.8 | 226.5 | 3.61× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,767.1 | 53,041.7 | 3.62× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,941.9 | 537.0 | 3.62× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 21,108.9 | 5,836.5 | 3.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,237.9 | 618.8 | 3.62× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 1,984.4 | 548.4 | 3.62× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 13,138.6 | 3,627.9 | 3.62× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,056.7 | 291.8 | 3.62× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 551.3 | 152.2 | 3.62× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,175.0 | 876.1 | 3.62× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 278,072.5 | 76,722.9 | 3.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 199,853.4 | 55,099.8 | 3.63× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 14,484.4 | 3,991.5 | 3.63× faster |
| Contour: assign row | 40 × 2, float64 | 183.5 | 50.5 | 3.63× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,081.5 | 54,784.3 | 3.63× faster |
| nonzero | 1,024 elements | 2,354.4 | 647.9 | 3.63× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 120,727.2 | 33,217.3 | 3.63× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,363.3 | 1,200.1 | 3.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,500.8 | 687.5 | 3.64× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,920.2 | 527.7 | 3.64× faster |
| rollaxis | 1 × 3 | 512.3 | 140.8 | 3.64× faster |
| dot | 1,024 elements | 800.2 | 219.9 | 3.64× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 323,855.3 | 88,893.9 | 3.64× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,600.7 | 1,262.6 | 3.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 590.0 | 3.64× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 13,220.5 | 3,627.9 | 3.64× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,180.1 | 598.1 | 3.65× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,064.3 | 566.1 | 3.65× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,266.0 | 620.7 | 3.65× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,509.0 | 413.0 | 3.65× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 92,215.7 | 25,237.7 | 3.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,991.4 | 544.9 | 3.65× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 25,792.0 | 7,051.3 | 3.66× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,201.2 | 601.6 | 3.66× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,267.6 | 619.5 | 3.66× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 140,090.3 | 38,273.3 | 3.66× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 122,183.1 | 33,375.5 | 3.66× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 21,504.5 | 5,873.5 | 3.66× faster |
| 2D vector cross product | pre-existing rows | 335.3 | 91.6 | 3.66× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 417.0 | 113.8 | 3.67× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,496.3 | 408.1 | 3.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 13,302.4 | 3,627.9 | 3.67× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 133,822.3 | 36,473.0 | 3.67× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 26,167.0 | 7,126.3 | 3.67× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 122,548.6 | 33,368.0 | 3.67× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,255.5 | 614.1 | 3.67× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 215.0 | 3.67× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 289,190.2 | 78,673.6 | 3.68× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 141,490.3 | 38,473.0 | 3.68× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,176.8 | 863.3 | 3.68× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,962.8 | 533.4 | 3.68× faster |
| dot | 3 elements | 353.2 | 95.9 | 3.68× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,013.3 | 546.9 | 3.68× faster |
| flatnonzero | 3 elements | 749.1 | 202.8 | 3.69× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,035.2 | 550.8 | 3.70× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,129.0 | 846.6 | 3.70× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,327.9 | 900.2 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,589.4 | 52,020.9 | 3.70× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,234,921.8 | 333,261.4 | 3.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 580.0 | 3.71× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,345.3 | 632.4 | 3.71× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,517.3 | 409.1 | 3.71× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,127.0 | 303.7 | 3.71× faster |
| array equal | 3 elements | 860.4 | 231.8 | 3.71× faster |
| Output reuse: subtract | 8 × 3, float64 | 359.5 | 96.8 | 3.72× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,680.0 | 990.0 | 3.72× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,156.3 | 848.6 | 3.72× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 867,128.4 | 233,096.0 | 3.72× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,336.1 | 627.8 | 3.72× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 25,879.5 | 6,951.3 | 3.72× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 26,091.9 | 7,001.2 | 3.73× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,155.5 | 846.6 | 3.73× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,114.6 | 566.8 | 3.73× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| Output reuse: round | 8 × 3, float64 | 653.7 | 175.0 | 3.74× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 448,542.7 | 119,963.5 | 3.74× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 121,435.2 | 32,476.2 | 3.74× faster |
| 2D vector subtraction | existing row, tuple as left operand | 427.1 | 114.2 | 3.74× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,695.3 | 453.1 | 3.74× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,341.0 | 358.4 | 3.74× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,065.8 | 552.0 | 3.74× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,106.1 | 830.0 | 3.74× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 869.3 | 232.2 | 3.74× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 880.5 | 235.0 | 3.75× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 92,949.3 | 24,804.0 | 3.75× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,244.2 | 598.8 | 3.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 3D vector addition | existing row, tuple as right operand | 446.8 | 119.1 | 3.75× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,899.8 | 505.8 | 3.76× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,297.7 | 345.3 | 3.76× faster |
| full | 3 elements | 495.3 | 131.8 | 3.76× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,404.9 | 51,450.0 | 3.76× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 26,204.5 | 6,963.6 | 3.76× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,318.7 | 881.9 | 3.76× faster |
| full like | 3 elements | 611.9 | 162.5 | 3.76× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,199.9 | 51,000.9 | 3.77× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 121,573.8 | 32,232.9 | 3.77× faster |
| Output reuse: fmin | 8 × 3, float64 | 343.2 | 91.0 | 3.77× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,879.9 | 498.0 | 3.77× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 199,775.7 | 52,903.7 | 3.78× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,949.3 | 516.0 | 3.78× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 432.9 | 114.6 | 3.78× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 190,635.7 | 50,454.1 | 3.78× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 595.1 | 3.78× faster |
| Output reuse: divide | 8 × 3, float64 | 355.5 | 94.0 | 3.78× faster |
| ix | 3 elements | 1,668.8 | 441.0 | 3.78× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 2,446.3 | 646.0 | 3.79× faster |
| identity | 2 × 2 | 1,119.4 | 295.6 | 3.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,041.8 | 539.1 | 3.79× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,800.3 | 475.1 | 3.79× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 121,394.6 | 32,025.0 | 3.79× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,422.2 | 50,980.2 | 3.79× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,996.0 | 525.7 | 3.80× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 883,172.4 | 232,476.0 | 3.80× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,282.2 | 337.5 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 120,812.2 | 31,773.6 | 3.80× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 259,529.1 | 68,220.2 | 3.80× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,789.3 | 470.1 | 3.81× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,381.5 | 362.6 | 3.81× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,715.3 | 450.1 | 3.81× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,366.2 | 883.0 | 3.81× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,937.7 | 1,032.5 | 3.81× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,403.5 | 630.1 | 3.81× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,432.4 | 1,948.0 | 3.82× faster |
| Output reuse: fmax | 8 × 3, float64 | 347.2 | 91.0 | 3.82× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 95,049.3 | 24,904.3 | 3.82× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 39,477.0 | 10,341.6 | 3.82× faster |
| Output reuse: maximum | 8 × 3, float64 | 361.0 | 94.5 | 3.82× faster |
| Arguments: full like shape | 8 × 3, float64 | 804.2 | 210.5 | 3.82× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,905.1 | 760.1 | 3.82× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 39,825.1 | 10,419.2 | 3.82× faster |
| Output reuse: copysign | 8 × 3, float64 | 334.7 | 87.5 | 3.83× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,129.6 | 1,601.4 | 3.83× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 202,327.7 | 52,841.7 | 3.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 427.2 | 111.5 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 9,210.0 | 2,400.0 | 3.84× faster |
| 3D vector subtraction | existing row, tuple as left operand | 446.9 | 116.4 | 3.84× faster |
| normalize | 1,024 elements | 1,857.7 | 484.0 | 3.84× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 260,233.7 | 67,775.4 | 3.84× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 36,372.7 | 9,468.3 | 3.84× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 15,320.4 | 3,986.5 | 3.84× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,613.7 | 419.7 | 3.85× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,670.7 | 694.5 | 3.85× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,214.1 | 315.4 | 3.85× faster |
| 3D vector dot product | pre-existing rows | 369.9 | 96.1 | 3.85× faster |
| Output reuse: prod | 512 × 3, float64 | 4,467.2 | 1,160.5 | 3.85× faster |
| Output reuse: minimum | 8 × 3, float64 | 342.7 | 89.0 | 3.85× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,308.9 | 858.4 | 3.85× faster |
| 2D vector subtraction | existing row, tuple as right operand | 429.0 | 111.3 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 121,049.6 | 31,378.0 | 3.86× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 2,062.9 | 534.7 | 3.86× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 447.5 | 115.9 | 3.86× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,401.9 | 1,917.0 | 3.86× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 36,473.0 | 9,435.0 | 3.87× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,627.7 | 679.7 | 3.87× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,814,812.6 | 469,351.8 | 3.87× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 259,219.3 | 67,032.2 | 3.87× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,599.2 | 413.5 | 3.87× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 7,071.8 | 1,827.0 | 3.87× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 794.3 | 205.0 | 3.87× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 371,303.1 | 95,823.1 | 3.87× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 320.0 | 3.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 1,600.0 | 3.88× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,133.8 | 808.5 | 3.88× faster |
| Output reuse: add | 8 × 3, float64 | 360.8 | 93.0 | 3.88× faster |
| Output reuse: any | 512 × 3, float64 | 4,844.2 | 1,248.5 | 3.88× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,380.1 | 613.3 | 3.88× faster |
| 3D vector addition | existing row, tuple as left operand | 449.0 | 115.7 | 3.88× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,077.5 | 277.4 | 3.88× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,014.1 | 518.3 | 3.89× faster |
| unique: return index | 8 elements | 2,800.0 | 720.0 | 3.89× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,932.8 | 754.0 | 3.89× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,068.5 | 788.8 | 3.89× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 848,152.4 | 217,954.6 | 3.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,349.6 | 603.5 | 3.89× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,103.3 | 46,256.0 | 3.89× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,938.6 | 497.5 | 3.90× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,932.8 | 752.4 | 3.90× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 30,001.1 | 7,696.9 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,949.5 | 500.0 | 3.90× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,949.5 | 500.0 | 3.90× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,911.3 | 746.3 | 3.90× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 261,013.5 | 66,898.7 | 3.90× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 297,016.7 | 76,046.3 | 3.91× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,195.0 | 1,330.0 | 3.91× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,250.0 | 320.0 | 3.91× faster |
| interp.unordered | 3 elements | 565.5 | 144.8 | 3.91× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 297,850.0 | 76,212.7 | 3.91× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,921.3 | 46,028.7 | 3.91× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,308.6 | 48,920.9 | 3.91× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 298,383.7 | 76,179.3 | 3.92× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 143,791.0 | 36,706.3 | 3.92× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 36,839.7 | 9,401.7 | 3.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,477.0 | 632.0 | 3.92× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 3,564.2 | 909.2 | 3.92× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,942.8 | 1,769.0 | 3.92× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 445.5 | 113.5 | 3.93× faster |
| inner | 3 elements | 468.3 | 119.3 | 3.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,414.4 | 614.8 | 3.93× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 30,310.2 | 7,716.0 | 3.93× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 36,806.3 | 9,368.0 | 3.93× faster |
| diff | 3 elements | 1,384.2 | 352.3 | 3.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,451.2 | 623.8 | 3.93× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 7,541.4 | 1,917.0 | 3.93× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 143,657.7 | 36,506.3 | 3.94× faster |
| interp | 3 elements | 561.8 | 142.8 | 3.94× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,157.5 | 802.1 | 3.94× faster |
| 2D vector addition | existing row, tuple as right operand | 450.2 | 114.3 | 3.94× faster |
| Arguments: index range | 8 × 3, float64 | 1,365.2 | 346.5 | 3.94× faster |
| Output reuse: multiply | 8 × 3, float64 | 365.5 | 92.8 | 3.94× faster |
| ptp | 3 elements | 1,438.2 | 364.6 | 3.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,365.3 | 599.2 | 3.95× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,844,299.8 | 466,891.4 | 3.95× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 192,696.1 | 48,743.1 | 3.95× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 448.5 | 113.3 | 3.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,370.7 | 598.8 | 3.96× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,629.1 | 411.4 | 3.96× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 190,228.1 | 47,997.9 | 3.96× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 302,717.3 | 76,379.7 | 3.96× faster |
| 2D vector addition | existing row, tuple as left operand | 451.1 | 113.8 | 3.96× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.1 | 565.0 | 3.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 398.7 | 100.5 | 3.97× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,438.7 | 614.4 | 3.97× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,362.9 | 594.1 | 3.98× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 7,788.0 | 1,957.0 | 3.98× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 184,084.0 | 46,185.3 | 3.99× faster |
| distance | 1,024 elements | 1,826.4 | 458.2 | 3.99× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,475.2 | 2,374.7 | 3.99× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,691.3 | 45,269.4 | 3.99× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 192,898.1 | 48,325.8 | 3.99× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,399.5 | 600.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,625.3 | 406.1 | 4.00× faster |
| take | 3 elements | 664.8 | 166.0 | 4.00× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 214,712.8 | 53,613.2 | 4.00× faster |
| Arguments: ones like shape | 8 × 3, float64 | 819.0 | 204.5 | 4.00× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 12,459.9 | 3,110.0 | 4.01× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,619.9 | 404.2 | 4.01× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 402.5 | 100.2 | 4.01× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,794.0 | 3,932.0 | 4.02× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 510.0 | 4.02× faster |
| 3D vector subtraction | existing row, tuple as right operand | 454.8 | 113.1 | 4.02× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,320.9 | 4,307.5 | 4.02× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,782.5 | 443.1 | 4.02× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 4,325.8 | 1,075.1 | 4.02× faster |
| integer divide | 1,024 elements, int64 | 1,206.1 | 299.6 | 4.03× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,628.1 | 404.2 | 4.03× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,507.7 | 47,732.4 | 4.03× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,912.4 | 44,851.3 | 4.03× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 182,659.2 | 45,278.6 | 4.03× faster |
| Output reuse: left shift | 8 × 3, int64 | 402.5 | 99.8 | 4.04× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,465.2 | 44,954.3 | 4.04× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 464.0 | 114.9 | 4.04× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 449.6 | 111.3 | 4.04× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 138,884.0 | 34,385.8 | 4.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,418.0 | 598.4 | 4.04× faster |
| Output reuse: all | 512 × 3, float64 | 5,058.0 | 1,250.5 | 4.04× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 4,463.4 | 1,100.3 | 4.06× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 405.3 | 99.8 | 4.06× faster |
| unique: return counts | 512 elements | 7,700.1 | 1,895.0 | 4.06× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 20,901.9 | 5,143.3 | 4.06× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,090.4 | 1,251.1 | 4.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 192,086.8 | 47,210.1 | 4.07× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 20,988.9 | 5,155.8 | 4.07× faster |
| squared length | 1,024 elements | 816.9 | 200.6 | 4.07× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,442.4 | 3,054.2 | 4.07× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,458.1 | 47,487.1 | 4.07× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 7,142.3 | 1,753.0 | 4.07× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 184,067.2 | 45,121.9 | 4.08× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,111.6 | 3,942.5 | 4.09× faster |
| flatnonzero | 1,024 elements | 2,702.5 | 660.6 | 4.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,619.9 | 639.8 | 4.09× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 500.0 | 4.10× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,129.0 | 519.1 | 4.10× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 407.7 | 99.3 | 4.11× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,155.3 | 1,254.6 | 4.11× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,127.8 | 761.1 | 4.11× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 42,101.4 | 10,243.2 | 4.11× faster |
| inner | 1,024 elements | 941.3 | 229.0 | 4.11× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,928.0 | 1,438.1 | 4.12× faster |
| Arguments: isclose atol | 512 × 3, float64 | 11,010.0 | 2,670.0 | 4.12× faster |
| stack | 3 elements | 1,310.7 | 317.7 | 4.13× faster |
| outer | 1,024 elements | 6,455.1 | 1,564.3 | 4.13× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,962.8 | 475.1 | 4.13× faster |
| Array method: any | 3 elements | 735.5 | 178.0 | 4.13× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,967.0 | 475.5 | 4.14× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 8,596.2 | 2,075.5 | 4.14× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 11,024.9 | 2,660.0 | 4.14× faster |
| matmul | 1,024 elements | 881.4 | 212.4 | 4.15× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,103.6 | 747.8 | 4.15× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 2,475.4 | 595.9 | 4.15× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 2,922.0 | 703.2 | 4.16× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,638,255.2 | 634,577.6 | 4.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,202.8 | 529.7 | 4.16× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 432.5 | 104.0 | 4.16× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 2,922.0 | 701.7 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 483,218.9 | 115,967.3 | 4.17× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,548.3 | 371.1 | 4.17× faster |
| Arguments: index range | 512 × 3, float64 | 17,630.0 | 4,220.0 | 4.18× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 192,064.9 | 45,973.4 | 4.18× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,385.2 | 331.5 | 4.18× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 999.0 | 239.0 | 4.18× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,449.5 | 1,541.0 | 4.19× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 2,982.0 | 712.4 | 4.19× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,500.0 | 1,552.7 | 4.19× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,549.3 | 370.1 | 4.19× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,005.1 | 240.0 | 4.19× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 6,438.7 | 1,537.2 | 4.19× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 194,964.8 | 46,520.2 | 4.19× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,038.3 | 46,533.5 | 4.19× faster |
| integer true divide | 1,024 elements, int64 | 1,263.2 | 301.2 | 4.19× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,650.0 | 870.0 | 4.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.1 | 510.0 | 4.20× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 6,465.2 | 1,539.5 | 4.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| indices | 32 × 32 | 2,498.8 | 594.8 | 4.20× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,517.0 | 1,550.7 | 4.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,020.0 | 480.0 | 4.21× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,632.2 | 387.7 | 4.21× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 2,980.5 | 707.8 | 4.21× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,541.7 | 1,552.5 | 4.21× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,680.0 | 1,110.0 | 4.22× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 224,453.8 | 53,172.8 | 4.22× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,564.2 | 1,555.0 | 4.22× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,504.7 | 1,540.7 | 4.22× faster |
| Output reuse: radians | 512 × 3, float64 | 1,609.0 | 380.2 | 4.23× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,135.9 | 740.1 | 4.24× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 221,554.6 | 52,272.8 | 4.24× faster |
| squared length | 3 elements | 388.8 | 91.6 | 4.24× faster |
| 2D vector squared length | pre-existing rows | 383.6 | 90.3 | 4.25× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,704.8 | 401.0 | 4.25× faster |
| Output reuse: equal | 8 × 3, float64 | 345.0 | 81.0 | 4.26× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,106.4 | 728.8 | 4.26× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,920.0 | 450.0 | 4.27× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,203.2 | 282.0 | 4.27× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,042.1 | 712.4 | 4.27× faster |
| Output reuse: not equal | 8 × 3, float64 | 346.5 | 81.0 | 4.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 900.0 | 4.28× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,902.0 | 444.1 | 4.28× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 490.0 | 4.29× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 191,944.8 | 44,767.7 | 4.29× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,140.3 | 1,660.1 | 4.30× faster |
| Output reuse: less equal | 8 × 3, float64 | 348.5 | 81.0 | 4.30× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 13,860.0 | 3,220.0 | 4.30× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 197,393.5 | 45,850.4 | 4.31× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,788.6 | 414.8 | 4.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 1,600.0 | 4.31× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,673.2 | 1,545.4 | 4.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,100.0 | 2,800.0 | 4.32× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 113,222.0 | 26,200.0 | 4.32× faster |
| array | 1,024 elements | 18,785.8 | 4,346.1 | 4.32× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 185.0 | 4.32× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,995.7 | 43,693.8 | 4.33× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 3,582.5 | 827.5 | 4.33× faster |
| zeros like: dtype=float | 8 elements | 780.0 | 180.0 | 4.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| broadcast shapes | 3 elements | 927.9 | 214.0 | 4.34× faster |
| 3D vector squared length | pre-existing rows | 381.3 | 87.9 | 4.34× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,065.1 | 706.3 | 4.34× faster |
| Output reuse: less | 8 × 3, float64 | 354.0 | 81.5 | 4.34× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 185,839.2 | 42,746.0 | 4.35× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,721.8 | 395.8 | 4.35× faster |
| broadcast shapes | 1,024 elements | 937.9 | 215.5 | 4.35× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,843.9 | 5,706.3 | 4.35× faster |
| Arguments: searchsorted right | 8 elements | 709.8 | 163.0 | 4.35× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,985.9 | 5,048.5 | 4.35× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 44,787.6 | 10,281.8 | 4.36× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,698.3 | 389.8 | 4.36× faster |
| operator.matmul | 1,024 elements | 914.2 | 209.8 | 4.36× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 1,998.0 | 458.5 | 4.36× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,709.9 | 1,310.0 | 4.36× faster |
| meshgrid | two 32-element vectors | 8,303.3 | 1,904.3 | 4.36× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 440.0 | 4.36× faster |
| around | 3 elements | 709.5 | 162.5 | 4.37× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,196.5 | 1,185.2 | 4.38× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,538.1 | 42,766.5 | 4.39× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 180.0 | 4.39× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,660.3 | 378.1 | 4.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,239.1 | 282.1 | 4.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 2,800.0 | 4.39× faster |
| Output reuse: greater | 8 × 3, float64 | 353.7 | 80.5 | 4.39× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,383.6 | 314.6 | 4.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,111.4 | 1,161.6 | 4.40× faster |
| cumsum | 1,024 elements | 4,474.5 | 1,016.4 | 4.40× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 29,811.7 | 6,764.2 | 4.41× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,807.0 | 1,770.9 | 4.41× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 1,914.6 | 434.3 | 4.41× faster |
| Output reuse: greater equal | 8 × 3, float64 | 355.0 | 80.5 | 4.41× faster |
| integer operator.matmul | 3 elements, int64 | 444.9 | 100.9 | 4.41× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,387.7 | 314.6 | 4.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 3,400.0 | 4.41× faster |
| Array protocol: iter | 1,024 int64 elements | 23,159.9 | 5,248.2 | 4.41× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 113,533.1 | 25,720.5 | 4.41× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,229.4 | 278.5 | 4.41× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.1 | 410.0 | 4.41× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,141.2 | 1,163.4 | 4.42× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 190.0 | 4.42× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 113,286.4 | 25,614.6 | 4.42× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 186,197.7 | 42,082.2 | 4.42× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 497.3 | 112.2 | 4.43× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,150.0 | 485.0 | 4.43× faster |
| hstack | 3 elements | 915.9 | 206.6 | 4.43× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,065.1 | 240.0 | 4.44× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,930.4 | 40,744.9 | 4.44× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 12,260.0 | 2,760.0 | 4.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 2,700.0 | 4.44× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 212,291.4 | 47,731.6 | 4.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,582.0 | 804.0 | 4.46× faster |
| Arguments: allclose atol | 512 × 3, float64 | 12,255.0 | 2,750.0 | 4.46× faster |
| Output reuse: stack | 8 × 3, float64 | 1,634.0 | 366.0 | 4.46× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,155.7 | 2,937.2 | 4.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,250.0 | 3,400.0 | 4.49× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 228,917.4 | 50,872.8 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| Output reuse: amin | 512 × 3, float64 | 8,491.2 | 1,883.0 | 4.51× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,217.1 | 269.3 | 4.52× faster |
| linspace: dtype=int64 | 512 samples | 3,980.1 | 880.0 | 4.52× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 768.0 | 169.8 | 4.52× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,433.5 | 5,841.6 | 4.53× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 34,016.7 | 7,515.8 | 4.53× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,427.6 | 40,079.3 | 4.53× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,302.4 | 728.7 | 4.53× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 1,887.4 | 416.2 | 4.53× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 8,311.1 | 1,832.5 | 4.54× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,479.3 | 325.8 | 4.54× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 112,553.4 | 24,777.7 | 4.54× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 228,377.2 | 50,272.6 | 4.54× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 112,108.6 | 24,676.2 | 4.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 3,300.0 | 4.55× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,128.9 | 1,128.3 | 4.55× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 214,573.5 | 47,174.6 | 4.55× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,116.7 | 1,124.8 | 4.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 2,700.0 | 4.56× faster |
| matmul | 3 elements | 445.3 | 97.7 | 4.56× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 207,272.4 | 45,473.9 | 4.56× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,454.5 | 757.7 | 4.56× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,077.5 | 236.1 | 4.56× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 207,870.4 | 45,551.0 | 4.56× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 7,260.8 | 1,589.4 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,080.6 | 236.1 | 4.58× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 114,786.2 | 25,080.6 | 4.58× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,048.5 | 447.5 | 4.58× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,156.3 | 5,706.6 | 4.58× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 105,721.3 | 23,042.3 | 4.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,150.0 | 3,300.0 | 4.59× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 181,666.4 | 39,519.4 | 4.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,299.5 | 500.0 | 4.60× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.1 | 400.1 | 4.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 500.0 | 4.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,488.6 | 39,233.5 | 4.60× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,980.5 | 862.7 | 4.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 2,600.0 | 4.62× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,238.8 | 39,046.8 | 4.62× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,199.5 | 1,992.7 | 4.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,488.2 | 755.2 | 4.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,699.6 | 584.4 | 4.62× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,328,932.6 | 287,352.0 | 4.62× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,709,593.0 | 583,204.8 | 4.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,698.5 | 796.0 | 4.65× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,192.1 | 1,116.0 | 4.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,100.0 | 2,600.0 | 4.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,750.0 | 1,450.0 | 4.66× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 209,271.6 | 44,951.2 | 4.66× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 457,412.8 | 98,064.2 | 4.66× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,562.8 | 3,549.9 | 4.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,204.4 | 1,112.5 | 4.68× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 182,752.6 | 39,025.9 | 4.68× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,285.1 | 4,753.7 | 4.69× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 498,890.4 | 106,321.9 | 4.69× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 1,300.0 | 4.69× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,067.1 | 5,751.0 | 4.71× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,291,150.4 | 274,146.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,464.9 | 310.6 | 4.72× faster |
| broadcast to | 1,024 elements | 1,604.0 | 339.8 | 4.72× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 112,769.7 | 23,883.3 | 4.72× faster |
| Output reuse: argmax | 8 × 3, float64 | 744.2 | 157.5 | 4.73× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,241,958.6 | 262,763.2 | 4.73× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 43,319.9 | 9,164.3 | 4.73× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,635.0 | 980.5 | 4.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,082.8 | 650.4 | 4.74× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 117,063.5 | 24,671.8 | 4.74× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,749.2 | 1,422.4 | 4.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 5,162.3 | 1,084.4 | 4.76× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,986.8 | 1,045.8 | 4.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,643.7 | 763.2 | 4.77× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,229.6 | 5,701.0 | 4.78× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 241,320.4 | 50,452.6 | 4.78× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,558,510.0 | 534,687.4 | 4.79× faster |
| moveaxis | 1 × 3 | 2,028.3 | 423.3 | 4.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 27,017.1 | 5,626.0 | 4.80× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 242,460.6 | 50,472.6 | 4.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 2,600.0 | 4.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 182,331.0 | 37,860.1 | 4.82× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 26,979.6 | 5,600.9 | 4.82× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 113,210.4 | 23,491.9 | 4.82× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,677.6 | 347.3 | 4.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,255.3 | 1,086.1 | 4.84× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,952.9 | 2,056.4 | 4.84× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 180,763.6 | 37,271.6 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 200.0 | 4.85× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 200.0 | 4.85× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,027.2 | 1,035.3 | 4.86× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 5,139.5 | 1,058.1 | 4.86× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 44,242.7 | 9,100.3 | 4.86× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 5,116.7 | 1,051.1 | 4.87× faster |
| 2D vector unary plus | pre-existing rows | 600.0 | 123.2 | 4.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.87× faster |
| argmax | 1,024 elements | 1,064.4 | 217.8 | 4.89× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,478.4 | 3,975.6 | 4.90× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,646.6 | 1,149.3 | 4.91× faster |
| moveaxis | 16 × 64 | 2,039.3 | 414.6 | 4.92× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,586,456.6 | 525,625.4 | 4.92× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 207,971.2 | 42,230.4 | 4.92× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 447,117.0 | 90,735.8 | 4.93× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 112,039.3 | 22,658.4 | 4.94× faster |
| Arguments: unique options | 512 elements | 16,574.9 | 3,350.0 | 4.95× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,458.4 | 1,505.0 | 4.96× faster |
| broadcast to | 3 elements | 1,645.8 | 331.6 | 4.96× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 5,037.7 | 1,014.2 | 4.97× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,140.3 | 430.9 | 4.97× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 111,175.6 | 22,375.4 | 4.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,610.6 | 1,128.1 | 4.97× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 177,062.0 | 35,576.7 | 4.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,701.2 | 743.5 | 4.98× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 5,136.0 | 1,030.0 | 4.99× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,482.2 | 1,500.3 | 4.99× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,815.6 | 1,567.0 | 4.99× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 22,163.6 | 4,435.6 | 5.00× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,472.7 | 1,495.5 | 5.00× faster |
| argsort | 3 elements, non-monotonic | 980.8 | 196.3 | 5.00× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,078.1 | 1,016.0 | 5.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 2,500.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,100.0 | 5.00× faster |
| Array method: any | 1,024 elements | 912.0 | 182.0 | 5.01× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 7,620.4 | 1,519.3 | 5.02× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,407,882.6 | 280,628.2 | 5.02× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 7,687.0 | 1,528.9 | 5.03× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,544.1 | 1,500.2 | 5.03× faster |
| round | 3 elements | 675.3 | 134.2 | 5.03× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,381,045.8 | 274,348.6 | 5.03× faster |
| Output reuse: argmin | 8 × 3, float64 | 716.8 | 142.3 | 5.04× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,636.3 | 324.5 | 5.04× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 22,444.2 | 4,445.1 | 5.05× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,080.0 | 1,005.0 | 5.05× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,658.4 | 1,514.5 | 5.06× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 177,663.3 | 35,092.7 | 5.06× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,656.0 | 327.0 | 5.06× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,115.0 | 1,010.0 | 5.06× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 26,442.0 | 5,213.4 | 5.07× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 19,040.8 | 3,750.6 | 5.08× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 18,990.8 | 3,738.1 | 5.08× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 5,090.4 | 1,001.9 | 5.08× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,100.0 | 1,200.0 | 5.08× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,065.7 | 3,750.6 | 5.08× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,534.6 | 1,481.2 | 5.09× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,960.2 | 3,530.1 | 5.09× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,155.3 | 1,012.5 | 5.09× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 7,815.6 | 1,533.6 | 5.10× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,679.9 | 1,114.2 | 5.10× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 19,128.2 | 3,750.6 | 5.10× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 19,415.9 | 3,800.6 | 5.11× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,399.4 | 860.5 | 5.11× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 5,960.6 | 1,164.8 | 5.12× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,740.1 | 340.0 | 5.12× faster |
| ones | 3 elements | 547.6 | 107.0 | 5.12× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 19,078.2 | 3,725.6 | 5.12× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,128.3 | 3,725.6 | 5.13× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,827.5 | 743.7 | 5.15× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,620.3 | 1,476.4 | 5.16× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,761.8 | 341.3 | 5.16× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 27,054.6 | 5,238.4 | 5.16× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,827.0 | 740.2 | 5.17× faster |
| diagflat | 32 elements | 2,567.9 | 496.6 | 5.17× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,064.0 | 979.1 | 5.17× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 26,992.1 | 5,213.4 | 5.18× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 213,511.6 | 41,230.0 | 5.18× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 7,677.5 | 1,481.2 | 5.18× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,278.1 | 1,017.7 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 177,034.7 | 34,037.1 | 5.20× faster |
| tile | 1,024 elements | 2,267.6 | 435.8 | 5.20× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 30,707.8 | 5,901.4 | 5.20× faster |
| integer true divide | 3 elements, int64 | 525.1 | 100.9 | 5.20× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 5,078.1 | 975.6 | 5.20× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,119.1 | 790.7 | 5.21× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,078.1 | 972.1 | 5.22× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 340.0 | 5.24× faster |
| operator.matmul | 3 elements | 487.3 | 93.0 | 5.24× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,847.0 | 733.7 | 5.24× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,785.0 | 340.0 | 5.25× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 211,291.2 | 40,209.8 | 5.25× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,916.8 | 34,222.1 | 5.26× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,920.0 | 743.7 | 5.27× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,678.4 | 695.7 | 5.29× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 5,262.3 | 994.9 | 5.29× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 429,454.0 | 81,094.0 | 5.30× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 5,269.3 | 993.2 | 5.31× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,659.7 | 876.7 | 5.31× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.1 | 240.0 | 5.33× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 68,454.8 | 12,831.2 | 5.34× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,915.0 | 733.7 | 5.34× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 45,483.8 | 8,516.7 | 5.34× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 45,790.3 | 8,570.7 | 5.34× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 274,707.8 | 51,388.0 | 5.35× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 211,932.6 | 39,549.8 | 5.36× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,510.9 | 653.7 | 5.37× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 55,509.3 | 10,301.7 | 5.39× faster |
| Arguments: split axis | 512 × 3, float64 | 4,475.0 | 830.0 | 5.39× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,646.7 | 861.7 | 5.39× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 55,409.3 | 10,268.3 | 5.40× faster |
| ones like | 3 elements | 777.4 | 144.0 | 5.40× faster |
| Output reuse: sum | 512 × 3, float64 | 5,002.0 | 926.5 | 5.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 212,752.8 | 39,369.6 | 5.40× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 23,124.5 | 4,276.6 | 5.41× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,188.3 | 404.7 | 5.41× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 55,709.3 | 10,301.7 | 5.41× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,464.7 | 6,549.1 | 5.42× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 55,609.3 | 10,268.3 | 5.42× faster |
| Arguments: split axis | 8 × 3, float64 | 4,403.5 | 812.3 | 5.42× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 23,228.5 | 4,274.1 | 5.43× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,506.6 | 828.7 | 5.44× faster |
| Output reuse: stack | 512 × 3, float64 | 4,662.2 | 856.7 | 5.44× faster |
| integer divide | 3 elements, int64 | 551.0 | 101.2 | 5.45× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 30,705.3 | 5,638.5 | 5.45× faster |
| array split | 1,024 elements | 4,416.0 | 807.1 | 5.47× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 30,667.8 | 5,600.9 | 5.48× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 55,509.3 | 10,101.7 | 5.50× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 55,709.3 | 10,135.0 | 5.50× faster |
| split | 1,024 elements | 4,921.3 | 895.1 | 5.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 55,576.0 | 10,101.7 | 5.50× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 55,609.3 | 10,101.7 | 5.50× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,755.1 | 680.0 | 5.52× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,669.9 | 302.1 | 5.53× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 1,100.0 | 5.55× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 310.0 | 5.55× faster |
| linspace: dtype=bool | 512 samples | 3,615.0 | 650.0 | 5.56× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,199,961.4 | 754,799.8 | 5.56× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,632.5 | 293.0 | 5.57× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 6,169.6 | 1,107.3 | 5.57× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,349.5 | 600.0 | 5.58× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 1,200.0 | 5.58× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,428.2 | 434.7 | 5.59× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,625.4 | 646.0 | 5.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 2,100.0 | 5.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,213.7 | 749.7 | 5.62× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 6,258.1 | 1,110.3 | 5.64× faster |
| isneginf | 1,024 elements | 1,174.7 | 208.3 | 5.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,850.0 | 2,100.0 | 5.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,785.3 | 4,560.1 | 5.65× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,142,174.8 | 376,830.6 | 5.68× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,820.0 | 320.0 | 5.69× faster |
| searchsorted | 3 elements | 721.4 | 126.8 | 5.69× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 18,790.7 | 3,300.6 | 5.69× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 18,803.1 | 3,300.6 | 5.70× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,995.0 | 700.0 | 5.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 700.0 | 5.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 2,100.0 | 5.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| array split | 3 elements | 3,813.6 | 667.4 | 5.71× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,725.1 | 651.7 | 5.72× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,341.2 | 234.5 | 5.72× faster |
| meshgrid | two 3-element vectors | 7,615.3 | 1,328.8 | 5.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 1,971.1 | 343.8 | 5.73× faster |
| isclose | 1,024 elements | 10,452.7 | 1,822.3 | 5.74× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 18,790.7 | 3,275.6 | 5.74× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 18,803.2 | 3,275.6 | 5.74× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,752.2 | 305.0 | 5.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 1,984.0 | 345.3 | 5.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,950.0 | 2,600.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,450.0 | 600.0 | 5.75× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,426.8 | 595.8 | 5.75× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,749.8 | 303.8 | 5.76× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,686.1 | 6,193.1 | 5.76× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 106,318.7 | 18,429.7 | 5.77× faster |
| Array method: all | 3 elements | 608.8 | 105.5 | 5.77× faster |
| outer | 3 elements | 1,096.9 | 190.0 | 5.77× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 165,172.3 | 28,609.6 | 5.77× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,184.9 | 205.0 | 5.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,150.0 | 2,100.0 | 5.79× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 105,645.0 | 18,221.7 | 5.80× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,725.9 | 642.0 | 5.80× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,452.4 | 594.7 | 5.80× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,723.7 | 296.7 | 5.81× faster |
| Array protocol: contains | 1,024 int64 elements | 1,184.0 | 203.7 | 5.81× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 3,838.8 | 657.2 | 5.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 2,600.0 | 5.85× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,250.2 | 213.8 | 5.85× faster |
| linspace: dtype=int64 | 8 samples | 3,280.0 | 560.0 | 5.86× faster |
| coplanar: integer points | 10,000 elements | 74,202.6 | 12,658.2 | 5.86× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 6,526.7 | 1,109.8 | 5.88× faster |
| split | 3 elements | 4,413.0 | 750.4 | 5.88× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,895.9 | 492.4 | 5.88× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,767.2 | 470.1 | 5.89× faster |
| all | 1,024 elements | 1,330.2 | 225.7 | 5.89× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,228.5 | 2,072.6 | 5.90× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,682.4 | 622.0 | 5.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 2,600.0 | 5.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 2,600.0 | 5.92× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 3,810.2 | 643.0 | 5.93× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,142.7 | 9,268.3 | 5.95× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 55,176.3 | 9,268.0 | 5.95× faster |
| logical and: int64 / float scalar first | 576 elements | 1,036.5 | 174.0 | 5.96× faster |
| integer operator.true divide | 3 elements, int64 | 574.5 | 96.4 | 5.96× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 9,391.9 | 1,572.9 | 5.97× faster |
| random.uniform | 3 elements | 1,184.2 | 198.0 | 5.98× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,109.3 | 9,201.7 | 5.99× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,905.1 | 484.7 | 5.99× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,160.3 | 4,530.1 | 6.00× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,935.1 | 656.2 | 6.00× faster |
| argwhere | 1,024 elements | 3,512.1 | 585.7 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 800.0 | 6.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 1,700.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 1,700.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 800.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,724.9 | 1,120.4 | 6.00× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,089.6 | 681.2 | 6.00× faster |
| Output reuse: mean | 512 × 3, float64 | 6,173.7 | 1,028.0 | 6.01× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 55,176.0 | 9,168.3 | 6.02× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,620.0 | 600.0 | 6.03× faster |
| logical and: int64 / int scalar first | 576 elements | 1,112.0 | 183.7 | 6.05× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,850.0 | 800.0 | 6.06× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,960.3 | 652.8 | 6.07× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 35,448.8 | 5,841.6 | 6.07× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 104,877.4 | 17,258.0 | 6.08× faster |
| Array method: mean | 1,024 elements | 1,599.1 | 262.8 | 6.09× faster |
| logical and: int64 / int scalar | 576 elements | 1,114.7 | 182.7 | 6.10× faster |
| logical and: int64 / float scalar | 576 elements | 1,052.0 | 172.2 | 6.11× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,113.5 | 182.3 | 6.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 1,700.0 | 6.12× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 1,700.0 | 6.12× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,430.3 | 4,320.1 | 6.12× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 8,686.7 | 1,419.9 | 6.12× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,960.0 | 320.0 | 6.13× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 100,045.2 | 16,324.2 | 6.13× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 225,718.8 | 36,786.2 | 6.14× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,400.3 | 4,300.0 | 6.14× faster |
| diagflat | 3 elements | 2,287.1 | 371.8 | 6.15× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 600.0 | 6.17× faster |
| interp.unordered | 1,024 elements | 48,434.4 | 7,853.8 | 6.17× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 225,338.8 | 36,506.2 | 6.17× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 104,540.9 | 16,918.0 | 6.18× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,963.4 | 641.2 | 6.18× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,968.1 | 641.7 | 6.18× faster |
| expand dims | 1,024 elements | 1,197.2 | 193.5 | 6.19× faster |
| linalg.norm | 1,024 elements | 1,207.6 | 195.1 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: std | 512 × 3, float64 | 14,761.7 | 2,379.2 | 6.20× faster |
| linspace: dtype=bool | 8 samples | 3,110.0 | 500.0 | 6.22× faster |
| mean: empty rows | 576 elements | 4,768.7 | 765.5 | 6.23× faster |
| random.randint | 1,024 elements | 9,248.1 | 1,482.2 | 6.24× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,810.0 | 290.0 | 6.24× faster |
| clip | 3 elements | 1,334.8 | 213.3 | 6.26× faster |
| allclose | 1,024 elements | 11,745.7 | 1,876.6 | 6.26× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,904.6 | 623.2 | 6.27× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,060.3 | 4,310.0 | 6.28× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 5,190.8 | 826.2 | 6.28× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,860.0 | 455.0 | 6.29× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,225.3 | 4,330.1 | 6.29× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 5,212.3 | 827.2 | 6.30× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,701.9 | 587.5 | 6.30× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,416.6 | 700.7 | 6.30× faster |
| argmin | 1,024 elements | 1,065.9 | 169.0 | 6.31× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 104,113.6 | 16,461.2 | 6.32× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 103,987.7 | 16,431.1 | 6.33× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,422.6 | 698.7 | 6.33× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,077.7 | 170.3 | 6.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 600.0 | 6.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| zeros like | 1,024 elements | 921.4 | 145.4 | 6.34× faster |
| Output reuse: clip | 8 × 3, float64 | 1,338.7 | 209.8 | 6.38× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,672.7 | 262.0 | 6.38× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,479.1 | 700.2 | 6.40× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,715.4 | 4,330.0 | 6.40× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,938.5 | 615.0 | 6.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,545.3 | 4,300.0 | 6.41× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,670.2 | 260.0 | 6.42× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,457.6 | 693.2 | 6.43× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,166.6 | 647.5 | 6.44× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 104,129.5 | 16,173.1 | 6.44× faster |
| Arguments: std correction | 512 × 3, float64 | 14,760.0 | 2,289.9 | 6.45× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,091.0 | 169.0 | 6.46× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 104,078.1 | 16,122.1 | 6.46× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,549.7 | 703.2 | 6.47× faster |
| Output reuse: var | 512 × 3, float64 | 15,649.7 | 2,418.0 | 6.47× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 103,164.6 | 15,939.3 | 6.47× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,420.3 | 4,080.0 | 6.48× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 104,893.6 | 16,168.8 | 6.49× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,569.7 | 704.2 | 6.49× faster |
| expand dims | 3 elements | 1,253.7 | 193.0 | 6.49× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,175.0 | 2,180.0 | 6.50× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,664.7 | 4,561.2 | 6.50× faster |
| Arguments: var correction | 512 × 3, float64 | 14,320.0 | 2,200.0 | 6.51× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,735.0 | 2,260.0 | 6.52× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,259.2 | 498.7 | 6.53× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,454.9 | 2,210.0 | 6.54× faster |
| isneginf | 3 elements | 826.4 | 126.3 | 6.54× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,085.6 | 624.0 | 6.55× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,935.0 | 2,280.0 | 6.55× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,945.0 | 296.6 | 6.56× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,463.9 | 223.1 | 6.56× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,160.0 | 176.7 | 6.56× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,830.3 | 4,390.0 | 6.57× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,160.2 | 176.2 | 6.58× faster |
| linspace: endpoint=False | 512 samples | 2,870.0 | 435.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,020.3 | 4,070.0 | 6.64× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 41,712.5 | 6,266.6 | 6.66× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,849.0 | 277.5 | 6.66× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,512.5 | 377.0 | 6.67× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,119.9 | 617.2 | 6.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,370.3 | 204.7 | 6.69× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,246.0 | 186.0 | 6.70× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,980.3 | 4,620.1 | 6.71× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 80,911.4 | 11,963.0 | 6.76× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 5,003,651.4 | 731,687.4 | 6.84× faster |
| cross | 1,024 × 3 | 17,063.2 | 2,494.2 | 6.84× faster |
| sum | 1,024 elements | 1,115.9 | 162.9 | 6.85× faster |
| linspace: retstep=True | 512 samples | 3,085.1 | 450.0 | 6.86× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,478,731.0 | 360,946.8 | 6.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,310.1 | 1,500.0 | 6.87× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 7,220.0 | 1,050.0 | 6.88× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,367.2 | 198.4 | 6.89× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,353.1 | 196.1 | 6.90× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 1,400.0 | 6.93× faster |
| nanmax | 1,024 elements, finite/NaN | 1,910.6 | 275.5 | 6.93× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,372.3 | 197.3 | 6.96× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,327.7 | 190.6 | 6.96× faster |
| nanmin | 1,024 elements, finite/NaN | 1,867.6 | 267.3 | 6.99× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,070.1 | 1,440.0 | 6.99× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 500.0 | 7.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 500.0 | 7.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,327.8 | 189.5 | 7.01× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,582.5 | 367.6 | 7.03× faster |
| Output reuse: isneginf | 8 × 3, float64 | 763.2 | 108.5 | 7.03× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 1,350.0 | 7.04× faster |
| linspace: endpoint=False | 8 samples | 2,465.0 | 350.0 | 7.04× faster |
| isposinf | 1,024 elements | 1,467.0 | 207.5 | 7.07× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,060.2 | 1,420.0 | 7.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 550.0 | 7.09× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,270.1 | 320.0 | 7.09× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,841.2 | 400.5 | 7.09× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,250.0 | 740.0 | 7.09× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,851.0 | 260.0 | 7.12× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.0 | 230.0 | 7.13× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,495.3 | 209.4 | 7.14× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,950.5 | 272.7 | 7.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 600.0 | 7.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,440.0 | 340.0 | 7.18× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,902.8 | 822.2 | 7.18× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,532.2 | 213.3 | 7.19× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,249.0 | 869.1 | 7.19× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| linspace: retstep=True | 8 samples | 2,665.0 | 370.0 | 7.20× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,400.0 | 470.0 | 7.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 1,350.0 | 7.26× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,497.3 | 206.3 | 7.26× faster |
| Array method: mean | 3 elements | 1,397.0 | 192.3 | 7.27× faster |
| fabs | 1,024 elements | 2,186.9 | 300.8 | 7.27× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,680.0 | 230.0 | 7.30× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 1,300.0 | 7.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 1,300.0 | 7.31× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,852.8 | 253.0 | 7.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 1,500.0 | 7.33× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 255,624.0 | 34,786.0 | 7.35× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 256,224.2 | 34,866.0 | 7.35× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,425.0 | 193.8 | 7.35× faster |
| argmin | 3 elements | 779.9 | 106.0 | 7.36× faster |
| argmax | 3 elements | 789.9 | 106.8 | 7.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 1,500.0 | 7.40× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 258,665.0 | 34,866.0 | 7.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 1,450.0 | 7.45× faster |
| linspace | 1,024 elements | 3,152.6 | 423.1 | 7.45× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 630.0 | 7.46× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 1,500.0 | 7.47× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,838.3 | 781.7 | 7.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,250.0 | 1,500.0 | 7.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 600.0 | 7.50× faster |
| linspace: dtype=float64 | 512 samples | 3,300.1 | 440.0 | 7.50× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,902.4 | 785.8 | 7.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 1,500.0 | 7.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 1,300.0 | 7.54× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,286.0 | 169.8 | 7.58× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,156.4 | 284.5 | 7.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,280.0 | 300.0 | 7.60× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,905.0 | 250.5 | 7.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 1,300.0 | 7.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 1,300.0 | 7.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,600.0 | 600.0 | 7.67× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,371.9 | 825.1 | 7.72× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,002.7 | 906.5 | 7.73× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 273,467.2 | 35,166.0 | 7.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 1,400.0 | 7.79× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| zeros like | 3 elements | 675.2 | 86.6 | 7.80× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,440.3 | 3,640.0 | 7.81× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,743.8 | 222.0 | 7.85× faster |
| indices | 2 × 2 | 1,773.1 | 225.5 | 7.86× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,950.0 | 500.0 | 7.90× faster |
| roll | 1,024 elements | 4,605.3 | 582.8 | 7.90× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 10,287.4 | 1,300.3 | 7.91× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 10,287.6 | 1,300.3 | 7.91× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,484.6 | 187.3 | 7.93× faster |
| 2D vector squared distance | pre-existing rows | 606.7 | 76.3 | 7.95× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,980.3 | 3,640.0 | 7.96× faster |
| cumsum | 3 elements | 1,022.9 | 128.3 | 7.97× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,749.5 | 219.1 | 7.99× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 500.0 | 8.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 550.0 | 8.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,450.1 | 1,680.0 | 8.01× faster |
| linspace: dtype=float64 | 8 samples | 2,890.0 | 360.0 | 8.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,250.0 | 1,400.0 | 8.04× faster |
| 3D vector squared distance | pre-existing rows | 606.1 | 75.1 | 8.07× faster |
| isposinf | 3 elements | 1,024.4 | 126.3 | 8.11× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,349.9 | 781.5 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 800.0 | 8.13× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,170.6 | 267.1 | 8.13× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,200.9 | 146.8 | 8.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 500.0 | 8.20× faster |
| prod | 3 elements | 969.9 | 118.0 | 8.22× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,268.2 | 274.5 | 8.26× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,815.1 | 340.0 | 8.28× faster |
| squared distance | 3 elements | 654.4 | 78.7 | 8.32× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,475.3 | 3,640.1 | 8.37× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,765.8 | 209.0 | 8.45× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 100,805.7 | 11,857.7 | 8.50× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,518.7 | 645.8 | 8.55× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,590.6 | 651.7 | 8.58× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,265.3 | 3,635.1 | 8.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,670.1 | 310.0 | 8.61× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 98,795.0 | 11,381.3 | 8.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,230.0 | 368.7 | 8.76× faster |
| Output reuse: isposinf | 8 × 3, float64 | 960.2 | 109.5 | 8.77× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 5,907.0 | 671.7 | 8.79× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,535.3 | 3,130.0 | 8.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 700.0 | 8.86× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,200.0 | 360.0 | 8.89× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,712.0 | 528.8 | 8.91× faster |
| Output reuse: logical and | 8 × 3, float64 | 839.3 | 93.7 | 8.95× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,746.8 | 641.2 | 8.96× faster |
| tile | 3 elements | 2,009.8 | 224.0 | 8.97× faster |
| Output reuse: amax | 8 × 3, float64 | 1,286.0 | 143.2 | 8.98× faster |
| Output reuse: all | 8 × 3, float64 | 1,196.2 | 133.0 | 8.99× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 26,238.0 | 2,900.3 | 9.05× faster |
| Arguments: unique equal nan | 8 elements | 4,866.5 | 537.8 | 9.05× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 6,094.1 | 673.2 | 9.05× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,720.3 | 2,840.0 | 9.06× faster |
| Output reuse: logical xor | 8 × 3, float64 | 830.5 | 91.5 | 9.08× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 7,680.0 | 845.0 | 9.09× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,820.1 | 310.0 | 9.10× faster |
| interp.periodic | 3 elements | 5,560.4 | 611.0 | 9.10× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,918.4 | 648.5 | 9.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,947.9 | 649.5 | 9.16× faster |
| cumprod | 3 elements | 939.0 | 102.5 | 9.16× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,563.5 | 170.5 | 9.17× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 26,304.7 | 2,867.3 | 9.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,350.0 | 800.0 | 9.19× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,135.4 | 3,060.0 | 9.19× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,570.3 | 2,990.0 | 9.22× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,245.0 | 134.8 | 9.24× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,310.0 | 250.0 | 9.24× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,585.3 | 2,760.0 | 9.27× faster |
| Arguments: interp period | 8 elements | 5,696.6 | 614.0 | 9.28× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,375.1 | 1,010.0 | 9.28× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,880.0 | 310.0 | 9.29× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,924.0 | 529.5 | 9.30× faster |
| determinant | 3 × 3 | 1,549.1 | 165.8 | 9.34× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 650.0 | 9.38× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,500.3 | 2,820.0 | 9.40× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,460.4 | 3,130.0 | 9.41× faster |
| 3D vector length (norm) | pre-existing rows | 752.9 | 80.0 | 9.41× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 700.0 | 9.43× faster |
| amax | 3 elements | 908.5 | 96.3 | 9.44× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,868.6 | 615.0 | 9.54× faster |
| amin | 3 elements | 908.5 | 95.1 | 9.55× faster |
| Output reuse: any | 8 × 3, float64 | 1,218.5 | 127.0 | 9.59× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 6,478.7 | 675.2 | 9.60× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,410.3 | 2,750.0 | 9.60× faster |
| Arguments: unique options | 8 elements | 8,583.7 | 892.8 | 9.61× faster |
| linspace | 3 elements | 2,438.5 | 252.4 | 9.66× faster |
| mean | 1,024 elements | 1,874.3 | 193.3 | 9.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,445.1 | 860.0 | 9.82× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 202,419.6 | 20,595.2 | 9.83× faster |
| sum | 3 elements | 936.6 | 95.0 | 9.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D vector length (norm) | pre-existing rows | 781.8 | 79.1 | 9.88× faster |
| Output reuse: logical or | 8 × 3, float64 | 847.3 | 85.7 | 9.88× faster |
| distance | 3 elements | 1,051.7 | 106.4 | 9.89× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,966.4 | 198.1 | 9.93× faster |
| linalg.norm | 3 elements | 751.4 | 75.6 | 9.93× faster |
| Output reuse: amin | 8 × 3, float64 | 1,307.7 | 131.5 | 9.94× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,458.4 | 747.8 | 9.97× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,472.7 | 747.8 | 9.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,227.7 | 122.7 | 10.00× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 199,597.5 | 19,911.6 | 10.02× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 6,781.8 | 676.2 | 10.03× faster |
| Arguments: randint dtype | 8 Boolean elements | 3,153.5 | 314.0 | 10.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,050.0 | 700.0 | 10.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,050.0 | 700.0 | 10.07× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 204,258.0 | 20,221.9 | 10.10× faster |
| 3D vector distance | pre-existing rows | 1,079.8 | 106.9 | 10.11× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 93,294.8 | 9,229.5 | 10.11× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 77,013.0 | 7,601.0 | 10.13× faster |
| 2D vector distance | pre-existing rows | 1,082.8 | 106.8 | 10.14× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 199,680.4 | 19,684.4 | 10.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 600.0 | 10.17× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 199,221.9 | 19,567.1 | 10.18× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 76,946.7 | 7,501.3 | 10.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 650.0 | 10.31× faster |
| Output reuse: sum | 8 × 3, float64 | 1,278.0 | 123.7 | 10.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,310.0 | 320.0 | 10.34× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,848.0 | 564.8 | 10.35× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 207,166.2 | 19,982.9 | 10.37× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,669.0 | 1,507.5 | 10.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,299.5 | 700.0 | 10.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 600.0 | 10.50× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 5,807.2 | 546.3 | 10.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 600.0 | 10.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 600.0 | 10.67× faster |
| any | 3 elements | 1,208.0 | 112.8 | 10.71× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,692.0 | 157.8 | 10.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 600.0 | 10.75× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,703.6 | 344.3 | 10.76× faster |
| linspace: subnormal scalar endpoints | 8 samples | 3,120.0 | 290.0 | 10.76× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 650.0 | 10.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 600.0 | 10.83× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 216,263.7 | 19,943.1 | 10.84× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 219,935.2 | 20,225.0 | 10.87× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 217,118.6 | 19,958.2 | 10.88× faster |
| roll | 3 elements | 4,636.8 | 425.8 | 10.89× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 5,965.7 | 547.7 | 10.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 600.0 | 10.92× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 214,286.4 | 19,493.0 | 10.99× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 222,595.6 | 20,245.0 | 11.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,710.1 | 245.0 | 11.06× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 365,057.5 | 32,864.0 | 11.11× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 228,384.5 | 20,554.6 | 11.11× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 215,793.2 | 19,392.6 | 11.13× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,499.0 | 134.5 | 11.14× faster |
| Arguments: size axis | 512 × 3, float64 | 1,785.0 | 160.0 | 11.16× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 600.0 | 11.17× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 368,218.1 | 32,962.7 | 11.17× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 232,779.7 | 20,571.4 | 11.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,799.5 | 600.0 | 11.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 600.0 | 11.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 600.0 | 11.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 600.0 | 11.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,899.5 | 600.0 | 11.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 17,124.4 | 1,480.4 | 11.57× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 369,075.7 | 31,811.6 | 11.60× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 231,938.2 | 19,984.9 | 11.61× faster |
| nanmax | 3 elements, finite/NaN | 1,756.1 | 151.3 | 11.61× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 368,918.8 | 31,629.4 | 11.66× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 232,464.6 | 19,654.7 | 11.83× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 233,195.7 | 19,569.0 | 11.92× faster |
| nanmin | 3 elements, finite/NaN | 1,661.8 | 139.0 | 11.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 600.0 | 12.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 600.0 | 12.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 600.0 | 12.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 600.0 | 12.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 600.0 | 12.00× faster |
| random.randint | 3 elements | 2,870.7 | 239.0 | 12.01× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 234,280.6 | 19,350.5 | 12.11× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 403,706.1 | 33,104.4 | 12.19× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,469.2 | 201.3 | 12.27× faster |
| argwhere | 3 elements | 1,646.0 | 134.1 | 12.28× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 246,159.3 | 19,885.6 | 12.38× faster |
| any | 1,024 elements | 1,423.0 | 113.8 | 12.51× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 244,168.7 | 19,422.6 | 12.57× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,742.6 | 1,807.1 | 12.59× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 405,607.7 | 32,190.3 | 12.60× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,454.4 | 908.0 | 12.61× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,271.0 | 100.8 | 12.62× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,484.0 | 117.2 | 12.66× faster |
| 2D vector normalization | pre-existing rows | 1,172.8 | 91.7 | 12.79× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 259,505.0 | 20,225.0 | 12.83× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 274,888.8 | 21,405.2 | 12.84× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,294.0 | 99.8 | 12.97× faster |
| sum | 16,384 values, packed bool | 7,984.1 | 615.2 | 12.98× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,885.6 | 221.0 | 13.06× faster |
| unique: axis=0, return counts | 512 × 2 | 133,231.5 | 10,200.1 | 13.06× faster |
| linalg.det | 3 × 3 | 2,100.0 | 160.6 | 13.08× faster |
| normalize | 3 elements | 1,155.5 | 87.8 | 13.16× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,523.0 | 115.5 | 13.18× faster |
| unique: axis=0, return index | 512 × 2 | 138,736.6 | 10,170.2 | 13.64× faster |
| all | 3 elements | 1,130.3 | 82.5 | 13.70× faster |
| mean | 3 elements | 1,704.3 | 122.5 | 13.91× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 109,485.0 | 7,837.6 | 13.97× faster |
| 3D vector normalization | pre-existing rows | 1,227.3 | 87.7 | 14.00× faster |
| Arguments: size axis | 8 × 3, float64 | 1,746.0 | 124.0 | 14.08× faster |
| Output reuse: var | 8 × 3, float64 | 5,485.5 | 382.7 | 14.33× faster |
| unique: return counts | 8 elements | 5,460.1 | 380.0 | 14.37× faster |
| Output reuse: std | 8 × 3, float64 | 5,427.7 | 376.5 | 14.42× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 18,815.7 | 1,300.3 | 14.47× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 18,778.3 | 1,287.6 | 14.58× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,865.1 | 535.0 | 14.70× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,851.8 | 10,500.2 | 14.75× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 21,345.4 | 1,440.4 | 14.82× faster |
| Arguments: var correction | 8 × 3, float64 | 5,271.0 | 350.8 | 15.03× faster |
| Array protocol: contains | 3 int64 elements | 1,006.6 | 66.9 | 15.05× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,825.2 | 3,755.9 | 15.13× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,417.2 | 810.0 | 15.33× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,282.9 | 735.5 | 15.34× faster |
| var | 1,024 elements | 5,774.4 | 370.5 | 15.59× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,604.4 | 359.2 | 15.60× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,305.1 | 780.0 | 15.78× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,588.1 | 353.0 | 15.83× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,241.7 | 330.2 | 15.87× faster |
| Arguments: std correction | 8 × 3, float64 | 5,568.5 | 350.0 | 15.91× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 60,715.2 | 3,781.0 | 16.06× faster |
| sum | 128 values, packed bool | 1,296.7 | 80.7 | 16.06× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,764.6 | 230.5 | 16.33× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,699.7 | 11,340.0 | 16.46× faster |
| std | 1,024 elements | 6,080.7 | 367.3 | 16.56× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,536.0 | 327.5 | 16.90× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 343,633.9 | 19,998.2 | 17.18× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 342,536.6 | 19,788.7 | 17.31× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 338,140.0 | 19,377.0 | 17.45× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 55,176.0 | 3,133.7 | 17.61× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 55,209.3 | 3,133.7 | 17.62× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 342,777.7 | 19,408.5 | 17.66× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,743.5 | 97.3 | 17.93× faster |
| nansum | 1,024 elements, finite/NaN | 4,417.5 | 245.3 | 18.01× faster |
| Output reuse: mean | 8 × 3, float64 | 2,370.7 | 129.0 | 18.38× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 380,232.9 | 20,487.8 | 18.56× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 365,478.0 | 19,404.8 | 18.83× faster |
| nansum | 3 elements, finite/NaN | 2,410.6 | 124.8 | 19.32× faster |
| unique: axis=0, return index | 8 × 2 | 16,135.2 | 835.1 | 19.32× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 3,023.4 | 146.0 | 20.71× faster |
| unique: axis=0, return counts | 8 × 2 | 18,145.2 | 870.0 | 20.86× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,975.2 | 1,030.0 | 21.34× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,750.5 | 128.5 | 21.40× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,158.5 | 843.7 | 23.89× faster |
| coplanar: integer points | 576 elements | 19,935.5 | 800.2 | 24.91× faster |
| var | 3 elements | 4,827.4 | 170.0 | 28.40× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 10,516.0 | 350.0 | 30.05× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,654.2 | 318.0 | 30.36× faster |
| std | 3 elements | 5,281.7 | 169.0 | 31.25× faster |
| Arguments: allclose atol | 8 × 3, float64 | 10,044.5 | 316.5 | 31.74× faster |
| allclose | 3 elements | 9,597.3 | 301.5 | 31.83× faster |
| unique | 3 elements | 4,900.0 | 146.3 | 33.48× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 8,476.9 | 239.5 | 35.39× faster |
| Arguments: isclose atol | 8 × 3, float64 | 8,471.2 | 239.0 | 35.44× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 9,533.0 | 267.3 | 35.67× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 69,788.6 | 1,923.5 | 36.28× faster |
| isclose | 3 elements | 8,475.7 | 227.5 | 37.25× faster |
| 3D vector cross product | pre-existing rows | 10,899.0 | 129.5 | 84.13× faster |
| cross | 3 elements | 11,018.7 | 123.8 | 89.04× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,040.5 | 223.0 | 94.35× faster |
| Array protocol: repr | 3 int64 elements | 12,876.1 | 103.0 | 125.02× faster |
| coplanar | 4 points | 14,572.5 | 75.0 | 194.30× faster |
| coplanar | 1,024 points | 710,852.6 | 1,018.2 | 698.12× faster |
| get vector math | Python setting | — | 54.6 | — |
| set vector math | Python setting | — | 57.5 | — |
| vector math | Python setting | — | 959.4 | — |

**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing
array row with a tuple; `indexed` includes retrieving that row during the
operation. Tuple left/right identifies its operand position.

Small-array cases use three elements; larger cases use 1,024 elements
(or the listed matrix or point dimensions). The 2D NumPy cross product
uses its scalar formula. NumPy distance, squared distance, squared length,
and normalization use equivalent expressions, not built-in functions.
Supplemental and public output-reuse timings use six alternating 200-call batches per backend.
Shape cases reorder or remove axes; sorts use non-monotonic input.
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

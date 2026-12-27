# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-26 15:31 MST on **fluffy**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4672/5042**
Output reuse at or above 2.0× NumPy: **695/1372**
Median nvarray vs NumPy: **2.28× faster** · Average nvarray vs NumPy: **3.38× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,109.1 | 38,896.2 | 2.97× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 23,075.0 | 55,006.8 | 2.38× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 12,121.4 | 26,933.6 | 2.22× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,059.8 | 32,699.8 | 2.17× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,800.0 | 31,879.6 | 2.15× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,760.0 | 30,419.8 | 2.06× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,099.8 | 30,579.8 | 2.03× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,423.0 | 2,860.7 | 2.01× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 10,099.5 | 1.98× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,939.8 | 28,999.8 | 1.94× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,940.0 | 28,959.8 | 1.94× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 317.0 | 592.7 | 1.87× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 9,300.0 | 1.86× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,079.8 | 27,839.8 | 1.85× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,480.0 | 26,439.8 | 1.83× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 4,978.3 | 8,988.4 | 1.81× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,977.5 | 3,458.2 | 1.75× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 350.0 | 610.0 | 1.74× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,896.6 | 3,290.6 | 1.73× slower |
| Output reuse: nanmax across rows **Below 2.0×** | 512 × 64, float64 | 11,749.5 | 20,327.8 | 1.73× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 20,133.0 | 34,800.0 | 1.73× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 5,204.3 | 8,994.5 | 1.73× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 20,368.6 | 33,716.6 | 1.66× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 20,166.3 | 33,366.7 | 1.65× slower |
| interp **NumPy wins** | 1,024 elements | 3,402.0 | 5,616.3 | 1.65× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 10,666.7 | 17,466.7 | 1.64× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 10,599.7 | 17,166.3 | 1.62× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,720.0 | 22,099.8 | 1.61× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,139.8 | 22,240.0 | 1.57× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 5,036.0 | 7,919.2 | 1.57× slower |
| argsort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,964.3 | 7,801.3 | 1.57× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,180.4 | 1,832.2 | 1.55× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,360.0 | 23,679.8 | 1.54× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 5,064.0 | 7,748.3 | 1.53× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,380.0 | 21,959.8 | 1.53× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 5,201.6 | 7,932.3 | 1.52× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,207.4 | 1,840.1 | 1.52× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 39,799.8 | 60,559.6 | 1.52× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,766.7 | 8,749.8 | 1.52× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,699.8 | 20,680.0 | 1.51× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 5,400.0 | 1.50× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 5,920.7 | 8,863.4 | 1.50× slower |
| sort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,757.5 | 7,079.3 | 1.49× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,660.0 | 21,780.0 | 1.49× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 44,219.8 | 65,379.6 | 1.48× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,180.0 | 20,639.8 | 1.46× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 5,800.0 | 1.45× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,420.0 | 20,900.0 | 1.45× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 6,116.7 | 8,800.0 | 1.44× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,620.0 | 23,719.8 | 1.43× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,580.0 | 22,219.8 | 1.43× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 14,839.8 | 21,159.8 | 1.43× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,320.0 | 21,799.8 | 1.42× slower |
| sort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 4,850.3 | 6,895.1 | 1.42× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,694.0 | 5,189.3 | 1.40× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,599.8 | 20,480.0 | 1.40× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 63.9 | 89.0 | 1.39× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,842.1 | 5,328.1 | 1.39× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 144,765.7 | 199,432.3 | 1.38× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,758.3 | 7,924.5 | 1.38× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,300.0 | 23,699.8 | 1.37× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,600.0 | 19,979.8 | 1.37× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,280.0 | 18,160.0 | 1.37× slower |
| Strided predicates: signbit **NumPy wins** | 16 × 8, float64, transposed, column-major output | 237.5 | 323.5 | 1.36× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,159.8 | 22,000.0 | 1.36× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,279.8 | 19,439.8 | 1.36× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 3,436.3 | 4,672.7 | 1.36× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 2,110.0 | 2,865.0 | 1.36× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 42,439.6 | 57,279.6 | 1.35× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,460.0 | 20,859.8 | 1.35× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 15,372.3 | 20,718.0 | 1.35× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 327.5 | 441.0 | 1.35× slower |
| Strided predicates: isfinite **NumPy wins** | 16 × 8, float64, transposed, column-major output | 244.5 | 329.0 | 1.35× slower |
| Column-major output: subtract **NumPy wins** | 16 × 8, float64, transposed | 354.0 | 475.0 | 1.34× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 15,914.8 | 21,341.0 | 1.34× slower |
| Column-major output: greater **NumPy wins** | 16 × 8, float64, transposed | 342.5 | 459.3 | 1.34× slower |
| Strided predicates: isinf **NumPy wins** | 16 × 8, float64, transposed, column-major output | 259.0 | 347.3 | 1.34× slower |
| Column-major output: greater **NumPy wins** | 15 × 9, float64, transposed | 348.5 | 465.0 | 1.33× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 14,840.0 | 19,760.0 | 1.33× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,879.8 | 19,799.8 | 1.33× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,619.8 | 22,099.8 | 1.33× slower |
| Strided predicates: isnan **NumPy wins** | 16 × 8, float64, transposed, column-major output | 260.3 | 346.0 | 1.33× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,720.0 | 19,560.0 | 1.33× slower |
| Column-major output: less equal **NumPy wins** | 16 × 8, float64, transposed | 345.0 | 458.2 | 1.33× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 355.0 | 471.5 | 1.33× slower |
| Column-major output: bitwise xor **NumPy wins** | 16 × 8, int64, transposed | 351.8 | 467.0 | 1.33× slower |
| Column-major output: less equal **NumPy wins** | 15 × 9, float64, transposed | 349.0 | 463.2 | 1.33× slower |
| Column-major output: greater equal **NumPy wins** | 16 × 8, float64, transposed | 346.3 | 458.8 | 1.32× slower |
| Column-major output: equal **NumPy wins** | 16 × 8, float64, transposed | 342.7 | 454.0 | 1.32× slower |
| Column-major output: bitwise and **NumPy wins** | 16 × 8, int64, transposed | 372.8 | 491.3 | 1.32× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 64.1 | 84.4 | 1.32× slower |
| Column-major output: add **NumPy wins** | 16 × 8, float64, transposed | 373.2 | 491.0 | 1.32× slower |
| Column-major output: not equal **NumPy wins** | 16 × 8, float64, transposed | 348.7 | 458.5 | 1.31× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 55,079.6 | 72,399.4 | 1.31× slower |
| Column-major output: less **NumPy wins** | 16 × 8, float64, transposed | 345.5 | 453.7 | 1.31× slower |
| Column-major output: greater equal **NumPy wins** | 15 × 9, float64, transposed | 348.7 | 457.5 | 1.31× slower |
| Column-major output: less **NumPy wins** | 15 × 9, float64, transposed | 351.7 | 461.0 | 1.31× slower |
| Column-major output: bitwise or **NumPy wins** | 16 × 8, int64, transposed | 355.5 | 465.5 | 1.31× slower |
| Column-major output: not equal **NumPy wins** | 15 × 9, float64, transposed | 349.7 | 457.7 | 1.31× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,274.0 | 2,955.5 | 1.30× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 156,699.0 | 203,632.3 | 1.30× slower |
| Column-major output: equal **NumPy wins** | 15 × 9, float64, transposed | 364.0 | 471.7 | 1.30× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 2,525.0 | 3,270.0 | 1.30× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 74,266.3 | 95,933.0 | 1.29× slower |
| Column-major output: add **NumPy wins** | 16 × 8, int64, transposed | 362.5 | 466.3 | 1.29× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,779.8 | 17,699.8 | 1.28× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,340.0 | 22,179.8 | 1.28× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 1,491.5 | 1,903.4 | 1.28× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 43,259.6 | 55,159.6 | 1.28× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 327.8 | 415.8 | 1.27× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,180.0 | 20,519.8 | 1.27× slower |
| Column-major output: multiply **NumPy wins** | 16 × 8, float64, transposed | 368.2 | 466.7 | 1.27× slower |
| Contour: read-only buffer **NumPy wins** | 36 × 2, float64 | 375.0 | 474.5 | 1.27× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,199.8 | 17,959.8 | 1.26× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 3,618.2 | 4,572.7 | 1.26× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,779.8 | 22,439.8 | 1.26× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,380.0 | 19,379.8 | 1.26× slower |
| Contour: read-only buffer **NumPy wins** | 100 × 2, float64 | 376.0 | 473.0 | 1.26× slower |
| Column-major output: add **NumPy wins** | 15 × 9, float64, transposed | 372.0 | 467.5 | 1.26× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,259.8 | 21,659.8 | 1.25× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 36,966.3 | 46,366.3 | 1.25× slower |
| Contour: read-only buffer **NumPy wins** | 1,000 × 2, float64 | 380.0 | 476.0 | 1.25× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 75,166.3 | 94,133.0 | 1.25× slower |
| Column-major output: divide **NumPy wins** | 15 × 9, float64, transposed | 371.5 | 465.0 | 1.25× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 39,033.0 | 48,833.0 | 1.25× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 14,959.8 | 18,699.8 | 1.25× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,579.8 | 23,219.8 | 1.25× slower |
| Contour: read-only buffer **NumPy wins** | 12 × 2, float64 | 378.0 | 471.5 | 1.25× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,800.0 | 19,680.0 | 1.25× slower |
| Column-major output: square **NumPy wins** | 15 × 9, float64, transposed | 355.3 | 441.7 | 1.24× slower |
| Column-major output: bitwise and **NumPy wins** | 15 × 9, int64, transposed | 376.3 | 467.0 | 1.24× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,699.8 | 16,980.0 | 1.24× slower |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,735.0 | 7,104.5 | 1.24× slower |
| Column-major output: square **NumPy wins** | 99 × 331, float64, transposed | 5,829.9 | 7,214.2 | 1.24× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 346.3 | 426.5 | 1.23× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 20,166.7 | 24,833.3 | 1.23× slower |
| Column-major output: bitwise or **NumPy wins** | 15 × 9, int64, transposed | 379.0 | 466.0 | 1.23× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,785.5 | 7,108.0 | 1.23× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,939.8 | 18,339.8 | 1.23× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 337.5 | 414.3 | 1.23× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,781.4 | 7,093.0 | 1.23× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 2,138.0 | 2,619.0 | 1.22× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 331.8 | 406.0 | 1.22× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,200.0 | 13,700.0 | 1.22× slower |
| in-place power **NumPy wins** | 1,024 elements | 900.0 | 1,100.0 | 1.22× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,160.0 | 18,520.0 | 1.22× slower |
| Column-major output: bitwise xor **NumPy wins** | 15 × 9, int64, transposed | 401.8 | 489.8 | 1.22× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,578.6 | 6,792.5 | 1.22× slower |
| Column-major output: subtract **NumPy wins** | 15 × 9, float64, transposed | 383.7 | 467.0 | 1.22× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 1,485.7 | 1,805.6 | 1.22× slower |
| Slice assignment **NumPy wins** | 4 × 4 × 8, int64 to float64, reversed middle axis | 303.0 | 368.3 | 1.22× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,179.8 | 19,660.0 | 1.22× slower |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 693.2 | 842.0 | 1.21× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,780.0 | 17,859.8 | 1.21× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,339.8 | 19,719.8 | 1.21× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 40,479.6 | 48,739.6 | 1.20× slower |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,615.8 | 6,756.7 | 1.20× slower |
| Column-major output: multiply **NumPy wins** | 15 × 9, float64, transposed | 388.0 | 466.2 | 1.20× slower |
| Column-major output: logical and **NumPy wins** | 15 × 9, float64, transposed | 395.7 | 475.5 | 1.20× slower |
| Column-major output: logical or **NumPy wins** | 15 × 9, float64, transposed | 394.5 | 473.5 | 1.20× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 3,300.0 | 1.20× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 20,233.3 | 24,266.7 | 1.20× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 398.3 | 477.5 | 1.20× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 14,880.0 | 17,839.8 | 1.20× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 392.8 | 470.5 | 1.20× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 512 × 128 | 19,366.7 | 23,066.7 | 1.19× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 341.5 | 405.5 | 1.19× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 54,419.6 | 64,559.4 | 1.19× slower |
| integer operator.power **NumPy wins** | 1,024 elements, int64 | 1,508.4 | 1,782.9 | 1.18× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 3,300.0 | 1.18× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 3,300.0 | 1.18× slower |
| Contour: bound column add **NumPy wins** | 1,000 × 2, float64 | 520.5 | 610.0 | 1.17× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 72,399.3 | 84,833.0 | 1.17× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 57,719.6 | 67,459.4 | 1.17× slower |
| Column-major output: floor **NumPy wins** | 15 × 9, float64, transposed | 356.0 | 415.8 | 1.17× slower |
| Column-major output: absolute **NumPy wins** | 15 × 9, float64, transposed | 372.5 | 432.5 | 1.16× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 3,250.0 | 1.16× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,233.3 | 13,033.3 | 1.16× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 414.0 | 480.0 | 1.16× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 144,866.0 | 167,665.7 | 1.16× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 56,079.6 | 64,799.6 | 1.16× slower |
| Column-major output: sqrt **NumPy wins** | 15 × 9, float64, transposed | 359.0 | 414.8 | 1.16× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 73,366.3 | 84,499.3 | 1.15× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 561.0 | 645.5 | 1.15× slower |
| Column-major output: logical xor **NumPy wins** | 15 × 9, float64, transposed | 412.5 | 473.7 | 1.15× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 411.3 | 471.0 | 1.15× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 413.0 | 473.0 | 1.15× slower |
| concatenate: rank 4, int64, reversed, axis=2 **NumPy wins** | 35,937 × 2 × 3 × 3 | 924,322.0 | 1,058,565.2 | 1.15× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 10,100.0 | 11,566.7 | 1.15× slower |
| Column-major output: negative **NumPy wins** | 15 × 9, float64, transposed | 353.0 | 404.0 | 1.14× slower |
| argmin: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 36,766.3 | 42,066.7 | 1.14× slower |
| ravel multi index **NumPy wins** | 3 elements | 682.7 | 777.3 | 1.14× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 512 × 128 | 19,366.3 | 22,033.3 | 1.14× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 22,480.0 | 25,559.8 | 1.14× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 37,066.3 | 42,066.3 | 1.13× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 2,033.3 | 2,304.2 | 1.13× slower |
| Column-major output: add **NumPy wins** | 15 × 9, int64, transposed | 409.3 | 463.7 | 1.13× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 21,900.0 | 24,733.3 | 1.13× slower |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,986.6 | 6,759.7 | 1.13× slower |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 6,199.0 | 6,995.7 | 1.13× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,580.0 | 15,320.0 | 1.13× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 415.5 | 468.0 | 1.13× slower |
| Column-major output: invert **NumPy wins** | 15 × 9, int64, transposed | 380.0 | 428.0 | 1.13× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 21,999.7 | 24,766.7 | 1.13× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,520.0 | 15,220.0 | 1.13× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 6,827.8 | 7,678.8 | 1.12× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 21,666.3 | 24,333.3 | 1.12× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 416.0 | 466.0 | 1.12× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 10,133.3 | 11,333.3 | 1.12× slower |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,607.7 | 6,267.6 | 1.12× slower |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 6,217.7 | 6,945.2 | 1.12× slower |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 6,236.5 | 6,961.0 | 1.12× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 25,299.8 | 28,199.8 | 1.11× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 417.0 | 464.5 | 1.11× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 6,250.9 | 6,960.9 | 1.11× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 6,532.3 | 7,269.3 | 1.11× slower |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,795.4 | 6,447.3 | 1.11× slower |
| Arguments: ravel multi index order **NumPy wins** | 8 coordinates, F order | 998.0 | 1,109.5 | 1.11× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 6,487.4 | 7,208.4 | 1.11× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 415.0 | 461.0 | 1.11× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 25,819.8 | 28,659.8 | 1.11× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 22,366.3 | 24,733.3 | 1.11× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 42,579.8 | 47,039.6 | 1.10× slower |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 6,253.4 | 6,904.2 | 1.10× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,179.7 | 3,501.2 | 1.10× slower |
| interp **NumPy wins** | 128 × 128, strided float64 queries, 2 samples | 46,242.0 | 50,844.0 | 1.10× slower |
| argmin: axis=0, width 17, float64, columns, periodic **NumPy wins** | 4,097 × 17 | 20,133.3 | 22,133.3 | 1.10× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,499.8 | 24,699.8 | 1.10× slower |
| argmax: axis=0, width 8, float64, columns, periodic **NumPy wins** | 4,097 × 8 | 10,033.3 | 11,000.0 | 1.10× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 412.5 | 451.5 | 1.09× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 51,139.6 | 55,959.6 | 1.09× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 8,987.4 | 9,825.0 | 1.09× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 22,266.3 | 24,333.0 | 1.09× slower |
| argmin: axis=0, width 8, float64, columns, periodic **NumPy wins** | 4,097 × 8 | 10,066.7 | 11,000.0 | 1.09× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 8,950.0 | 9,775.0 | 1.09× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 512 × 64 | 10,200.0 | 11,133.0 | 1.09× slower |
| argmax: axis=0, width 17, float64, columns, periodic **NumPy wins** | 4,097 × 17 | 20,433.3 | 22,300.0 | 1.09× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 40,919.6 | 44,619.6 | 1.09× slower |
| Column-major output: logical not **NumPy wins** | 15 × 9, float64, transposed | 370.7 | 403.8 | 1.09× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 434.0 | 472.5 | 1.09× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 154,366.0 | 167,999.0 | 1.09× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 512 × 64 | 10,200.0 | 11,100.0 | 1.09× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 419.5 | 454.5 | 1.08× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 610.0 | 660.0 | 1.08× slower |
| argmax: axis=0, width 9, float64, columns, periodic **NumPy wins** | 4,097 × 9 | 11,166.7 | 12,066.7 | 1.08× slower |
| argmin: axis=0, width 9, float64, columns, periodic **NumPy wins** | 4,097 × 9 | 11,166.7 | 12,066.7 | 1.08× slower |
| Column-major output: logical not **NumPy wins** | 16 × 8, float64, transposed | 371.5 | 401.0 | 1.08× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 78,681.5 | 84,887.5 | 1.08× slower |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,344.5 | 8,999.4 | 1.08× slower |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,368.8 | 8,987.8 | 1.07× slower |
| bitwise xor: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 77,739.8 | 83,264.0 | 1.07× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,782.9 | 6,185.5 | 1.07× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 25,279.8 | 27,039.8 | 1.07× slower |
| Contour: isfinite all **NumPy wins** | 16,384 elements | 2,774.9 | 2,966.7 | 1.07× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 25,679.8 | 27,440.0 | 1.07× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 78,719.8 | 83,760.0 | 1.06× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 37,539.6 | 39,939.6 | 1.06× slower |
| Contour: column slice add **NumPy wins** | 1,000 × 2, float64 | 776.5 | 825.5 | 1.06× slower |
| divide: rank 1, same shape, allocate **NumPy wins** | 300,000, float64 | 78,275.3 | 83,091.3 | 1.06× slower |
| concatenate: rank 4, int64, contiguous, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 770,654.6 | 817,454.4 | 1.06× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 15,259.8 | 16,160.0 | 1.06× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,747.0 | 3,962.5 | 1.06× slower |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,851.0 | 9,357.1 | 1.06× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,244.4 | 6,600.8 | 1.06× slower |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,752.1 | 6,076.0 | 1.06× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,915.9 | 4,129.9 | 1.05× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,550.0 | 5,849.8 | 1.05× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 416.5 | 439.0 | 1.05× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 442.0 | 465.5 | 1.05× slower |
| hstack: rank 4, int64, reversed, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 985,893.2 | 1,038,012.8 | 1.05× slower |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,715.0 | 9,166.5 | 1.05× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 442.5 | 465.0 | 1.05× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,265.2 | 6,580.1 | 1.05× slower |
| argmax: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,833.2 | 6,116.7 | 1.05× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,400.0 | 13,000.0 | 1.05× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 25,399.8 | 26,619.8 | 1.05× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,826.7 | 6,105.7 | 1.05× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,807.5 | 9,227.8 | 1.05× slower |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,270.0 | 1,330.0 | 1.05× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,250.0 | 6,536.6 | 1.05× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 418.0 | 437.0 | 1.05× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 25,639.8 | 26,799.8 | 1.05× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,376.0 | 1,438.0 | 1.05× slower |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,391.7 | 8,769.5 | 1.05× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,266.0 | 6,546.6 | 1.04× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,330.5 | 6,610.0 | 1.04× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 419.5 | 438.0 | 1.04× slower |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 81,673.9 | 85,198.0 | 1.04× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 421.0 | 439.0 | 1.04× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 79,389.8 | 82,741.8 | 1.04× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 419.0 | 436.5 | 1.04× slower |
| Arguments: tobytes order **NumPy wins** | 8 × 3, float64 | 240.2 | 250.0 | 1.04× slower |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,498.5 | 8,842.8 | 1.04× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,419.8 | 16,039.8 | 1.04× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,386.0 | 1,440.0 | 1.04× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,293.4 | 6,537.6 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 54.1 | 56.2 | 1.04× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 2,123.8 | 2,204.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.7 | 69.2 | 1.04× slower |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 85,206.0 | 88,356.1 | 1.04× slower |
| hstack: rank 4, int64, contiguous, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 808,494.4 | 838,274.4 | 1.04× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,099.8 | 20,839.8 | 1.04× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 25,499.8 | 26,419.8 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 69.5 | 72.0 | 1.04× slower |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,482.7 | 8,785.5 | 1.04× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 2,004.2 | 2,075.0 | 1.04× slower |
| hstack: rank 4, float64, stepped, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 1,003,533.6 | 1,038,433.4 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 68.7 | 1.03× slower |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,564.1 | 8,851.4 | 1.03× slower |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 40,933.0 | 42,299.5 | 1.03× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 23,380.0 | 24,139.8 | 1.03× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 8,524.9 | 8,787.5 | 1.03× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,314.5 | 8,567.3 | 1.03× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,396.0 | 1,438.0 | 1.03× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 27,459.8 | 28,279.8 | 1.03× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 8,537.5 | 8,787.5 | 1.03× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,392.0 | 1,432.0 | 1.03× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,678.3 | 8,926.8 | 1.03× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 25,500.0 | 26,219.8 | 1.03× slower |
| concatenate: rank 4, float64, reversed, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 888,334.4 | 912,654.2 | 1.03× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 14,699.7 | 15,100.0 | 1.03× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,719.8 | 16,139.8 | 1.03× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 444.0 | 455.5 | 1.03× slower |
| Temporary arrays: stack **NumPy wins** | 9,801 elements, float64, two vectors, strided third column | 12,933.5 | 13,262.5 | 1.03× slower |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,522.1 | 8,738.2 | 1.03× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 8,975.0 | 9,200.0 | 1.03× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 16,120.0 | 16,519.8 | 1.02× slower |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 11,764.3 | 12,046.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 65.5 | 67.0 | 1.02× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 472,751.2 | 483,211.6 | 1.02× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,600.0 | 15,940.0 | 1.02× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 78,167.8 | 79,817.8 | 1.02× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 8,499.9 | 8,674.9 | 1.02× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 25,479.8 | 25,999.8 | 1.02× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 8,975.0 | 9,149.9 | 1.02× slower |
| Contour: add row in-place **NumPy wins** | 32 × 3, float64 | 538.0 | 548.0 | 1.02× slower |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,483.0 | 8,614.2 | 1.02× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 77,429.7 | 78,571.8 | 1.01× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,659.8 | 23,979.8 | 1.01× slower |
| concatenate: rank 4, int64, stepped, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 1,099,346.2 | 1,114,106.6 | 1.01× slower |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,448.4 | 8,555.5 | 1.01× slower |
| Contour: add row in-place **NumPy wins** | 31 × 3, float64 | 537.0 | 543.0 | 1.01× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 25,259.8 | 25,539.8 | 1.01× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,591.9 | 8,678.9 | 1.01× slower |
| stack: rank 3, int64, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 40,233.3 | 40,633.0 | 1.01× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 410.5 | 414.5 | 1.01× slower |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 226,242.4 | 228,181.4 | 1.01× slower |
| Contour: isfinite all **NumPy wins** | 10,000 elements | 1,885.0 | 1,900.0 | 1.01× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,631.5 | 8,698.6 | 1.01× slower |
| 2D paired-integer assignment **NumPy wins** | 8 × 12, int64, contiguous | 412.5 | 415.6 | 1.01× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 411.0 | 414.0 | 1.01× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,399.8 | 19,539.8 | 1.01× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 22,419.8 | 22,579.8 | 1.01× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 83,516.0 | 84,036.0 | 1.01× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 77,027.8 | 77,499.8 | 1.01× slower |
| Column-major output: floor **NumPy wins** | 99 × 331, float64, transposed | 5,827.0 | 5,862.4 | 1.01× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, int64 | 67,263.6 | 67,657.6 | 1.01× slower |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,628.0 | 8,669.1 | 1.00× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,439.8 | 13,500.0 | 1.00× slower |
| 2D paired-integer assignment **NumPy wins** | 8 × 12, bool, contiguous | 409.4 | 410.9 | 1.00× slower |
| hstack: rank 4, float64, reversed, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 923,894.2 | 927,154.0 | 1.00× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 8,662.5 | 8,687.5 | 1.00× slower |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,803.6 | 10,832.9 | 1.00× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 14,733.3 | 14,766.7 | 1.00× slower |
| Column-major output: bitwise and **NumPy wins** | 99 × 331, int64, transposed | 8,410.5 | 8,429.5 | 1.00× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 8,586.0 | 8,604.4 | 1.00× slower |
| Column-major output: bitwise xor **NumPy wins** | 99 × 331, int64, transposed | 8,470.0 | 8,485.4 | 1.00× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,769.7 | 10,770.5 | 1.00× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 413.0 | 413.0 | 1.00× slower |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 12,200.0 | same speed |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | 1.00× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 31,800.0 | 31,799.7 | 1.00× faster |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 80,477.8 | 80,451.8 | 1.00× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 951.0 | 949.0 | 1.00× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,990.2 | 7,972.2 | 1.00× faster |
| minimum | 35,937 × 1, float64 | 9,463.1 | 9,439.8 | 1.00× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,407.0 | 8,385.5 | 1.00× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 22,519.8 | 22,459.8 | 1.00× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 23,759.8 | 23,679.8 | 1.00× faster |
| Array method: tolist | 3 elements | 130.5 | 130.1 | 1.00× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,763.0 | 5,737.7 | 1.00× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,623.3 | 8,583.9 | 1.00× faster |
| arcsinh | 1,024 elements | 7,088.7 | 7,055.2 | 1.00× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 420.5 | 418.5 | 1.00× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,937.8 | 5,906.8 | 1.01× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,365.2 | 8,320.2 | 1.01× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,793.6 | 5,762.2 | 1.01× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 13,599.8 | 13,519.8 | 1.01× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 414.0 | 411.5 | 1.01× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,381.4 | 8,328.4 | 1.01× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 6,323.8 | 6,283.7 | 1.01× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 6,498.5 | 6,456.1 | 1.01× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 25,639.8 | 25,459.8 | 1.01× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,116.2 | 9,052.2 | 1.01× faster |
| fmin | 1,024 elements | 483.3 | 479.5 | 1.01× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 11,034.7 | 10,942.9 | 1.01× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,371.5 | 8,300.5 | 1.01× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 8,527.3 | 8,455.0 | 1.01× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,828.2 | 5,778.6 | 1.01× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,783.2 | 5,733.3 | 1.01× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 310.2 | 307.5 | 1.01× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,583.3 | 5,533.3 | 1.01× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 60,393.4 | 59,845.4 | 1.01× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,584.2 | 9,494.2 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.5 | 20,500.0 | 1.01× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 83,357.9 | 82,537.9 | 1.01× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 443.0 | 438.5 | 1.01× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 64,687.5 | 64,027.5 | 1.01× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,727.1 | 10,616.7 | 1.01× faster |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 60,461.4 | 59,835.3 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 18,800.0 | 1.01× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 5,889.2 | 5,825.2 | 1.01× faster |
| Column-major output: add | 99 × 331, int64, transposed | 8,439.1 | 8,347.0 | 1.01× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 23,539.8 | 23,279.8 | 1.01× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,516.7 | 5,450.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 16,100.0 | 1.01× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,880.0 | 17,659.8 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,301.0 | 16,100.0 | 1.01× faster |
| tan | 1,024 elements | 4,418.7 | 4,361.9 | 1.01× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 420.3 | 414.8 | 1.01× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 313.0 | 308.8 | 1.01× faster |
| divide: rank 3, same shape, in-place | 1,000 × 100 × 3, float64 | 64,617.4 | 63,733.4 | 1.01× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 63,533.5 | 62,653.4 | 1.01× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 6,356.7 | 6,268.0 | 1.01× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,597.4 | 8,477.0 | 1.01× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,939.8 | 19,660.0 | 1.01× faster |
| Column-major output: add | 99 × 331, float64, transposed | 8,508.5 | 8,386.0 | 1.01× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,184.2 | 9,040.2 | 1.02× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 62,409.4 | 61,423.4 | 1.02× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 7,646.2 | 7,524.2 | 1.02× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,859.8 | 15,600.0 | 1.02× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 26,759.8 | 26,319.8 | 1.02× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,158.2 | 9,006.2 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,283.8 | 83,866.0 | 1.02× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,933.3 | 5,833.2 | 1.02× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,792.2 | 9,626.2 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,500.0 | 1.02× faster |
| fmin.different | 1,024 elements | 466.0 | 458.0 | 1.02× faster |
| multiply: rank 2, same shape, in-place | 100,000 × 3, float64 | 65,051.5 | 63,931.5 | 1.02× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 8,002.2 | 7,864.2 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 11,300.0 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 54.5 | 53.5 | 1.02× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 6,479.9 | 6,364.4 | 1.02× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,713.9 | 7,574.0 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 27,399.8 | 26,899.8 | 1.02× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,640.0 | 18,299.8 | 1.02× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 19,439.8 | 19,080.0 | 1.02× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,686.2 | 7,542.2 | 1.02× faster |
| divide: rank 1, same shape, in-place | 300,000, float64 | 62,489.4 | 61,305.4 | 1.02× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 7,678.2 | 7,532.2 | 1.02× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,600.0 | 4,512.5 | 1.02× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 9,304.2 | 9,126.2 | 1.02× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,415.2 | 6,291.1 | 1.02× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 411.5 | 403.5 | 1.02× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,386.2 | 9,200.2 | 1.02× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 804,055.0 | 787,995.0 | 1.02× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 450.0 | 441.0 | 1.02× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,984.2 | 7,824.2 | 1.02× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,446.7 | 6,317.5 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 14,501.0 | 1.02× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 28,028.7 | 27,461.7 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 18,900.0 | 1.02× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,320.0 | 15,980.0 | 1.02× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,137.5 | 3,071.5 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,300.0 | 1.02× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 18,919.8 | 18,520.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 13,101.0 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,844.0 | 5,711.7 | 1.02× faster |
| arctan2 | 1,024 elements | 8,390.1 | 8,198.6 | 1.02× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 414.0 | 404.5 | 1.02× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 414.0 | 404.5 | 1.02× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 82,327.9 | 80,429.8 | 1.02× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,192.2 | 8,980.2 | 1.02× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 8,495.1 | 8,299.0 | 1.02× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,518.5 | 6,367.5 | 1.02× faster |
| Column-major output: less | 99 × 331, float64, transposed | 6,533.1 | 6,381.5 | 1.02× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 43,739.8 | 42,719.8 | 1.02× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,545.3 | 2,485.5 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 20,600.0 | 1.02× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 8,032.2 | 7,832.2 | 1.03× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,817.9 | 9,573.4 | 1.03× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 8,008.4 | 7,805.9 | 1.03× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 8,543.5 | 8,327.1 | 1.03× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 5,820.9 | 5,673.4 | 1.03× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,501.1 | 6,333.0 | 1.03× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 6,460.9 | 6,293.6 | 1.03× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,220.0 | 15,799.8 | 1.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,160.5 | 3,078.1 | 1.03× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 31,800.0 | 30,966.7 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,069.7 | 10,778.7 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 14,800.0 | 1.03× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 416.0 | 405.0 | 1.03× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 9,590.2 | 9,336.2 | 1.03× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 414.0 | 403.0 | 1.03× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,438.2 | 9,182.2 | 1.03× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 8,786.6 | 8,545.6 | 1.03× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,599.8 | 22,939.8 | 1.03× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,680.2 | 7,464.2 | 1.03× faster |
| cos | 1,024 elements | 4,208.1 | 4,088.6 | 1.03× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,387.4 | 4,262.5 | 1.03× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,455.0 | 6,268.5 | 1.03× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 425.0 | 412.5 | 1.03× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 425.0 | 412.5 | 1.03× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 9,322.2 | 9,044.2 | 1.03× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,413.6 | 9,132.6 | 1.03× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 6,059.7 | 5,878.4 | 1.03× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 416.0 | 403.5 | 1.03× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,676.2 | 7,440.2 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 12,400.0 | 1.03× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 413.5 | 400.5 | 1.03× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 485,217.0 | 469,957.0 | 1.03× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 66,849.6 | 64,719.6 | 1.03× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,059.8 | 19,419.8 | 1.03× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,606.9 | 7,363.9 | 1.03× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 64,381.4 | 62,315.4 | 1.03× faster |
| Contour: add row in-place | 36 × 2, float64 | 543.0 | 525.5 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 12,000.0 | 1.03× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 417.0 | 403.5 | 1.03× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 9,356.2 | 9,052.2 | 1.03× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 205,805.6 | 199,040.1 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,471.7 | 6,258.9 | 1.03× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 34,733.0 | 33,566.3 | 1.03× faster |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 66,589.6 | 64,333.5 | 1.04× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,241.7 | 6,029.0 | 1.04× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 9,176.2 | 8,862.2 | 1.04× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 47,839.8 | 46,199.6 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,200.0 | 1.04× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 23,719.8 | 22,899.8 | 1.04× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 34,634.3 | 33,434.0 | 1.04× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 36,400.7 | 35,134.0 | 1.04× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 34,467.3 | 33,267.3 | 1.04× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,973.2 | 4,797.0 | 1.04× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,764.4 | 10,380.9 | 1.04× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,686.2 | 7,412.2 | 1.04× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 64,751.5 | 62,423.5 | 1.04× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 7,874.2 | 7,590.2 | 1.04× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,515.9 | 9,169.9 | 1.04× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 62,871.4 | 60,585.4 | 1.04× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 24,479.8 | 23,580.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 13,100.0 | 1.04× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,206.2 | 8,866.2 | 1.04× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 417.5 | 402.0 | 1.04× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 43,199.7 | 41,566.7 | 1.04× faster |
| arcsin | 1,024 elements | 4,104.2 | 3,947.7 | 1.04× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,678.2 | 9,308.2 | 1.04× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 8,080.2 | 7,770.2 | 1.04× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,184.2 | 8,830.2 | 1.04× faster |
| sinh | 1,024 elements | 6,536.5 | 6,280.0 | 1.04× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,664.2 | 7,360.2 | 1.04× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 83,809.9 | 80,457.8 | 1.04× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,680.2 | 7,372.2 | 1.04× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 8,142.2 | 7,814.2 | 1.04× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,380.0 | 14,760.0 | 1.04× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 36,334.0 | 34,867.7 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,895.5 | 5,657.2 | 1.04× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 34,599.7 | 33,199.7 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 11,800.0 | 1.04× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 7,810.2 | 7,488.2 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,300.0 | 1.04× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 11,700.0 | 11,216.5 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,500.0 | 1.04× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,768.2 | 9,360.2 | 1.04× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,993.5 | 26,811.0 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,578.2 | 5,342.0 | 1.04× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,000.0 | 16,279.8 | 1.04× faster |
| log1p | 1,024 elements | 5,021.5 | 4,808.0 | 1.04× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,780.2 | 7,446.2 | 1.04× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,796.2 | 7,460.2 | 1.05× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,129,432.0 | 1,079,683.2 | 1.05× faster |
| Contour: minimum identical | 4,096 elements | 897.9 | 858.3 | 1.05× faster |
| sin | 1,024 elements | 3,950.1 | 3,775.3 | 1.05× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 9,696.2 | 9,266.2 | 1.05× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 64,419.5 | 61,515.4 | 1.05× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 420.5 | 401.5 | 1.05× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,415.0 | 6,124.5 | 1.05× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 15,259.8 | 14,559.8 | 1.05× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 9,470.2 | 9,028.2 | 1.05× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,560.0 | 22,459.8 | 1.05× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 34,966.7 | 33,333.3 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,932.3 | 69,521.0 | 1.05× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 38,701.0 | 36,867.7 | 1.05× faster |
| arccos | 1,024 elements | 4,328.1 | 4,122.7 | 1.05× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,792.2 | 7,420.2 | 1.05× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 26,759.8 | 25,479.8 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,424.9 | 15,634.9 | 1.05× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,808.6 | 7,430.6 | 1.05× faster |
| expm1 | 1,024 elements | 3,861.5 | 3,674.0 | 1.05× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 11,666.7 | 11,099.8 | 1.05× faster |
| Contour: add row in-place | 40 × 2, float64 | 554.0 | 527.0 | 1.05× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 34,367.7 | 32,667.3 | 1.05× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 26,659.8 | 25,339.8 | 1.05× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,376.2 | 7,960.5 | 1.05× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 23,499.7 | 22,333.3 | 1.05× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,600.0 | 18,619.8 | 1.05× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 45,634.3 | 43,334.3 | 1.05× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,870.2 | 7,472.2 | 1.05× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,560.0 | 17,619.8 | 1.05× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 16,366.7 | 15,533.3 | 1.05× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 19,979.8 | 18,959.8 | 1.05× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,799.8 | 15,939.8 | 1.05× faster |
| log10 | 1,024 elements | 5,366.2 | 5,090.5 | 1.05× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 38,867.7 | 36,867.3 | 1.05× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,667.7 | 39,501.0 | 1.05× faster |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 66,069.5 | 62,627.4 | 1.05× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 34,467.3 | 32,667.7 | 1.06× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 447.8 | 424.3 | 1.06× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,653.4 | 6,303.2 | 1.06× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 34,534.0 | 32,701.0 | 1.06× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,362.2 | 8,856.2 | 1.06× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 23,233.7 | 21,967.0 | 1.06× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,758.2 | 7,334.2 | 1.06× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,967.3 | 36,834.0 | 1.06× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 63,911.5 | 60,391.4 | 1.06× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 8,278.2 | 7,822.2 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 211.9 | 200.1 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 11,900.0 | 1.06× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,031,313.6 | 973,934.0 | 1.06× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,870.2 | 9,320.2 | 1.06× faster |
| Array method: tobytes | 3 elements | 95.7 | 90.3 | 1.06× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,867.1 | 7,421.0 | 1.06× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 16,139.8 | 15,219.8 | 1.06× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,022.4 | 6,618.4 | 1.06× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 19,939.8 | 18,779.8 | 1.06× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,682.4 | 2,525.8 | 1.06× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 39,267.3 | 36,967.7 | 1.06× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 436.7 | 410.9 | 1.06× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,356.2 | 8,802.2 | 1.06× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,896.2 | 7,424.2 | 1.06× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,396.2 | 8,834.2 | 1.06× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 25,239.8 | 23,719.8 | 1.06× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 8,306.2 | 7,802.2 | 1.06× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 24,600.7 | 23,100.7 | 1.06× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,382.2 | 8,808.2 | 1.07× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,358.2 | 8,784.2 | 1.07× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,479.8 | 17,339.8 | 1.07× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 70,587.7 | 66,221.5 | 1.07× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,359.8 | 15,340.0 | 1.07× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,904.2 | 7,410.2 | 1.07× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 39,799.7 | 37,300.0 | 1.07× faster |
| arctan | 1,024 elements | 3,654.0 | 3,423.0 | 1.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,900.0 | 1.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,900.0 | 1.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,900.0 | 1.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,900.0 | 1.07× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,586.6 | 8,965.1 | 1.07× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 20,259.8 | 18,939.8 | 1.07× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,792.0 | 2,608.0 | 1.07× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,100.7 | 6,632.6 | 1.07× faster |
| Contour: add row in-place | 47 × 2, float64 | 568.5 | 530.5 | 1.07× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,500.0 | 17,259.8 | 1.07× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 27,139.8 | 25,319.8 | 1.07× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 830.5 | 774.7 | 1.07× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,839.8 | 13,840.0 | 1.07× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,267.6 | 3,047.3 | 1.07× faster |
| Contour: add row in-place | 48 × 2, float64 | 572.5 | 533.5 | 1.07× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 9,476.2 | 8,822.2 | 1.07× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 17,020.0 | 15,839.8 | 1.07× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,820.0 | 14,719.8 | 1.07× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 16,940.0 | 15,760.0 | 1.07× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,000.0 | 15,799.8 | 1.08× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,599.9 | 4,275.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 11,881.3 | 11,028.8 | 1.08× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 14,999.8 | 13,899.8 | 1.08× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,059.8 | 14,880.0 | 1.08× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 15,680.0 | 14,519.8 | 1.08× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,387.4 | 4,062.4 | 1.08× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 438.5 | 406.0 | 1.08× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 24,967.3 | 23,100.7 | 1.08× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 43,501.0 | 40,234.3 | 1.08× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,634.3 | 1,511.1 | 1.08× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,920.0 | 14,720.0 | 1.08× faster |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 70,727.7 | 65,385.5 | 1.08× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,299.8 | 15,060.0 | 1.08× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 4,527.4 | 4,182.0 | 1.08× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 7,940.2 | 7,334.2 | 1.08× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,719.8 | 15,440.0 | 1.08× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 68,859.6 | 63,585.6 | 1.08× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 65,475.5 | 60,421.4 | 1.08× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 867,114.8 | 800,155.2 | 1.08× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 15,000.0 | 13,840.0 | 1.08× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 28,419.8 | 26,179.8 | 1.09× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,128.0 | 7,486.5 | 1.09× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,158.3 | 2,908.3 | 1.09× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,935.7 | 1,782.5 | 1.09× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,419.8 | 17,880.0 | 1.09× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,925.0 | 6,375.0 | 1.09× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,949.5 | 1,794.5 | 1.09× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 5,800.1 | 5,337.6 | 1.09× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,539.8 | 15,220.0 | 1.09× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,759.8 | 15,420.0 | 1.09× faster |
| sin out **Below 2.0×** | 512 elements | 2,250.0 | 2,070.1 | 1.09× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 19,459.8 | 17,879.8 | 1.09× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,139.8 | 15,739.8 | 1.09× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 4,545.5 | 4,172.8 | 1.09× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,676.5 | 6,111.5 | 1.09× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 15,679.8 | 14,339.8 | 1.09× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 31,766.3 | 29,033.0 | 1.09× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 417.0 | 381.0 | 1.09× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 11,666.5 | 10,633.3 | 1.10× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,832.0 | 1,669.7 | 1.10× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 11,666.7 | 10,633.3 | 1.10× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 25,839.8 | 23,539.8 | 1.10× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 31,833.3 | 28,999.7 | 1.10× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 24,267.3 | 22,100.7 | 1.10× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 172,544.2 | 157,123.8 | 1.10× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 5,575.0 | 5,075.0 | 1.10× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 12,316.5 | 11,200.0 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 4,591.0 | 4,172.8 | 1.10× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,779.8 | 16,160.0 | 1.10× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 12,675.5 | 11,520.6 | 1.10× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,916.7 | 1,741.7 | 1.10× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 5,737.6 | 5,212.6 | 1.10× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 16,380.0 | 14,880.0 | 1.10× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 14,600.0 | 13,260.0 | 1.10× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,959.0 | 1,776.2 | 1.10× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 439.0 | 398.0 | 1.10× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 5,850.1 | 5,300.1 | 1.10× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 24,100.7 | 21,834.0 | 1.10× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 419.0 | 379.5 | 1.10× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,360.0 | 14,800.0 | 1.11× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,797.0 | 2,529.5 | 1.11× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,639.8 | 14,120.0 | 1.11× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,341.7 | 3,008.3 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 112.5 | 101.3 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,560.0 | 14,000.0 | 1.11× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 11,683.3 | 10,500.0 | 1.11× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 11,683.3 | 10,500.0 | 1.11× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 12,299.8 | 11,050.0 | 1.11× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 16,439.8 | 14,759.8 | 1.11× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 244,840.9 | 219,391.9 | 1.12× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,738.9 | 8,713.9 | 1.12× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,357.9 | 3,002.6 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,831.0 | 64,218.0 | 1.12× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,201.0 | 39,500.7 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 112.5 | 100.5 | 1.12× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 990,592.8 | 884,593.6 | 1.12× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 428.0 | 382.0 | 1.12× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 99,502.3 | 88,802.0 | 1.12× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,560.0 | 12,100.0 | 1.12× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,640.0 | 13,040.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,228.2 | 1,093.8 | 1.12× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 5,812.6 | 5,175.1 | 1.12× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 428.0 | 381.0 | 1.12× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 3,958.5 | 3,522.0 | 1.12× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.5 | 1.12× faster |
| Contour: minimum identical | 16,384 elements | 3,833.3 | 3,408.3 | 1.12× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Contour: minimum identical | 10,000 elements | 2,380.0 | 2,110.0 | 1.13× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 173,759.0 | 153,939.0 | 1.13× faster |
| take | 1,024 elements | 1,472.8 | 1,304.7 | 1.13× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,854.5 | 2,528.5 | 1.13× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 47,799.7 | 42,333.3 | 1.13× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 5,199.5 | 4,600.0 | 1.13× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,105.0 | 15,111.4 | 1.13× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,381.7 | 8,285.7 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 241.0 | 212.5 | 1.13× faster |
| Array method: transpose | 1,024 elements | 192.3 | 169.5 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,280.0 | 50,483.0 | 1.13× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 14,249.8 | 12,550.0 | 1.14× faster |
| integer mod | 1,024 elements, int64 | 1,716.1 | 1,511.3 | 1.14× faster |
| Array method: transpose | 3 elements | 201.0 | 177.0 | 1.14× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 14,166.7 | 12,466.5 | 1.14× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,794.6 | 2,453.1 | 1.14× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 92,568.7 | 81,235.0 | 1.14× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,866.3 | 39,366.3 | 1.14× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 250,031.1 | 219,157.8 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 47,799.6 | 41,759.8 | 1.14× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 899,714.4 | 785,535.0 | 1.15× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 15,466.7 | 13,500.0 | 1.15× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 343.7 | 299.5 | 1.15× faster |
| integer remainder | 1,024 elements, int64 | 1,628.8 | 1,415.3 | 1.15× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 229,103.9 | 198,975.6 | 1.15× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 92,099.3 | 79,899.3 | 1.15× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,029.3 | 1,757.8 | 1.15× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,726.5 | 1,494.0 | 1.16× faster |
| power | 1,024 elements | 6,821.3 | 5,900.1 | 1.16× faster |
| Arguments: unique equal nan | 512 elements | 6,960.0 | 6,015.0 | 1.16× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 9,750.1 | 8,425.3 | 1.16× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 3,947.3 | 3,406.2 | 1.16× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,500.0 | 11,639.8 | 1.16× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 4,833.3 | 4,166.7 | 1.16× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 98,999.3 | 85,299.7 | 1.16× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 236,082.8 | 203,351.8 | 1.16× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,183.2 | 8,757.9 | 1.16× faster |
| Output reuse: argmax **Below 2.0×** | 512 × 3, float64 | 2,065.2 | 1,775.5 | 1.16× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,308.3 | 2,840.5 | 1.16× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,700.3 | 8,325.1 | 1.17× faster |
| Contour: minimum identical | 2,048 elements | 552.6 | 474.2 | 1.17× faster |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 15,212.3 | 13,054.8 | 1.17× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,158.3 | 2,708.3 | 1.17× faster |
| bincount | 1,024 elements | 1,323.0 | 1,134.2 | 1.17× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 4,900.0 | 4,200.0 | 1.17× faster |
| Arguments: bincount weights | 512 elements | 945.0 | 810.0 | 1.17× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,316.6 | 2,841.7 | 1.17× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 12,875.0 | 11,027.5 | 1.17× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,838.0 | 1,572.0 | 1.17× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 102,602.3 | 87,668.7 | 1.17× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 38,633.3 | 33,000.0 | 1.17× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,275.3 | 8,775.2 | 1.17× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 97,966.0 | 83,566.3 | 1.17× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 356.0 | 303.0 | 1.17× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 13,540.0 | 11,520.0 | 1.18× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 234,130.9 | 199,065.4 | 1.18× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 236,464.3 | 201,041.1 | 1.18× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 402.5 | 341.7 | 1.18× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 9,762.8 | 8,287.7 | 1.18× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,841.8 | 22,742.3 | 1.18× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 13,699.8 | 11,599.8 | 1.18× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,019.5 | 3,400.8 | 1.18× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 341.0 | 288.5 | 1.18× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 336.7 | 284.7 | 1.18× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,300.2 | 7,862.6 | 1.18× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,534.0 | 35,100.7 | 1.18× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 18,560.4 | 15,680.4 | 1.18× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 376.7 | 318.0 | 1.18× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,996.7 | 1,683.7 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.5 | 8,850.0 | 1.19× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 339.8 | 286.3 | 1.19× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,387.7 | 7,900.1 | 1.19× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 400.0 | 336.5 | 1.19× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 98,069.0 | 82,468.7 | 1.19× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 13,926.0 | 11,709.5 | 1.19× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 342.0 | 287.5 | 1.19× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 404.0 | 339.5 | 1.19× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 99,132.7 | 83,299.7 | 1.19× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 190.6 | 160.2 | 1.19× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,362.8 | 7,862.6 | 1.19× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 38,901.0 | 32,667.3 | 1.19× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 341.0 | 286.3 | 1.19× faster |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 15,113.0 | 12,685.3 | 1.19× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 256,119.5 | 214,971.5 | 1.19× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,385.4 | 1,162.5 | 1.19× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 9,387.8 | 7,875.3 | 1.19× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,099.7 | 32,799.7 | 1.19× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 8,987.6 | 7,537.6 | 1.19× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,912.8 | 8,312.7 | 1.19× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 8,512.8 | 7,137.6 | 1.19× faster |
| Contour: isfinite all | 4,096 elements | 1,079.1 | 904.1 | 1.19× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 8,512.7 | 7,125.3 | 1.19× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 8,962.6 | 7,500.1 | 1.19× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 341.8 | 285.8 | 1.20× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,900.3 | 8,275.2 | 1.20× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,350.1 | 7,812.6 | 1.20× faster |
| Arguments: bincount minlength | 512 elements | 850.0 | 710.0 | 1.20× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 11,787.3 | 9,843.1 | 1.20× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 406.5 | 339.2 | 1.20× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 10,700.0 | 8,925.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.5 | 118.8 | 1.20× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 345.5 | 287.8 | 1.20× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 4,563.7 | 3,800.1 | 1.20× faster |
| fmax | 1,024 elements | 487.5 | 405.8 | 1.20× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,375.2 | 7,800.1 | 1.20× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 11,144.3 | 9,268.1 | 1.20× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 11,327.1 | 9,415.7 | 1.20× faster |
| Array method: reshape | 1,024 elements | 167.4 | 139.1 | 1.20× faster |
| pow | 1,024 elements | 7,105.5 | 5,902.2 | 1.20× faster |
| Array protocol: reversed | 3 int64 elements | 269.2 | 223.6 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 184.4 | 153.1 | 1.20× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 346.5 | 287.8 | 1.20× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 42,634.3 | 35,401.0 | 1.20× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,557.5 | 4,608.0 | 1.21× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 182.8 | 151.6 | 1.21× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 406.5 | 337.0 | 1.21× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 753.0 | 624.0 | 1.21× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,947.7 | 8,241.7 | 1.21× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 186.7 | 154.7 | 1.21× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 47,733.0 | 39,533.3 | 1.21× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 341.7 | 283.0 | 1.21× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 8,500.2 | 7,037.6 | 1.21× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 752.5 | 623.0 | 1.21× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 8,975.1 | 7,425.3 | 1.21× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 205.5 | 170.0 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,850.5 | 1.21× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 408.2 | 337.5 | 1.21× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 10,600.0 | 8,749.9 | 1.21× faster |
| Arguments: identity dtype | 512 × 512, int64 | 20,199.9 | 16,654.9 | 1.21× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 343.7 | 283.2 | 1.21× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,113.0 | 1,741.0 | 1.21× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 340.0 | 280.0 | 1.21× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,892.0 | 1,558.0 | 1.21× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,012.8 | 7,412.6 | 1.22× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 352.0 | 289.3 | 1.22× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,719.8 | 14,560.0 | 1.22× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 14,199.8 | 11,666.7 | 1.22× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 6,554.7 | 5,382.0 | 1.22× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,896.0 | 1,556.0 | 1.22× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,562.9 | 7,022.9 | 1.22× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 14,166.5 | 11,616.7 | 1.22× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,898.0 | 1,556.0 | 1.22× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 412.0 | 337.5 | 1.22× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,153.0 | 1,763.0 | 1.22× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,222.2 | 6,732.1 | 1.22× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 6,554.6 | 5,363.8 | 1.22× faster |
| in-place power | 3 elements | 550.0 | 450.0 | 1.22× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 6,591.0 | 5,391.1 | 1.22× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 15,500.0 | 12,666.7 | 1.22× faster |
| log2 | 1,024 elements | 3,637.0 | 2,972.0 | 1.22× faster |
| linalg.det | 32 × 32 | 6,310.9 | 5,151.2 | 1.23× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 6,591.1 | 5,372.8 | 1.23× faster |
| unique | 1,024 elements | 8,193.8 | 6,677.9 | 1.23× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 767.0 | 625.0 | 1.23× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 1,900.0 | 1,548.0 | 1.23× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 4,609.2 | 3,754.6 | 1.23× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,381.8 | 2,754.5 | 1.23× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 6,736.8 | 5,484.5 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 61,068.0 | 49,601.0 | 1.23× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 370.0 | 300.5 | 1.23× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 6,618.4 | 5,372.8 | 1.23× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 351.7 | 285.0 | 1.23× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 6,609.3 | 5,354.6 | 1.23× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 189.1 | 153.1 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.5 | 8,500.0 | 1.24× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 393.2 | 318.2 | 1.24× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,590.8 | 2,900.0 | 1.24× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 7,463.8 | 6,027.4 | 1.24× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,002.0 | 3,230.5 | 1.24× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 58,066.3 | 46,866.7 | 1.24× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 759.0 | 612.5 | 1.24× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,570.0 | 5,300.3 | 1.24× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,866.8 | 3,117.3 | 1.24× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,118.4 | 5,736.5 | 1.24× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,476.4 | 8,436.7 | 1.24× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 458,052.4 | 368,821.2 | 1.24× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,255.0 | 3,425.5 | 1.24× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 781.0 | 628.5 | 1.24× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 43,334.3 | 34,834.0 | 1.24× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,127.5 | 5,727.4 | 1.24× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,118.4 | 5,718.3 | 1.24× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 8,687.8 | 6,975.1 | 1.25× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,240.8 | 5,805.6 | 1.25× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,227.5 | 5,791.1 | 1.25× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 757.0 | 606.5 | 1.25× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,089.1 | 5,679.5 | 1.25× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,284.4 | 8,237.4 | 1.25× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,001.5 | 5,605.7 | 1.25× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 747.7 | 597.3 | 1.25× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 7,500.2 | 5,982.0 | 1.25× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 6,387.6 | 5,087.6 | 1.26× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 44,668.0 | 35,567.3 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,805.0 | 1,437.3 | 1.26× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 60,368.0 | 48,067.7 | 1.26× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 1,470.0 | 1,170.0 | 1.26× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 676.0 | 538.0 | 1.26× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,511.8 | 2,794.8 | 1.26× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,876.5 | 3,084.3 | 1.26× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,916.5 | 3,113.7 | 1.26× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 57,233.0 | 45,499.7 | 1.26× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 5,600.0 | 4,450.0 | 1.26× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 466,642.7 | 370,798.9 | 1.26× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,500.5 | 1.26× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 450,006.6 | 356,560.1 | 1.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,330.5 | 1,053.7 | 1.26× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 11,418.9 | 9,038.0 | 1.26× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,323.2 | 4,209.7 | 1.26× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,200.1 | 5,691.0 | 1.27× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,350.0 | 1.27× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 6,187.7 | 4,887.5 | 1.27× faster |
| Arguments: ravel multi index modes | 8 elements | 708.0 | 559.0 | 1.27× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,509.3 | 5,927.5 | 1.27× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,163.7 | 5,654.6 | 1.27× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,660.6 | 2,889.1 | 1.27× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 288,033.7 | 227,039.6 | 1.27× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,163.8 | 5,645.5 | 1.27× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,157.9 | 5,638.5 | 1.27× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,872.3 | 5,412.8 | 1.27× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,209.3 | 5,672.8 | 1.27× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,135.3 | 3,252.0 | 1.27× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 51,567.7 | 40,534.3 | 1.27× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 6,587.6 | 5,175.1 | 1.27× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,398.0 | 1,098.0 | 1.27× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,536.5 | 5,918.3 | 1.27× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 363.0 | 285.0 | 1.27× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 51,968.0 | 40,801.0 | 1.27× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,168.2 | 5,625.6 | 1.27× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 14,326.3 | 11,237.8 | 1.27× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,227.8 | 5,668.8 | 1.28× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 114,663.2 | 89,923.4 | 1.28× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 49,777.5 | 38,964.0 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,387.4 | 1,085.6 | 1.28× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 51,601.0 | 40,334.3 | 1.28× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 6,450.0 | 5,041.6 | 1.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,347.0 | 1,052.0 | 1.28× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,406.0 | 1,098.0 | 1.28× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,414.0 | 1,104.0 | 1.28× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 52,234.7 | 40,767.7 | 1.28× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,814.3 | 2,190.4 | 1.28× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 725.0 | 564.0 | 1.29× faster |
| log | 1,024 elements | 3,694.0 | 2,873.5 | 1.29× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 6,685.7 | 5,200.0 | 1.29× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 399.0 | 310.2 | 1.29× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 10,562.5 | 8,200.0 | 1.29× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,402.0 | 1,088.0 | 1.29× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 460.2 | 357.0 | 1.29× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 6,591.0 | 5,109.2 | 1.29× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,550.2 | 5,075.1 | 1.29× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 750.4 | 581.3 | 1.29× faster |
| isclose | 128 × 128, strided int64, broadcast column | 48,553.8 | 37,576.5 | 1.29× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,187.6 | 4,787.6 | 1.29× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,550.2 | 5,062.6 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 850.0 | 1.29× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 10,087.5 | 7,787.5 | 1.30× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 4,375.0 | 3,375.1 | 1.30× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 6,636.5 | 5,118.3 | 1.30× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,614.7 | 3,553.5 | 1.30× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 741.2 | 570.7 | 1.30× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 196.9 | 151.6 | 1.30× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,350.0 | 5,655.0 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,409.1 | 5,694.1 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 130.0 | 99.5 | 1.31× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,833.3 | 2,933.3 | 1.31× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 340.0 | 260.0 | 1.31× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 4,672.8 | 3,572.7 | 1.31× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,636.5 | 5,063.7 | 1.31× faster |
| zeros | 1,024 elements | 205.1 | 156.4 | 1.31× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 4,663.7 | 3,554.6 | 1.31× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 6,783.2 | 5,166.6 | 1.31× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 542,966.6 | 413,259.8 | 1.31× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 787.1 | 598.8 | 1.31× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 2,510.0 | 1,905.0 | 1.32× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 11,237.2 | 8,515.7 | 1.32× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 317.8 | 240.5 | 1.32× faster |
| Arguments: take clip | 512 × 3, float64 | 1,865.0 | 1,410.0 | 1.32× faster |
| isfinite | 1,024 elements | 387.7 | 293.0 | 1.32× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,003.2 | 756.3 | 1.33× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 16,499.7 | 12,433.3 | 1.33× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,700.1 | 5,045.5 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,825.4 | 1,374.2 | 1.33× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 350.7 | 264.0 | 1.33× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 337.5 | 253.7 | 1.33× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 495,710.5 | 372,485.9 | 1.33× faster |
| square | 1,024 elements | 426.2 | 320.2 | 1.33× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,926.2 | 6,701.1 | 1.33× faster |
| squared length | 16,384 values, packed bool | 859.3 | 645.0 | 1.33× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 4,400.0 | 3,300.1 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Arguments: interp boundaries | 512 elements | 1,960.0 | 1,470.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 9,900.3 | 7,425.1 | 1.33× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,938.9 | 6,702.4 | 1.33× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 11,150.8 | 8,357.4 | 1.33× faster |
| radians | 3 elements | 213.8 | 160.2 | 1.34× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 827.7 | 619.9 | 1.34× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 332.8 | 249.2 | 1.34× faster |
| Array method: ravel | 1,024 elements | 115.2 | 86.1 | 1.34× faster |
| Array method: ravel | 3 elements | 121.4 | 90.7 | 1.34× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 352.2 | 263.0 | 1.34× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 332,557.6 | 248,238.4 | 1.34× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 841.5 | 628.0 | 1.34× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,839.9 | 2,862.5 | 1.34× faster |
| deg2rad | 3 elements | 213.0 | 158.7 | 1.34× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 315.6 | 235.1 | 1.34× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,250.8 | 930.8 | 1.34× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,912.8 | 7,375.1 | 1.34× faster |
| exp | 1,024 elements | 3,244.5 | 2,412.2 | 1.35× faster |
| determinant | 32 × 32 | 6,542.0 | 4,861.7 | 1.35× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,387.7 | 6,975.1 | 1.35× faster |
| Arguments: empty dtype | 8 × 3, int64 | 203.0 | 150.5 | 1.35× faster |
| degrees | 3 elements | 215.5 | 159.7 | 1.35× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 424,050.0 | 314,207.2 | 1.35× faster |
| rad2deg | 3 elements | 215.9 | 159.9 | 1.35× faster |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 7,461.2 | 5,526.9 | 1.35× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 445,350.2 | 329,667.6 | 1.35× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 684.8 | 506.6 | 1.35× faster |
| integer multiply | 1,024 elements, int64 | 603.0 | 446.0 | 1.35× faster |
| floor | 1,024 elements | 363.0 | 268.3 | 1.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 494,257.4 | 365,098.3 | 1.35× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,459.5 | 1,077.2 | 1.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 499,288.1 | 368,415.7 | 1.36× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 590.0 | 1.36× faster |
| sqrt | 1,024 elements | 578.0 | 426.2 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,000.0 | 1.36× faster |
| count nonzero | 16,384 values, packed bool | 819.5 | 603.8 | 1.36× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 208.5 | 153.5 | 1.36× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 324.5 | 238.7 | 1.36× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 293.7 | 215.8 | 1.36× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 676.6 | 496.9 | 1.36× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,180.3 | 866.8 | 1.36× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 67,001.6 | 49,181.0 | 1.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,655.5 | 1,214.1 | 1.36× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 310.0 | 227.3 | 1.36× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,235.0 | 905.0 | 1.36× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 308.3 | 225.7 | 1.37× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 500,229.5 | 366,014.6 | 1.37× faster |
| integer negative | 1,024 elements, int64 | 364.2 | 266.3 | 1.37× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 6,685.7 | 4,871.4 | 1.37× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 7,363.2 | 5,361.6 | 1.37× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 521.0 | 379.0 | 1.37× faster |
| absolute | 1,024 elements | 371.5 | 270.2 | 1.37× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.37× faster |
| in-place true divide | 1,024 elements | 1,100.0 | 800.0 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| Array method: reshape | 3 elements | 168.0 | 122.0 | 1.38× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,100.2 | 5,881.1 | 1.38× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 417.0 | 302.5 | 1.38× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 9,582.1 | 6,945.6 | 1.38× faster |
| Array method: min | 1,024 elements | 469.4 | 340.1 | 1.38× faster |
| Array method: max | 1,024 elements | 469.1 | 339.8 | 1.38× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 9,837.7 | 7,125.1 | 1.38× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 332.5 | 240.8 | 1.38× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 315.0 | 228.0 | 1.38× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 346.5 | 250.7 | 1.38× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 9,573.0 | 6,927.5 | 1.38× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 332.5 | 240.5 | 1.38× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 115,369.2 | 83,439.4 | 1.38× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 12,233.0 | 8,837.6 | 1.38× faster |
| abs | 1,024 elements | 370.6 | 267.7 | 1.38× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,300.0 | 1.38× faster |
| negative | 1,024 elements | 369.0 | 266.4 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,900.4 | 1,371.9 | 1.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,979.3 | 1,428.1 | 1.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,648.8 | 1,187.9 | 1.39× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 414.0 | 298.0 | 1.39× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,776.4 | 5,590.5 | 1.39× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,636.5 | 3,327.4 | 1.39× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 318.0 | 228.0 | 1.39× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,119.0 | 1,519.0 | 1.39× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 248,274.4 | 177,856.2 | 1.40× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 414.5 | 296.5 | 1.40× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,172.9 | 5,127.4 | 1.40× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,841.7 | 2,745.8 | 1.40× faster |
| Output reuse: take **Below 2.0×** | 512 × 3, float64 | 1,999.0 | 1,427.7 | 1.40× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,114.3 | 1,509.5 | 1.40× faster |
| ceil | 1,024 elements | 378.8 | 270.5 | 1.40× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 14,769.5 | 10,538.5 | 1.40× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,609.3 | 6,854.6 | 1.40× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 423.5 | 302.0 | 1.40× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 416.5 | 297.0 | 1.40× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 437.0 | 311.5 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,668.7 | 1,187.9 | 1.40× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,191.1 | 5,118.3 | 1.40× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,222.9 | 1,581.2 | 1.41× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 415.0 | 295.0 | 1.41× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 418.0 | 297.0 | 1.41× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 405.0 | 1.41× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 339,977.6 | 241,518.2 | 1.41× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,663.8 | 6,863.8 | 1.41× faster |
| concatenate | 3 elements | 386.0 | 274.0 | 1.41× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 416.5 | 295.5 | 1.41× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 425.0 | 301.5 | 1.41× faster |
| hypot | 1,024 elements | 4,436.0 | 3,145.9 | 1.41× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 343.8 | 243.8 | 1.41× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 342.0 | 242.5 | 1.41× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 346.1 | 245.3 | 1.41× faster |
| where | 1,024 elements | 1,061.2 | 752.0 | 1.41× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 868.0 | 615.0 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,800.0 | 3,400.0 | 1.41× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,690.0 | 1,195.0 | 1.41× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 877.5 | 620.0 | 1.42× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 442.5 | 312.5 | 1.42× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 6,433.3 | 4,541.6 | 1.42× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 4,663.7 | 3,290.9 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,797.2 | 1,973.8 | 1.42× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 222.3 | 156.8 | 1.42× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 587.9 | 414.1 | 1.42× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 6,783.3 | 4,775.0 | 1.42× faster |
| rint | 1,024 elements | 442.0 | 310.5 | 1.42× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 322.2 | 226.2 | 1.42× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 44,133.0 | 30,966.7 | 1.43× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 4,799.7 | 3,366.7 | 1.43× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 426.0 | 298.5 | 1.43× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 310,638.0 | 217,518.6 | 1.43× faster |
| empty | 1,024 elements | 149.1 | 104.4 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 391.5 | 274.0 | 1.43× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,196.9 | 2,937.1 | 1.43× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 398.3 | 278.3 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 476.0 | 332.0 | 1.43× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,236.5 | 5,045.6 | 1.43× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,236.5 | 5,045.6 | 1.43× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 308.0 | 214.7 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,829.3 | 1,972.6 | 1.43× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 426.0 | 297.0 | 1.43× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,681.9 | 3,263.7 | 1.43× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,890.4 | 2,014.3 | 1.43× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 44,166.3 | 30,766.3 | 1.44× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 44,166.7 | 30,766.3 | 1.44× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 51,401.3 | 35,800.7 | 1.44× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,962.5 | 1,366.6 | 1.44× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 44,133.0 | 30,699.7 | 1.44× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 427.0 | 297.0 | 1.44× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 429.5 | 298.5 | 1.44× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,245.9 | 2,950.1 | 1.44× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,979.2 | 1,375.0 | 1.44× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 3,600.0 | 2,500.1 | 1.44× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 8,954.8 | 6,218.4 | 1.44× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,279.3 | 2,970.9 | 1.44× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,262.6 | 2,958.4 | 1.44× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 452.5 | 314.0 | 1.44× faster |
| Array method: astype | 1,024 elements | 455.8 | 316.3 | 1.44× faster |
| minimum | 1,024 elements | 435.5 | 302.1 | 1.44× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 429.0 | 297.5 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 468.5 | 324.5 | 1.44× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,299.5 | 900.0 | 1.44× faster |
| pow | 3 elements | 269.6 | 186.5 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,688.7 | 1,168.3 | 1.45× faster |
| maximum | 1,024 elements | 436.9 | 301.7 | 1.45× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 350.0 | 241.4 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 479.2 | 330.5 | 1.45× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,214.6 | 1,527.1 | 1.45× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,871.1 | 4,046.0 | 1.45× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,627.5 | 5,254.6 | 1.45× faster |
| nvarray | 1,024 elements | 206.9 | 142.5 | 1.45× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,308.4 | 2,966.8 | 1.45× faster |
| where(condition): 1d | 8 elements | 305.1 | 210.0 | 1.45× faster |
| power | 3 elements | 257.9 | 177.4 | 1.45× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 455.0 | 313.0 | 1.45× faster |
| random.seed | seed value | 1,391.3 | 957.0 | 1.45× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 456.0 | 313.5 | 1.45× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 915.5 | 629.0 | 1.46× faster |
| integer operator.negative | 1,024 elements, int64 | 379.3 | 260.5 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,972.3 | 1,354.3 | 1.46× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,727.5 | 3,245.5 | 1.46× faster |
| Output reuse: logical or **Below 2.0×** | 15 × 9, float64, column-major input and output | 396.3 | 271.8 | 1.46× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 431.0 | 295.5 | 1.46× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,254.2 | 2,916.8 | 1.46× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 435.5 | 298.5 | 1.46× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,921.5 | 1,316.9 | 1.46× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,627.5 | 5,227.4 | 1.46× faster |
| isinf | 1,024 elements | 397.0 | 272.0 | 1.46× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 1,898.4 | 1,300.0 | 1.46× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,200.0 | 1,506.2 | 1.46× faster |
| Contour: same column | 10,000 × 2, float64 | 190.0 | 130.0 | 1.46× faster |
| arange: bool | 1 elements | 201.0 | 137.5 | 1.46× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,870.8 | 4,012.5 | 1.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 502.2 | 343.2 | 1.46× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,009.3 | 6,154.7 | 1.46× faster |
| arange: integer step float dtype | 576 elements | 511.7 | 349.5 | 1.46× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 437.0 | 298.0 | 1.47× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,009.4 | 6,136.5 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,731.2 | 1,178.9 | 1.47× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 320.0 | 1.47× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 298.2 | 203.0 | 1.47× faster |
| subtract | 1,024 elements | 423.4 | 288.2 | 1.47× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,329.3 | 2,945.9 | 1.47× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 439.0 | 298.5 | 1.47× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,425.1 | 3,008.4 | 1.47× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,262.6 | 2,895.9 | 1.47× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,312.6 | 2,929.2 | 1.47× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,441.7 | 3,016.7 | 1.47× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 23,060.4 | 15,660.4 | 1.47× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 869.0 | 590.0 | 1.47× faster |
| Arguments: empty dtype | 512 × 3, int64 | 280.0 | 190.0 | 1.47× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,210.4 | 1,497.9 | 1.48× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 569.5 | 385.9 | 1.48× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,636.5 | 5,172.8 | 1.48× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 343.7 | 232.8 | 1.48× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,654.7 | 5,181.9 | 1.48× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 9,173.0 | 6,209.2 | 1.48× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 19,466.7 | 13,166.7 | 1.48× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,454.2 | 3,012.5 | 1.48× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 2,895.9 | 1,958.4 | 1.48× faster |
| Output reuse: radians **Below 2.0×** | 8 × 3, float64 | 217.7 | 147.3 | 1.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 470.2 | 318.0 | 1.48× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 19,433.0 | 13,133.3 | 1.48× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 19,533.3 | 13,200.0 | 1.48× faster |
| Contour: same column | 1,000 × 2, float64 | 166.5 | 112.5 | 1.48× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 297.2 | 200.8 | 1.48× faster |
| trunc | 1,024 elements | 429.2 | 289.2 | 1.48× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 401.5 | 270.5 | 1.48× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,487.6 | 3,016.7 | 1.49× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 406.8 | 273.2 | 1.49× faster |
| integer pow | 3 elements, int64 | 239.1 | 160.6 | 1.49× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 2,904.3 | 1,950.0 | 1.49× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 2,912.5 | 1,954.2 | 1.49× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 4,976.2 | 3,338.7 | 1.49× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,252.1 | 1,510.4 | 1.49× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 20,733.3 | 13,900.0 | 1.49× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 389.7 | 261.2 | 1.49× faster |
| integer power | 3 elements, int64 | 239.4 | 160.3 | 1.49× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,916.9 | 1,280.0 | 1.50× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 276.7 | 184.7 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 463.7 | 309.5 | 1.50× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 2,916.7 | 1,945.9 | 1.50× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 7,965.2 | 5,313.6 | 1.50× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 5,400.0 | 3,600.0 | 1.50× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 460.0 | 1.50× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| divmod | 1,024 elements | 5,242.2 | 3,485.8 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 476.0 | 316.5 | 1.50× faster |
| Output reuse: degrees **Below 2.0×** | 8 × 3, float64 | 220.5 | 146.5 | 1.51× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 417.0 | 277.0 | 1.51× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 415.5 | 276.0 | 1.51× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 476.5 | 316.5 | 1.51× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 416.5 | 276.5 | 1.51× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 416.0 | 276.0 | 1.51× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 291.2 | 193.0 | 1.51× faster |
| Output reuse: logical xor **Below 2.0×** | 15 × 9, float64, column-major input and output | 411.3 | 272.5 | 1.51× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 440.0 | 291.5 | 1.51× faster |
| unravel index | 1,024 elements | 1,925.3 | 1,274.7 | 1.51× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 417.0 | 276.0 | 1.51× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 407.3 | 269.5 | 1.51× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 509.7 | 337.2 | 1.51× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,208.3 | 1,460.4 | 1.51× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 417.5 | 276.0 | 1.51× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,885.7 | 1,904.7 | 1.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 497.5 | 328.2 | 1.52× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 411.5 | 271.5 | 1.52× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 424.5 | 280.0 | 1.52× faster |
| arange: bool | 2 elements | 208.5 | 137.5 | 1.52× faster |
| nvarray | 3 elements | 129.0 | 85.0 | 1.52× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 300.0 | 197.7 | 1.52× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 419.5 | 276.5 | 1.52× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 23,580.4 | 15,540.4 | 1.52× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 409.7 | 270.0 | 1.52× faster |
| float64 | scalar 1,024 | 129.0 | 85.0 | 1.52× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 399.0 | 262.7 | 1.52× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 412.0 | 271.3 | 1.52× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 6,872.7 | 4,518.1 | 1.52× faster |
| float64 | scalar 3 | 130.5 | 85.7 | 1.52× faster |
| concatenate | 1,024 elements | 723.0 | 475.0 | 1.52× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,654.6 | 2,400.0 | 1.52× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 426.0 | 279.5 | 1.52× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 426.0 | 279.5 | 1.52× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,570.0 | 1,030.0 | 1.52× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 426.5 | 279.5 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,844.9 | 1,209.0 | 1.53× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 403.2 | 264.2 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,825.0 | 1,195.3 | 1.53× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,061.3 | 1,350.0 | 1.53× faster |
| integer positive | 1,024 elements, int64 | 442.0 | 289.5 | 1.53× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 343.2 | 224.8 | 1.53× faster |
| Output reuse: equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 346.0 | 226.5 | 1.53× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,216.7 | 1,450.0 | 1.53× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,210.4 | 1,445.8 | 1.53× faster |
| Contour: same column | 40 × 2, float64 | 166.0 | 108.5 | 1.53× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,304.8 | 8,038.1 | 1.53× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,930.9 | 2,567.6 | 1.53× faster |
| Output reuse: greater **Below 2.0×** | 15 × 9, float64, column-major input and output | 353.3 | 230.5 | 1.53× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 6,509.0 | 4,245.5 | 1.53× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 6,899.9 | 4,500.0 | 1.53× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 430.0 | 280.0 | 1.54× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,305.7 | 849.7 | 1.54× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 6,527.3 | 4,245.4 | 1.54× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 6,000.0 | 3,900.0 | 1.54× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 425.5 | 276.5 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 2,814.3 | 1,828.6 | 1.54× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 413.7 | 268.5 | 1.54× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 431.0 | 279.5 | 1.54× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,916.9 | 1,243.1 | 1.54× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 391.0 | 253.5 | 1.54× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 270.7 | 175.5 | 1.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 505.7 | 327.7 | 1.54× faster |
| Arguments: bincount minlength | 8 elements | 319.5 | 207.0 | 1.54× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,900.0 | 1,230.8 | 1.54× faster |
| Output reuse: less **Below 2.0×** | 15 × 9, float64, column-major input and output | 366.8 | 237.5 | 1.54× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 455.0 | 294.5 | 1.54× faster |
| Output reuse: less equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 366.3 | 237.0 | 1.55× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 550.0 | 1.55× faster |
| empty | 3 elements | 131.6 | 85.1 | 1.55× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 341.7 | 221.0 | 1.55× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 457.0 | 295.5 | 1.55× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 740.5 | 478.0 | 1.55× faster |
| Array method: astype | 3 elements | 233.5 | 150.7 | 1.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| signbit | 1,024 elements | 373.2 | 240.7 | 1.55× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 395.7 | 255.2 | 1.55× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 866.5 | 558.5 | 1.55× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 434.5 | 280.0 | 1.55× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 5,900.0 | 3,800.0 | 1.55× faster |
| Output reuse: greater equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 344.8 | 222.0 | 1.55× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,654.9 | 9,427.5 | 1.55× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 366.8 | 235.7 | 1.56× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,673.0 | 9,418.4 | 1.56× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 431.0 | 276.5 | 1.56× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,852.4 | 2,471.4 | 1.56× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 344.8 | 221.0 | 1.56× faster |
| Output reuse: not equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 349.5 | 224.0 | 1.56× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 455.0 | 291.5 | 1.56× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 371.5 | 238.0 | 1.56× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,093.8 | 700.0 | 1.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 511.7 | 327.5 | 1.56× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 437.0 | 279.5 | 1.56× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 872.0 | 557.5 | 1.56× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,910.8 | 1,221.5 | 1.56× faster |
| integer minimum | 1,024 elements, int64 | 431.5 | 275.8 | 1.56× faster |
| invert | 1,024 elements | 437.7 | 279.5 | 1.57× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,383.3 | 881.3 | 1.57× faster |
| integer operator.multiply | 1,024 elements, int64 | 655.0 | 417.0 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 515.0 | 327.7 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 188,414.1 | 119,874.7 | 1.57× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 457.5 | 291.0 | 1.57× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 872.0 | 554.0 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 59,433.0 | 37,733.0 | 1.58× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 875.0 | 555.5 | 1.58× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,343.1 | 852.3 | 1.58× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 59,566.3 | 37,766.7 | 1.58× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,932.3 | 1,224.6 | 1.58× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 3,139.9 | 1,989.9 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 59,699.7 | 37,833.0 | 1.58× faster |
| allclose | 128 × 128, strided float64, broadcast column | 48,872.0 | 30,953.0 | 1.58× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 20,134.9 | 12,744.9 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 56,366.3 | 35,666.7 | 1.58× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 38,566.7 | 24,399.7 | 1.58× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 38,600.0 | 24,400.0 | 1.58× faster |
| column stack | 1,024 elements | 1,729.0 | 1,092.5 | 1.58× faster |
| add | 1,024 elements | 435.1 | 274.8 | 1.58× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,533.0 | 24,333.0 | 1.58× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 6,436.4 | 4,063.6 | 1.58× faster |
| square | 3 elements | 240.0 | 151.5 | 1.58× faster |
| zeros | 3 elements | 129.7 | 81.9 | 1.58× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,864.0 | 9,382.0 | 1.58× faster |
| sort | 64 × 64, bool, strided axis 0 | 25,310.3 | 15,967.5 | 1.59× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 3,541.7 | 2,233.3 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 399.8 | 252.1 | 1.59× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,766.7 | 24,433.3 | 1.59× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 188,949.0 | 118,967.1 | 1.59× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,873.1 | 9,363.8 | 1.59× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 6,790.8 | 4,272.7 | 1.59× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 6,445.5 | 4,054.5 | 1.59× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 505.5 | 317.8 | 1.59× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 187,201.2 | 117,670.9 | 1.59× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 446.5 | 280.5 | 1.59× faster |
| bincount | 3 elements | 271.7 | 170.5 | 1.59× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 190,600.1 | 119,457.9 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 59,699.7 | 37,399.7 | 1.60× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 740.3 | 463.5 | 1.60× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 6,854.5 | 4,290.8 | 1.60× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 353.8 | 221.3 | 1.60× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 192,187.3 | 120,126.6 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| sqrt out **Below 2.0×** | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| arange: integer step float dtype | 10,000 elements | 3,660.0 | 2,281.7 | 1.60× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,233.2 | 3,883.2 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 59,399.7 | 36,966.3 | 1.61× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 7,627.5 | 4,745.5 | 1.61× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,216.7 | 3,866.7 | 1.61× faster |
| integer operator.positive | 1,024 elements, int64 | 462.4 | 287.4 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 56,299.7 | 34,966.3 | 1.61× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 528.0 | 327.7 | 1.61× faster |
| bitwise invert | 1,024 elements | 433.2 | 268.9 | 1.61× faster |
| integer operator.power | 3 elements, int64 | 258.9 | 160.7 | 1.61× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 185,040.4 | 114,816.7 | 1.61× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 19,400.0 | 12,033.3 | 1.61× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,777.4 | 2,342.6 | 1.61× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 548.1 | 339.9 | 1.61× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 3,904.2 | 2,420.9 | 1.61× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 187,571.4 | 116,280.4 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 59,699.7 | 36,999.7 | 1.61× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 7,363.5 | 4,563.6 | 1.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 924.2 | 572.7 | 1.61× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 3,908.4 | 2,420.9 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,985.9 | 1,228.9 | 1.62× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,857.1 | 2,385.7 | 1.62× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 523.5 | 323.5 | 1.62× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 366.0 | 226.0 | 1.62× faster |
| isclose | 128 × 128, strided float64, broadcast column | 49,929.8 | 30,822.8 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 667.6 | 412.1 | 1.62× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 187,187.7 | 115,527.3 | 1.62× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 7,691.1 | 4,745.5 | 1.62× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 3,879.3 | 2,391.7 | 1.62× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 6,990.9 | 4,309.0 | 1.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 526.5 | 324.5 | 1.62× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 3,537.5 | 2,179.1 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 909.5 | 560.2 | 1.62× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,299.5 | 800.0 | 1.62× faster |
| arctan2 | 3 elements | 257.5 | 158.5 | 1.62× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 800.0 | 1.63× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,689.3 | 2,267.8 | 1.63× faster |
| Contour: isfinite all | 2,048 elements | 890.7 | 547.4 | 1.63× faster |
| integer maximum | 1,024 elements, int64 | 449.8 | 276.4 | 1.63× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 19,533.3 | 12,000.0 | 1.63× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 3,541.6 | 2,175.0 | 1.63× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 3,883.4 | 2,383.4 | 1.63× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,200.0 | 1,350.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,900.0 | 1.63× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,220.0 | 1,360.0 | 1.63× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 19,700.0 | 12,066.7 | 1.63× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 5,925.0 | 3,625.0 | 1.63× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 4,047.6 | 2,476.1 | 1.63× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,500.0 | 12,533.3 | 1.64× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 3,516.6 | 2,150.0 | 1.64× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 19,366.7 | 11,833.3 | 1.64× faster |
| bitwise not | 1,024 elements | 437.9 | 267.4 | 1.64× faster |
| integer abs | 1,024 elements, int64 | 441.6 | 269.7 | 1.64× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 20,699.7 | 12,633.3 | 1.64× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 3,929.3 | 2,395.9 | 1.64× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 19,633.3 | 11,966.7 | 1.64× faster |
| Output reuse: sign **Below 2.0×** | 512 × 3, float64 | 905.2 | 551.2 | 1.64× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 3,941.8 | 2,400.0 | 1.64× faster |
| true divide | 1,024 elements | 448.6 | 273.0 | 1.64× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 19,466.7 | 11,833.0 | 1.65× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,672.9 | 4,663.7 | 1.65× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 3,929.3 | 2,387.5 | 1.65× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 3,929.3 | 2,387.5 | 1.65× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 659.0 | 400.4 | 1.65× faster |
| integer less equal | 1,024 elements, int64 | 396.9 | 241.1 | 1.65× faster |
| bitwise xor | 1,024 elements | 467.7 | 284.0 | 1.65× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 191,671.1 | 116,369.6 | 1.65× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 386.0 | 234.0 | 1.65× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 300.2 | 182.0 | 1.65× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,252.1 | 1,364.6 | 1.65× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,727.5 | 4,681.9 | 1.65× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,191.8 | 1,933.4 | 1.65× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,810.2 | 2,307.5 | 1.65× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 173,804.8 | 105,159.3 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 94,666.3 | 57,266.3 | 1.65× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 3,575.0 | 2,162.5 | 1.65× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 186,392.1 | 112,694.9 | 1.65× faster |
| left shift | 1,024 elements | 523.4 | 316.3 | 1.65× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,885.7 | 2,347.6 | 1.66× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 481.0 | 290.5 | 1.66× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 4,085.7 | 2,466.7 | 1.66× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 529.5 | 319.5 | 1.66× faster |
| multiply | 1,024 elements | 453.4 | 273.5 | 1.66× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 31,000.0 | 18,700.0 | 1.66× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 1,900.0 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.5 | 1,900.0 | 1.66× faster |
| Array method: flatten | 1,024 elements | 333.5 | 201.1 | 1.66× faster |
| arcsinh | 3 elements | 255.0 | 153.8 | 1.66× faster |
| Arguments: bincount weights | 8 elements | 359.2 | 216.5 | 1.66× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 30,533.3 | 18,399.7 | 1.66× faster |
| integer greater equal | 1,024 elements, int64 | 400.1 | 241.0 | 1.66× faster |
| Output reuse: concatenate **Below 2.0×** | 8 × 3, float64 | 466.7 | 281.0 | 1.66× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 94,432.7 | 56,833.0 | 1.66× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,200.1 | 1,925.0 | 1.66× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,847.6 | 2,314.3 | 1.66× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 30,599.7 | 18,400.0 | 1.66× faster |
| integer absolute | 1,024 elements, int64 | 443.2 | 266.5 | 1.66× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 30,666.7 | 18,433.3 | 1.66× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,938.0 | 1,164.0 | 1.66× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 390.0 | 234.0 | 1.67× faster |
| in-place add | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| in-place subtract | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 667.2 | 400.0 | 1.67× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,278.0 | 1,964.7 | 1.67× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 27,200.0 | 16,300.0 | 1.67× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,208.4 | 1,920.9 | 1.67× faster |
| greater equal | 1,024 elements | 402.5 | 240.9 | 1.67× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,343.8 | 1,402.4 | 1.67× faster |
| integer less | 1,024 elements, int64 | 400.1 | 239.4 | 1.67× faster |
| integer equal | 1,024 elements, int64 | 402.9 | 241.0 | 1.67× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 308,518.0 | 184,498.8 | 1.67× faster |
| searchsorted | 1,024 elements | 9,491.9 | 5,675.2 | 1.67× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 30,833.0 | 18,433.3 | 1.67× faster |
| right shift | 1,024 elements | 538.0 | 321.6 | 1.67× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,671.4 | 2,790.5 | 1.67× faster |
| arange: float stop | 576 elements | 517.7 | 309.2 | 1.67× faster |
| equal | 1,024 elements | 403.5 | 241.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 2,150.0 | 1.67× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 12,860.8 | 7,680.6 | 1.67× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,195.9 | 1,908.4 | 1.67× faster |
| divide | 1,024 elements | 457.0 | 272.8 | 1.68× faster |
| sign | 1,024 elements | 688.4 | 410.8 | 1.68× faster |
| Array method: copy | 1,024 elements | 323.3 | 192.9 | 1.68× faster |
| Arguments: unravel index order | 8 coordinates, F order | 679.0 | 404.5 | 1.68× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 11,942.9 | 7,114.3 | 1.68× faster |
| isnan | 1,024 elements | 394.5 | 235.0 | 1.68× faster |
| integer operator.less | 1,024 elements, int64 | 415.3 | 247.4 | 1.68× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 19,700.0 | 11,733.0 | 1.68× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 653.9 | 389.4 | 1.68× faster |
| Arguments: astype dtype | 8 × 3, float64 | 218.7 | 130.3 | 1.68× faster |
| less equal | 1,024 elements | 404.5 | 240.8 | 1.68× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 361.0 | 214.7 | 1.68× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 655.5 | 389.8 | 1.68× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 6,909.0 | 4,109.1 | 1.68× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 283.7 | 168.7 | 1.68× faster |
| sinh | 3 elements | 254.5 | 151.3 | 1.68× faster |
| integer operator.subtract | 1,024 elements, int64 | 472.7 | 280.8 | 1.68× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 357.2 | 212.3 | 1.68× faster |
| less | 1,024 elements | 412.8 | 245.1 | 1.68× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 7,272.7 | 4,318.2 | 1.68× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,733.3 | 2,809.5 | 1.68× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 364.0 | 216.0 | 1.69× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 11,942.7 | 7,085.6 | 1.69× faster |
| greater | 1,024 elements | 408.4 | 242.3 | 1.69× faster |
| argmax | 1,024 elements | 1,128.7 | 669.5 | 1.69× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 590.2 | 350.0 | 1.69× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 11,999.9 | 7,114.3 | 1.69× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 553.1 | 327.7 | 1.69× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 19,466.7 | 11,533.3 | 1.69× faster |
| Arguments: ravel multi index modes | 512 elements | 2,399.9 | 1,420.0 | 1.69× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 12,000.0 | 7,099.9 | 1.69× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 581.3 | 343.7 | 1.69× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 64,908.9 | 38,383.8 | 1.69× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,647.6 | 2,747.6 | 1.69× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,395.8 | 2,007.5 | 1.69× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 557.0 | 329.3 | 1.69× faster |
| integer add | 1,024 elements, int64 | 462.0 | 272.9 | 1.69× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 19,433.3 | 11,466.7 | 1.69× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 19,566.7 | 11,533.3 | 1.70× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 3,529.1 | 2,079.2 | 1.70× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 30,733.0 | 18,099.7 | 1.70× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 12,085.7 | 7,114.3 | 1.70× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,742.9 | 7,500.0 | 1.70× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 3,512.5 | 2,066.6 | 1.70× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 187,794.7 | 110,491.2 | 1.70× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 30,766.3 | 18,100.0 | 1.70× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 408.0 | 240.0 | 1.70× faster |
| iterable | 1,024 elements | 114.7 | 67.5 | 1.70× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 340.0 | 200.0 | 1.70× faster |
| arange: float stop | 10,000 elements | 3,747.2 | 2,204.2 | 1.70× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,295.0 | 1,937.7 | 1.70× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 95,566.0 | 56,199.7 | 1.70× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 502.5 | 295.5 | 1.70× faster |
| arcsin | 3 elements | 243.5 | 143.0 | 1.70× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 402.0 | 236.0 | 1.70× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 30,833.3 | 18,100.0 | 1.70× faster |
| bitwise and | 1,024 elements | 467.9 | 274.6 | 1.70× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,286.8 | 1,929.0 | 1.70× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 12,171.3 | 7,142.7 | 1.70× faster |
| integer subtract | 1,024 elements, int64 | 465.2 | 273.0 | 1.70× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,200.0 | 7,157.1 | 1.70× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 516.5 | 303.0 | 1.70× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 96,632.7 | 56,666.7 | 1.71× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,283.3 | 1,925.3 | 1.71× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,230.8 | 721.5 | 1.71× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 870.0 | 510.0 | 1.71× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,004,706.8 | 1,175,072.2 | 1.71× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,408.0 | 1,996.2 | 1.71× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 170,018.8 | 99,581.3 | 1.71× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 6,962.5 | 4,075.0 | 1.71× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 3,545.8 | 2,075.0 | 1.71× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.5 | 181.5 | 1.71× faster |
| iterable | 3 elements | 115.5 | 67.5 | 1.71× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,216.7 | 1,879.2 | 1.71× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 128,975.2 | 75,317.5 | 1.71× faster |
| Arguments: repeat counts | 8 × 3, float64 | 650.7 | 380.0 | 1.71× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,025.0 | 4,100.0 | 1.71× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,220.9 | 1,879.3 | 1.71× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 95,699.3 | 55,833.0 | 1.71× faster |
| in-place multiply | 1,024 elements | 1,200.0 | 700.0 | 1.71× faster |
| bitwise or | 1,024 elements | 492.9 | 287.5 | 1.71× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,081,433.0 | 2,380,104.4 | 1.71× faster |
| log1p | 3 elements | 242.7 | 141.5 | 1.72× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,225.0 | 1,879.2 | 1.72× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 272.5 | 158.7 | 1.72× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 388.0 | 226.0 | 1.72× faster |
| arange: descending float | 10,000 elements | 3,766.2 | 2,193.5 | 1.72× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,231.0 | 1,880.5 | 1.72× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 4,066.6 | 2,366.7 | 1.72× faster |
| log10 | 3 elements | 243.2 | 141.5 | 1.72× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,814.2 | 2,800.0 | 1.72× faster |
| isfinite | 3 elements | 244.0 | 141.8 | 1.72× faster |
| prod | 1,024 elements | 2,235.5 | 1,298.2 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,733.3 | 2,747.6 | 1.72× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,847.6 | 2,233.3 | 1.72× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 485.5 | 281.7 | 1.72× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 400.0 | 232.0 | 1.72× faster |
| arange: fractional step | 10,000 elements | 3,771.2 | 2,187.0 | 1.72× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,233.4 | 1,875.0 | 1.72× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 27,133.0 | 15,733.0 | 1.72× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 412.5 | 239.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 2,200.0 | 1.73× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,842.8 | 2,223.8 | 1.73× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 413.0 | 239.0 | 1.73× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,087.4 | 4,100.0 | 1.73× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 189,416.4 | 109,495.2 | 1.73× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 413.5 | 239.0 | 1.73× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,062.6 | 5,237.6 | 1.73× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 414.5 | 239.5 | 1.73× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 547.0 | 316.0 | 1.73× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,463.5 | 2,000.8 | 1.73× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 413.0 | 238.5 | 1.73× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 7,187.5 | 4,149.9 | 1.73× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 388.0 | 224.0 | 1.73× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 415.0 | 239.5 | 1.73× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,500.0 | 1.73× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 27,166.7 | 15,666.7 | 1.73× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,650.1 | 5,562.6 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,933.3 | 2,842.8 | 1.74× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 27,133.3 | 15,633.0 | 1.74× faster |
| Contour: column slice add | 40 × 2, float64 | 605.0 | 348.5 | 1.74× faster |
| sin out **Below 2.0×** | 8 elements | 330.0 | 190.0 | 1.74× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 416.0 | 239.5 | 1.74× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 430.5 | 247.8 | 1.74× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 414.5 | 238.5 | 1.74× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 415.5 | 239.0 | 1.74× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 415.5 | 239.0 | 1.74× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 185,493.1 | 106,637.6 | 1.74× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,133.8 | 1,226.2 | 1.74× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,861.9 | 2,219.0 | 1.74× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 416.0 | 239.0 | 1.74× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 416.0 | 239.0 | 1.74× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,340.0 | 769.2 | 1.74× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 8,042.7 | 4,614.3 | 1.74× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 418.5 | 240.0 | 1.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 417.5 | 239.4 | 1.74× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 421.5 | 241.5 | 1.75× faster |
| Contour: fill rows | 40 × 2, float64 | 425.0 | 243.5 | 1.75× faster |
| operator.xor | 1,024 elements | 490.2 | 280.8 | 1.75× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 440.0 | 252.0 | 1.75× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 4,042.9 | 2,314.3 | 1.75× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 423.0 | 242.0 | 1.75× faster |
| 2D logical or with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 532.0 | 304.3 | 1.75× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 424.0 | 242.5 | 1.75× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 566.0 | 323.5 | 1.75× faster |
| in-place bitwise or | 1,024 elements | 1,050.0 | 600.0 | 1.75× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 6,937.4 | 3,962.5 | 1.75× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 418.5 | 239.0 | 1.75× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 423.0 | 241.5 | 1.75× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,498.9 | 5,993.9 | 1.75× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,112.6 | 5,200.1 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 683.2 | 389.8 | 1.75× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,456.0 | 1,971.8 | 1.75× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 421.0 | 240.0 | 1.75× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 567.5 | 323.5 | 1.75× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 186,809.8 | 106,486.4 | 1.75× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 2,412.5 | 1,375.0 | 1.75× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 6,975.0 | 3,975.0 | 1.75× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,804.7 | 2,738.1 | 1.75× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 98,566.0 | 56,166.3 | 1.75× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,762.6 | 5,562.6 | 1.76× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,553.7 | 6,012.1 | 1.76× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 424.0 | 241.5 | 1.76× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 100,599.7 | 57,299.7 | 1.76× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,213.5 | 1,830.3 | 1.76× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 27,100.0 | 15,433.3 | 1.76× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 98,066.0 | 55,833.0 | 1.76× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 426.0 | 242.5 | 1.76× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 426.0 | 242.5 | 1.76× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 8,057.1 | 4,585.7 | 1.76× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 557.4 | 317.2 | 1.76× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 421.0 | 239.5 | 1.76× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,279.3 | 2,433.4 | 1.76× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 563.3 | 320.3 | 1.76× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 569.0 | 323.5 | 1.76× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 394.0 | 224.0 | 1.76× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 27,100.0 | 15,400.0 | 1.76× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 422.5 | 240.0 | 1.76× faster |
| arctan | 3 elements | 251.8 | 143.0 | 1.76× faster |
| integer operator.absolute | 1,024 elements, int64 | 458.9 | 259.9 | 1.77× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 445.0 | 252.0 | 1.77× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 560.2 | 317.2 | 1.77× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 427.5 | 242.0 | 1.77× faster |
| arange: fractional step | 576 elements | 553.0 | 313.0 | 1.77× faster |
| hypot | 3 elements | 244.2 | 138.2 | 1.77× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 8,128.6 | 4,600.0 | 1.77× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 451.5 | 255.5 | 1.77× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 498.5 | 282.0 | 1.77× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 428.0 | 242.0 | 1.77× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,919.0 | 2,781.0 | 1.77× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 193,294.9 | 109,220.5 | 1.77× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 8,242.7 | 4,657.1 | 1.77× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 27,200.0 | 15,366.7 | 1.77× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 527.7 | 298.1 | 1.77× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 429.5 | 242.5 | 1.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,750.0 | 1.77× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 620.0 | 350.0 | 1.77× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 8,000.0 | 4,514.3 | 1.77× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,050.0 | 3,974.9 | 1.77× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,224.9 | 3,508.2 | 1.77× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 5,899.9 | 3,324.9 | 1.77× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 539.5 | 303.9 | 1.78× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 5,916.7 | 3,333.2 | 1.78× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,840.4 | 1,600.0 | 1.78× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,010.1 | 7,890.1 | 1.78× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 534.4 | 300.8 | 1.78× faster |
| 2D logical or with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 565.2 | 318.0 | 1.78× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 859.5 | 483.5 | 1.78× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 424.0 | 238.5 | 1.78× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 449.0 | 252.5 | 1.78× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 329.0 | 185.0 | 1.78× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,196.7 | 19,225.4 | 1.78× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 430.5 | 242.0 | 1.78× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 569.9 | 320.3 | 1.78× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 536.7 | 301.6 | 1.78× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 805.0 | 452.2 | 1.78× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,892.3 | 1,063.1 | 1.78× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,157.9 | 1,212.3 | 1.78× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 430.0 | 241.5 | 1.78× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 271,698.2 | 152,559.0 | 1.78× faster |
| Output reuse: logical or **Below 2.0×** | 99 × 331, float64, column-major input and output | 15,333.4 | 8,609.4 | 1.78× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 456.0 | 256.0 | 1.78× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,320.9 | 2,425.0 | 1.78× faster |
| integer operator.add | 1,024 elements, int64 | 477.4 | 267.8 | 1.78× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,175.0 | 4,025.0 | 1.78× faster |
| arange: descending float | 576 elements | 553.5 | 310.5 | 1.78× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 431.5 | 242.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,850.0 | 1.78× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,258.3 | 3,508.3 | 1.78× faster |
| 2D logical and with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 543.0 | 304.3 | 1.78× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 8,057.1 | 4,514.3 | 1.78× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 432.0 | 242.0 | 1.79× faster |
| integer operator.greater equal | 1,024 elements, int64 | 424.8 | 237.9 | 1.79× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 513.7 | 287.8 | 1.79× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 245,418.4 | 137,339.0 | 1.79× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 31,400.0 | 17,566.7 | 1.79× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,759.7 | 1,543.9 | 1.79× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 433.5 | 242.5 | 1.79× faster |
| 2D logical and with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 536.3 | 300.0 | 1.79× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,694.8 | 1,507.1 | 1.79× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 727.0 | 406.2 | 1.79× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 164,171.8 | 91,726.9 | 1.79× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 28,699.7 | 16,033.3 | 1.79× faster |
| integer operator.equal | 1,024 elements, int64 | 424.1 | 236.9 | 1.79× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 28,000.6 | 15,640.4 | 1.79× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 186,744.2 | 104,216.9 | 1.79× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 427.5 | 238.5 | 1.79× faster |
| log2 | 3 elements | 238.0 | 132.7 | 1.79× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 563.3 | 314.1 | 1.79× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 189,420.4 | 105,575.4 | 1.79× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 431.5 | 240.5 | 1.79× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 497.0 | 277.0 | 1.79× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,478.5 | 6,952.5 | 1.79× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 8,257.1 | 4,599.9 | 1.80× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 434.5 | 242.0 | 1.80× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 11,516.5 | 6,413.0 | 1.80× faster |
| fabs | 3 elements | 237.2 | 132.0 | 1.80× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 436.0 | 242.5 | 1.80× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,316.7 | 2,400.0 | 1.80× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 534.0 | 296.9 | 1.80× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 8,128.6 | 4,514.3 | 1.80× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 431.5 | 239.5 | 1.80× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,901.8 | 1,610.6 | 1.80× faster |
| expm1 | 3 elements | 250.5 | 139.0 | 1.80× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 614.1 | 340.6 | 1.80× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,085.6 | 602.1 | 1.80× faster |
| Output reuse: logical and **Below 2.0×** | 99 × 331, float64, column-major input and output | 15,343.0 | 8,505.0 | 1.80× faster |
| log | 3 elements | 240.0 | 133.0 | 1.80× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 521.5 | 289.0 | 1.80× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 31,400.0 | 17,399.7 | 1.80× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,187.2 | 4,535.7 | 1.81× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,015.1 | 7,210.1 | 1.81× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 540.2 | 299.2 | 1.81× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,274.2 | 1,812.5 | 1.81× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 439.0 | 243.0 | 1.81× faster |
| arange: float dtype | 10,000 elements | 3,739.2 | 2,069.0 | 1.81× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,308.4 | 2,383.4 | 1.81× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 640.7 | 354.2 | 1.81× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 165,005.8 | 91,179.4 | 1.81× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 489.5 | 270.4 | 1.81× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 439.0 | 242.5 | 1.81× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 6,918.4 | 3,818.3 | 1.81× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 4,047.6 | 2,233.3 | 1.81× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 2,609.9 | 1,440.0 | 1.81× faster |
| sqrt out **Below 2.0×** | 8 elements | 290.0 | 160.0 | 1.81× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 428.0 | 236.0 | 1.81× faster |
| operator.left shift | 1,024 elements | 539.3 | 297.2 | 1.81× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 445.5 | 245.5 | 1.81× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 550.0 | 1.82× faster |
| column stack | 3 elements | 1,132.7 | 622.7 | 1.82× faster |
| integer operator.greater | 1,024 elements, int64 | 429.4 | 236.0 | 1.82× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,065.1 | 7,180.1 | 1.82× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 615.6 | 338.3 | 1.82× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 6,981.9 | 3,836.5 | 1.82× faster |
| integer not equal | 1,024 elements, int64 | 436.3 | 239.6 | 1.82× faster |
| exp | 3 elements | 241.7 | 132.8 | 1.82× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 664.4 | 364.8 | 1.82× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,142.1 | 1,175.5 | 1.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,700.5 | 1.82× faster |
| not equal | 1,024 elements | 437.9 | 240.2 | 1.82× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,377.1 | 754.1 | 1.83× faster |
| rint | 3 elements | 243.0 | 133.0 | 1.83× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 89,233.0 | 48,766.3 | 1.83× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 144,935.0 | 79,111.5 | 1.83× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 468.5 | 255.5 | 1.83× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,980.6 | 1,623.6 | 1.84× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 170,326.0 | 92,764.2 | 1.84× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 31,300.0 | 17,033.3 | 1.84× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 308.2 | 167.5 | 1.84× faster |
| Arguments: divmod partial out **Below 2.0×** | 512 × 3, float64 | 7,325.0 | 3,980.0 | 1.84× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 416.0 | 226.0 | 1.84× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 11,885.6 | 6,457.0 | 1.84× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 303.7 | 165.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 451.0 | 244.0 | 1.85× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 31,300.0 | 16,933.3 | 1.85× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 11,942.9 | 6,457.1 | 1.85× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 370.0 | 200.0 | 1.85× faster |
| Array method: copy | 3 elements | 173.1 | 93.6 | 1.85× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 549.5 | 297.0 | 1.85× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,400.0 | 756.2 | 1.85× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 167,583.6 | 90,469.4 | 1.85× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 2,462.5 | 1,329.2 | 1.85× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,636.1 | 2,500.5 | 1.85× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 31,400.0 | 16,933.3 | 1.85× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 434.0 | 234.0 | 1.85× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,963.8 | 3,754.6 | 1.85× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 502.0 | 270.5 | 1.86× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 565.6 | 304.7 | 1.86× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,367.3 | 20,663.9 | 1.86× faster |
| Output reuse: positive **Below 2.0×** | 8 × 3, float64 | 217.2 | 117.0 | 1.86× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 11,871.3 | 6,385.7 | 1.86× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 539.9 | 290.2 | 1.86× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,824.5 | 1,518.3 | 1.86× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,014.3 | 6,457.1 | 1.86× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 30,266.7 | 16,266.7 | 1.86× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 543.0 | 291.8 | 1.86× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,177.0 | 1,707.0 | 1.86× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 30,466.7 | 16,366.7 | 1.86× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 662.5 | 355.9 | 1.86× faster |
| 2D logical and with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 542.6 | 291.4 | 1.86× faster |
| integer operator.invert | 1,024 elements, int64 | 488.0 | 262.1 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 686.7 | 368.7 | 1.86× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,083.6 | 2,192.0 | 1.86× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 30,366.7 | 16,300.0 | 1.86× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 436.0 | 234.0 | 1.86× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 246,018.2 | 132,019.2 | 1.86× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 15,159.8 | 8,134.2 | 1.86× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,142.7 | 6,514.3 | 1.86× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,036.5 | 3,772.8 | 1.87× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 11,942.7 | 6,400.0 | 1.87× faster |
| minimum | 512 × 1, float64 | 435.8 | 233.5 | 1.87× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 572.3 | 306.6 | 1.87× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 307.0 | 164.5 | 1.87× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 2,036.4 | 1,091.0 | 1.87× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,539,988.8 | 2,432,283.4 | 1.87× faster |
| 2D logical or with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 542.6 | 290.6 | 1.87× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 30,433.0 | 16,300.0 | 1.87× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 563.3 | 301.6 | 1.87× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,549.5 | 1,900.0 | 1.87× faster |
| around.decimals | 1,024 elements | 2,316.7 | 1,240.0 | 1.87× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 157,287.0 | 84,147.4 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 873.4 | 466.8 | 1.87× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 11,985.7 | 6,400.0 | 1.87× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 80,661.6 | 43,061.0 | 1.87× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 749.5 | 400.0 | 1.87× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,812.5 | 2,033.3 | 1.87× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 575.7 | 307.0 | 1.88× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,584.5 | 2,443.0 | 1.88× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 492.0 | 262.0 | 1.88× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,251,385.2 | 1,198,812.0 | 1.88× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 31,266.7 | 16,633.0 | 1.88× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 250,165.3 | 133,066.0 | 1.88× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,791.6 | 2,016.7 | 1.88× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 30,333.3 | 16,133.3 | 1.88× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 88,933.0 | 47,299.7 | 1.88× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 440.0 | 234.0 | 1.88× faster |
| Array method: flatten | 3 elements | 178.8 | 95.1 | 1.88× faster |
| frombuffer.writable | 3 elements | 201.7 | 107.2 | 1.88× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 574.0 | 305.0 | 1.88× faster |
| 2D logical and with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 551.6 | 293.0 | 1.88× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 30,566.3 | 16,233.3 | 1.88× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 89,099.7 | 47,300.0 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,540.2 | 817.6 | 1.88× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,119,163.8 | 1,124,693.6 | 1.88× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 89,199.3 | 47,333.3 | 1.88× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,850.7 | 1,512.5 | 1.88× faster |
| 2D logical or with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 548.1 | 290.6 | 1.89× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 30,433.3 | 16,133.3 | 1.89× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 571.9 | 303.1 | 1.89× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 12,128.6 | 6,428.6 | 1.89× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 31,333.3 | 16,599.7 | 1.89× faster |
| round.decimals | 1,024 elements | 2,356.5 | 1,248.0 | 1.89× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 30,533.0 | 16,166.7 | 1.89× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 340.0 | 180.0 | 1.89× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 31,300.0 | 16,566.7 | 1.89× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 542.6 | 287.1 | 1.89× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 88,832.7 | 46,999.7 | 1.89× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,390.7 | 1,793.0 | 1.89× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 88,833.0 | 46,966.3 | 1.89× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,232.0 | 1,708.0 | 1.89× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,708.5 | 1,430.0 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 950.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 548.4 | 289.5 | 1.89× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 73,955.1 | 39,010.3 | 1.90× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 543.0 | 286.3 | 1.90× faster |
| operator.right shift | 1,024 elements | 600.6 | 316.7 | 1.90× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 89,066.3 | 46,966.7 | 1.90× faster |
| Output reuse: sqrt **Below 2.0×** | 8 × 3, float64 | 206.8 | 109.0 | 1.90× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,026.6 | 2,122.0 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 649.6 | 342.2 | 1.90× faster |
| unravel index | 3 elements | 550.5 | 289.7 | 1.90× faster |
| frombuffer.writable | 1,024 elements | 201.0 | 105.8 | 1.90× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 460.0 | 242.0 | 1.90× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,305.8 | 7,524.8 | 1.90× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,580.9 | 2,409.5 | 1.90× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 549.2 | 288.7 | 1.90× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,566.7 | 2,400.0 | 1.90× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 606.6 | 318.8 | 1.90× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 15,613.3 | 8,201.6 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,560.1 | 819.5 | 1.90× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,460.0 | 1.90× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 629.3 | 330.5 | 1.90× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 507.9 | 266.7 | 1.90× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 215,965.0 | 113,322.6 | 1.91× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,894.8 | 1,517.6 | 1.91× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,633.3 | 2,428.6 | 1.91× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 64,166.3 | 33,600.0 | 1.91× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 860.0 | 450.0 | 1.91× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,803.6 | 1,466.7 | 1.91× faster |
| signbit | 3 elements | 239.0 | 125.0 | 1.91× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,747.4 | 1,436.9 | 1.91× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 87,033.0 | 45,499.7 | 1.91× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 6,325.9 | 3,306.0 | 1.91× faster |
| squeeze | 1 × 16 × 64 | 244.5 | 127.7 | 1.91× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 213,845.0 | 111,662.6 | 1.92× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 32,366.3 | 16,900.0 | 1.92× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 217,145.0 | 113,342.6 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 657.0 | 342.7 | 1.92× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 213,825.0 | 111,502.6 | 1.92× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 630.9 | 328.9 | 1.92× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,252,654.4 | 2,216,046.6 | 1.92× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,956.2 | 1,540.4 | 1.92× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 434.0 | 226.0 | 1.92× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,619.0 | 2,404.8 | 1.92× faster |
| Output reuse: fabs **Below 2.0×** | 8 × 3, float64 | 226.7 | 118.0 | 1.92× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 32,033.3 | 16,666.7 | 1.92× faster |
| empty like | 3 elements | 203.3 | 105.7 | 1.92× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 63,066.3 | 32,766.3 | 1.92× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,610.3 | 1,874.3 | 1.93× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 512.5 | 266.0 | 1.93× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 274.7 | 142.5 | 1.93× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,186.4 | 1,132.0 | 1.93× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 734.3 | 380.0 | 1.93× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 256,632.0 | 132,732.7 | 1.93× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 291,718.0 | 150,718.8 | 1.94× faster |
| Arguments: empty like shape | 8 × 3, float64 | 295.2 | 152.5 | 1.94× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,340.3 | 1,208.3 | 1.94× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 632.8 | 326.6 | 1.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 324.9 | 1.94× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 105,873.3 | 54,601.6 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 882.4 | 455.1 | 1.94× faster |
| Output reuse: signbit **Below 2.0×** | 8 × 3, float64 | 206.2 | 106.2 | 1.94× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,714.3 | 2,428.5 | 1.94× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,004.8 | 1,546.8 | 1.94× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 206.5 | 106.2 | 1.94× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 7, float64 | 153,023.0 | 78,633.5 | 1.95× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,192.2 | 1,125.8 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,553.5 | 797.6 | 1.95× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,193.0 | 1,124.6 | 1.95× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,170,752.2 | 599,516.0 | 1.95× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 633.5 | 324.2 | 1.95× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,704.7 | 2,404.8 | 1.96× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 460.0 | 1.96× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 4, float64 | 106,315.3 | 54,337.6 | 1.96× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 66,533.0 | 33,999.7 | 1.96× faster |
| 2D less with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 540.6 | 276.2 | 1.96× faster |
| squared length | 128 values, stepped bool | 234.0 | 119.5 | 1.96× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,303.2 | 1,175.8 | 1.96× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,823.8 | 2,461.9 | 1.96× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,245.8 | 1,145.8 | 1.96× faster |
| integer operator.not equal | 1,024 elements, int64 | 472.7 | 241.1 | 1.96× faster |
| Output reuse: argmin **Below 2.0×** | 512 × 3, float64 | 2,327.5 | 1,187.2 | 1.96× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 65,166.3 | 33,233.0 | 1.96× faster |
| ptp | 1,024 elements | 1,635.0 | 833.7 | 1.96× faster |
| 2D less equal with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 528.9 | 269.5 | 1.96× faster |
| Output reuse: rint **Below 2.0×** | 8 × 3, float64 | 206.2 | 105.0 | 1.96× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 63,266.3 | 32,200.0 | 1.96× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,828.5 | 2,457.1 | 1.97× faster |
| Output reuse: floor **Below 2.0×** | 8 × 3, float64 | 212.3 | 108.0 | 1.97× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 369.0 | 187.5 | 1.97× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 71,623.5 | 36,393.7 | 1.97× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 93,466.3 | 47,466.7 | 1.97× faster |
| count nonzero | 3 elements | 226.2 | 114.7 | 1.97× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,247.0 | 1,139.4 | 1.97× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 273,758.4 | 138,779.0 | 1.97× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,242.5 | 1,643.5 | 1.97× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 63,333.0 | 32,100.0 | 1.97× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 334.5 | 169.5 | 1.97× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 252,778.6 | 128,019.4 | 1.97× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,091.2 | 1,058.2 | 1.98× faster |
| random.rand | 1,024 elements | 3,853.5 | 1,948.5 | 1.98× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 68,633.0 | 34,700.0 | 1.98× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,050.5 | 1,036.3 | 1.98× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 3,261.9 | 1,647.6 | 1.98× faster |
| copysign | 3 elements | 262.5 | 132.5 | 1.98× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 3,228.6 | 1,628.6 | 1.98× faster |
| vstack | 1,024 elements | 1,645.5 | 830.0 | 1.98× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,580.4 | 796.9 | 1.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,588.3 | 798.8 | 1.99× faster |
| 2D not equal with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 534.4 | 268.8 | 1.99× faster |
| tan | 3 elements | 228.7 | 115.0 | 1.99× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 536.3 | 269.5 | 1.99× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,122.0 | 3,076.5 | 1.99× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 62,566.3 | 31,433.3 | 1.99× faster |
| Output reuse: isfinite **Below 2.0×** | 8 × 3, float64 | 214.5 | 107.7 | 1.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 657.4 | 330.1 | 1.99× faster |
| ravel multi index | 1,024 elements | 3,986.8 | 2,001.5 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,730.1 | 868.4 | 1.99× faster |
| Output reuse: negative **Below 2.0×** | 8 × 3, float64 | 213.2 | 107.0 | 1.99× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 15,750.0 | 7,899.8 | 1.99× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,362.1 | 1,184.8 | 1.99× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 66,133.0 | 33,166.3 | 1.99× faster |
| 2D equal with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 566.4 | 284.0 | 1.99× faster |
| Output reuse: isnan **Below 2.0×** | 8 × 3, float64 | 216.0 | 108.3 | 2.00× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,222.3 | 1,614.8 | 2.00× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,479.2 | 1,742.2 | 2.00× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 964,874.4 | 482,857.2 | 2.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,042.7 | 521.5 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| in-place true divide | 3 elements | 900.0 | 450.0 | 2.00× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 2,800.0 | 2.00× faster |
| in-place add | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place subtract | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place multiply | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| arange: integer step | 576 elements | 553.5 | 276.7 | 2.00× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 6,153.9 | 3,076.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 537.9 | 268.8 | 2.00× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 32,366.3 | 16,166.7 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 566.4 | 282.8 | 2.00× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 534,756.6 | 266,898.2 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 543.4 | 271.1 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 216.0 | 107.8 | 2.00× faster |
| isinf | 3 elements | 244.5 | 121.7 | 2.01× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,373.9 | 1,181.3 | 2.01× faster |
| integer operator.positive | 3 elements, int64 | 231.1 | 114.9 | 2.01× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,588.8 | 5,760.5 | 2.01× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 90,202.0 | 44,834.3 | 2.01× faster |
| fmax | 3 elements | 270.2 | 134.3 | 2.01× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 8, float64 | 519.5 | 258.0 | 2.01× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 36,066.7 | 17,899.7 | 2.01× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,974.5 | 5,443.8 | 2.02× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 62,433.0 | 30,966.7 | 2.02× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 62,866.3 | 31,166.7 | 2.02× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 65,566.3 | 32,500.0 | 2.02× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 15,749.8 | 7,800.0 | 2.02× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 114,387.2 | 56,631.6 | 2.02× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 545.3 | 269.9 | 2.02× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 3,309.5 | 1,638.1 | 2.02× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 16,000.0 | 7,916.7 | 2.02× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,481.4 | 7,659.3 | 2.02× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,163.2 | 1,070.2 | 2.02× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 607.4 | 300.4 | 2.02× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 501,164.0 | 247,832.0 | 2.02× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 565.6 | 279.7 | 2.02× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 681.3 | 336.7 | 2.02× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 248,858.4 | 122,999.2 | 2.02× faster |
| cos | 3 elements | 218.8 | 108.1 | 2.02× faster |
| isnan | 3 elements | 242.5 | 119.8 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 681.2 | 336.3 | 2.03× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,817.5 | 2,377.8 | 2.03× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 32,899.7 | 16,233.3 | 2.03× faster |
| 3D vector unary plus | pre-existing rows | 234.9 | 115.9 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 628.9 | 310.2 | 2.03× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 580.0 | 286.0 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,397.3 | 1,182.0 | 2.03× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 509,397.3 | 251,032.0 | 2.03× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 2,612.6 | 1,287.5 | 2.03× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 66,099.7 | 32,566.3 | 2.03× faster |
| Output reuse: trunc | 8 × 3, float64 | 212.8 | 104.7 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 678.5 | 334.0 | 2.03× faster |
| 2D vector unary plus | pre-existing rows | 246.6 | 121.3 | 2.03× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 499,130.7 | 245,565.3 | 2.03× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 15,400.2 | 7,576.2 | 2.03× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,238.4 | 609.2 | 2.03× faster |
| Output reuse: ceil | 8 × 3, float64 | 213.5 | 105.0 | 2.03× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,595.9 | 784.5 | 2.03× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 258,765.3 | 127,199.3 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 670.7 | 329.7 | 2.03× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 15,666.5 | 7,700.0 | 2.03× faster |
| squared length | 16,384 values, stepped bool | 5,253.6 | 2,582.0 | 2.03× faster |
| Output reuse: logical not | 8 × 3, float64 | 219.2 | 107.8 | 2.03× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,000.3 | 983.0 | 2.03× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 62,433.0 | 30,666.7 | 2.04× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 724.6 | 355.9 | 2.04× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 3,395.2 | 1,666.6 | 2.04× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 509,897.3 | 250,165.3 | 2.04× faster |
| sin | 3 elements | 219.0 | 107.4 | 2.04× faster |
| fmin | 3 elements | 272.3 | 133.5 | 2.04× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 16,866.7 | 8,266.7 | 2.04× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 14,618.5 | 7,163.8 | 2.04× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 281,236.5 | 137,737.2 | 2.04× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,428.6 | 1,189.0 | 2.04× faster |
| Output reuse: abs | 8 × 3, float64 | 216.0 | 105.8 | 2.04× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,000.1 | 1,958.4 | 2.04× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 3,991.7 | 1,954.2 | 2.04× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 287,712.6 | 140,793.2 | 2.04× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 265,198.7 | 129,766.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,768.0 | 864.8 | 2.04× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,945.0 | 951.2 | 2.04× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 607.0 | 296.9 | 2.04× faster |
| arccos | 3 elements | 219.3 | 107.2 | 2.05× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 32,866.7 | 16,066.7 | 2.05× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 551.6 | 269.5 | 2.05× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| fromiter | 3 elements | 454.2 | 221.8 | 2.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,309.4 | 1,127.0 | 2.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 664.4 | 324.2 | 2.05× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 15,520.9 | 7,569.4 | 2.05× faster |
| Array method: readonly_view | 1,024 elements | 191.8 | 93.5 | 2.05× faster |
| trunc | 3 elements | 242.0 | 118.0 | 2.05× faster |
| Output reuse: invert | 8 × 3, int64 | 215.5 | 105.0 | 2.05× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,465.8 | 7,529.1 | 2.05× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 532.8 | 259.4 | 2.05× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 733.6 | 357.0 | 2.05× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 607.8 | 295.7 | 2.06× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 3,347.6 | 1,628.6 | 2.06× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 3,280.9 | 1,595.2 | 2.06× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 63,599.7 | 30,900.0 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 661.7 | 321.5 | 2.06× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 615.2 | 298.8 | 2.06× faster |
| integer positive | 3 elements, int64 | 213.0 | 103.4 | 2.06× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 14,700.4 | 7,136.5 | 2.06× faster |
| Contour: readonly view | 12 × 2, float64 | 187.5 | 91.0 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,729.3 | 838.3 | 2.06× faster |
| Output reuse: sign | 8 × 3, float64 | 220.2 | 106.7 | 2.06× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 522,530.7 | 253,131.7 | 2.06× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.6 | 267.2 | 2.06× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 65,333.0 | 31,633.0 | 2.07× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,061.9 | 1,481.0 | 2.07× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 488.0 | 236.0 | 2.07× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 8, float64 | 532.5 | 257.5 | 2.07× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.7 | 392.0 | 2.07× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 564.1 | 272.7 | 2.07× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 254,665.3 | 122,932.7 | 2.07× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,246.2 | 601.5 | 2.07× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,041.8 | 1,950.0 | 2.07× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 15,616.7 | 7,533.3 | 2.07× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 382.4 | 184.4 | 2.07× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 649.2 | 312.9 | 2.07× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 551.2 | 265.6 | 2.08× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 254,998.7 | 122,866.0 | 2.08× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 174,404.8 | 84,001.4 | 2.08× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 68,866.3 | 33,166.3 | 2.08× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,481.0 | 1,676.2 | 2.08× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 179,468.7 | 86,415.4 | 2.08× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 35,666.3 | 17,166.7 | 2.08× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 282,680.4 | 136,003.0 | 2.08× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 67,599.7 | 32,499.7 | 2.08× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,057.3 | 12,036.0 | 2.08× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 631.3 | 303.1 | 2.08× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 36,033.0 | 17,233.3 | 2.09× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 385.5 | 184.4 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,319.6 | 1,107.8 | 2.09× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,033.3 | 1,447.6 | 2.10× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,442.9 | 1,642.9 | 2.10× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 542.2 | 258.6 | 2.10× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,316.8 | 2,058.4 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 603.1 | 287.5 | 2.10× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,465.3 | 1,175.0 | 2.10× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 101,979.3 | 48,565.7 | 2.10× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 16,666.5 | 7,933.3 | 2.10× faster |
| empty like | 1,024 elements | 238.0 | 113.2 | 2.10× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 15,833.2 | 7,533.3 | 2.10× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,166.9 | 50,504.2 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 545.3 | 259.4 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 544.5 | 259.0 | 2.10× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,038.7 | 969.5 | 2.10× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 605.5 | 287.9 | 2.10× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,295.2 | 1,566.7 | 2.10× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 65,566.3 | 31,166.3 | 2.10× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 6,578.0 | 3,126.0 | 2.10× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,677.4 | 50,219.2 | 2.10× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 376.7 | 179.0 | 2.10× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 65,366.3 | 31,033.0 | 2.11× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,366.2 | 18,210.9 | 2.11× faster |
| Array method: readonly_view | 3 elements | 196.5 | 93.2 | 2.11× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 290,748.5 | 137,959.1 | 2.11× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,161.4 | 50,364.5 | 2.11× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 109,559.4 | 51,959.7 | 2.11× faster |
| vstack | 3 elements | 1,267.2 | 601.0 | 2.11× faster |
| Contour: readonly view | 1,000 × 2, float64 | 192.0 | 91.0 | 2.11× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 703.2 | 333.2 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 547.7 | 259.0 | 2.11× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 32,566.3 | 15,400.0 | 2.11× faster |
| positive | 3 elements | 216.9 | 102.6 | 2.12× faster |
| Contour: readonly view | 100 × 2, float64 | 192.5 | 91.0 | 2.12× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 563.0 | 266.0 | 2.12× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 543.5 | 256.5 | 2.12× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,110.8 | 996.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 548.1 | 258.6 | 2.12× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 85,202.0 | 40,201.0 | 2.12× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,180.9 | 1,500.0 | 2.12× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 257,598.7 | 121,466.0 | 2.12× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 606.6 | 285.9 | 2.12× faster |
| floor divide | 3 elements | 249.9 | 117.8 | 2.12× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 709.5 | 334.2 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 544.9 | 256.6 | 2.12× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,276.1 | 1,542.9 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 697.7 | 328.5 | 2.12× faster |
| Output reuse: right shift | 512 × 3, int64 | 708.2 | 333.5 | 2.12× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 148,339.0 | 69,845.5 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,512.1 | 1,182.8 | 2.12× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,986.8 | 935.3 | 2.12× faster |
| Output reuse: left shift | 512 × 3, int64 | 709.2 | 333.7 | 2.13× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 548.8 | 258.2 | 2.13× faster |
| Contour: readonly view | 36 × 2, float64 | 193.5 | 91.0 | 2.13× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 546.5 | 257.0 | 2.13× faster |
| isscalar | 1,024 elements | 534.5 | 251.2 | 2.13× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 711.2 | 334.2 | 2.13× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 386.7 | 181.7 | 2.13× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 691.8 | 325.0 | 2.13× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 376.5 | 176.7 | 2.13× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,182.5 | 1,024.6 | 2.13× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,029.0 | 952.5 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,773.0 | 832.0 | 2.13× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,579.4 | 50,010.0 | 2.13× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 103,687.3 | 48,619.7 | 2.13× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,120.3 | 993.8 | 2.13× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,894.9 | 49,155.2 | 2.13× faster |
| integer mod | 3 elements, int64 | 242.0 | 113.3 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,390.3 | 1,119.2 | 2.14× faster |
| isscalar | 3 elements | 537.8 | 251.7 | 2.14× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 285,558.0 | 133,659.0 | 2.14× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 107,931.4 | 50,516.9 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,378.2 | 1,111.7 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 693.8 | 324.2 | 2.14× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,176.9 | 49,614.9 | 2.14× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,286,510.6 | 601,114.4 | 2.14× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 32,033.0 | 14,966.7 | 2.14× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 389.0 | 181.7 | 2.14× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 35,633.3 | 16,633.3 | 2.14× faster |
| Arguments: full array fill | 8 × 3, float64 | 451.5 | 210.7 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,358.9 | 2,034.4 | 2.14× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,943.5 | 907.0 | 2.14× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,452.3 | 1,609.5 | 2.14× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 106,891.1 | 49,831.9 | 2.15× faster |
| sqrt | 3 elements | 212.2 | 98.9 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,368.3 | 2,035.5 | 2.15× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 103,941.3 | 48,387.7 | 2.15× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,100.0 | 4,700.0 | 2.15× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 544,164.0 | 253,165.3 | 2.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 685.2 | 318.7 | 2.15× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 257,423.0 | 119,747.5 | 2.15× faster |
| Output reuse: positive | 512 × 3, float64 | 753.5 | 350.3 | 2.15× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 632.0 | 293.8 | 2.15× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 582.0 | 270.3 | 2.15× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 725.0 | 336.7 | 2.15× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,438.1 | 1,595.2 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,805.8 | 1,301.2 | 2.16× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,237.5 | 1,037.5 | 2.16× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 191,782.7 | 88,921.4 | 2.16× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 950.0 | 440.0 | 2.16× faster |
| Output reuse: round | 512 × 3, float64 | 886.0 | 410.0 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 356.2 | 164.8 | 2.16× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 788.7 | 364.8 | 2.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 650.4 | 300.8 | 2.16× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 521,464.0 | 241,098.7 | 2.16× faster |
| remainder | 3 elements | 249.9 | 115.5 | 2.16× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,611.3 | 744.3 | 2.16× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,520.3 | 1,163.7 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,406.7 | 1,111.0 | 2.17× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 299,596.9 | 138,295.2 | 2.17× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,597.4 | 49,202.4 | 2.17× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,927.7 | 889.2 | 2.17× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 149,757.0 | 69,033.5 | 2.17× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 4,700.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 917.6 | 422.7 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 356.2 | 164.1 | 2.17× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,059.5 | 948.0 | 2.17× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 296,078.7 | 136,211.1 | 2.17× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,589.5 | 1,191.2 | 2.17× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 259,915.2 | 119,515.3 | 2.17× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 105,702.1 | 48,589.2 | 2.18× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 294,190.7 | 135,175.1 | 2.18× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,584.1 | 48,966.6 | 2.18× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 732.0 | 335.9 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,744.9 | 1,259.4 | 2.18× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,342.8 | 1,533.3 | 2.18× faster |
| ndim | 3 elements | 159.7 | 73.2 | 2.18× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 18,829.8 | 8,632.8 | 2.18× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 32,500.0 | 14,899.7 | 2.18× faster |
| array | 3 elements | 215.9 | 98.9 | 2.18× faster |
| floor | 3 elements | 217.1 | 99.5 | 2.18× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 655.5 | 300.4 | 2.18× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,041.5 | 935.3 | 2.18× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,878.7 | 49,866.7 | 2.18× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 85,599.3 | 39,199.7 | 2.18× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,484.3 | 1,136.9 | 2.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,587.5 | 1,183.6 | 2.19× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 739.1 | 337.9 | 2.19× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,039.5 | 931.0 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 238.4 | 108.8 | 2.19× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 837.5 | 382.3 | 2.19× faster |
| mod | 3 elements | 251.0 | 114.6 | 2.19× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,291.2 | 6,063.7 | 2.19× faster |
| Output reuse: minimum | 512 × 3, float64 | 763.7 | 348.3 | 2.19× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 526,297.3 | 239,865.3 | 2.19× faster |
| Output reuse: maximum | 512 × 3, float64 | 765.0 | 348.5 | 2.20× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,298.5 | 2,412.0 | 2.20× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 721.1 | 328.1 | 2.20× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,549.5 | 4,800.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 655.1 | 298.1 | 2.20× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,550.0 | 4,800.0 | 2.20× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,978.8 | 900.3 | 2.20× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,514.0 | 10,242.3 | 2.20× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 166,890.9 | 75,897.5 | 2.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,637.9 | 1,199.6 | 2.20× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 70,899.7 | 32,233.0 | 2.20× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 36,466.3 | 16,566.7 | 2.20× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 259,065.0 | 117,666.0 | 2.20× faster |
| size | 3 elements | 197.8 | 89.7 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 658.6 | 298.8 | 2.20× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,250.0 | 1,020.0 | 2.21× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,363.2 | 1,978.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,637.5 | 1,194.9 | 2.21× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 5,545.6 | 2,512.1 | 2.21× faster |
| ceil | 3 elements | 216.7 | 98.1 | 2.21× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 298,220.9 | 134,967.1 | 2.21× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 680.9 | 307.8 | 2.21× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 674.6 | 304.7 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 670.3 | 302.7 | 2.21× faster |
| positive | 1,024 elements | 610.6 | 275.7 | 2.21× faster |
| ndim | 1,024 elements | 159.5 | 72.0 | 2.22× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,873.7 | 845.6 | 2.22× faster |
| size | 1,024 elements | 199.5 | 90.0 | 2.22× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,282.2 | 5,991.0 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 643.0 | 289.8 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 690.6 | 311.3 | 2.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,765.7 | 1,246.5 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 713.7 | 321.5 | 2.22× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,332.6 | 1,951.5 | 2.22× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,375.0 | 1,970.5 | 2.22× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,969.8 | 886.8 | 2.22× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,198.4 | 48,703.2 | 2.22× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,320.5 | 1,944.5 | 2.22× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 395.0 | 177.7 | 2.22× faster |
| Arguments: transpose axes | 8 × 3, float64 | 383.7 | 172.5 | 2.22× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,528.5 | 3,381.5 | 2.23× faster |
| Arguments: ones dtype | 512 × 3, int64 | 980.0 | 440.0 | 2.23× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 638.7 | 286.7 | 2.23× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 724.2 | 325.0 | 2.23× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 644.5 | 289.1 | 2.23× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 576.2 | 258.2 | 2.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,628.0 | 1,176.7 | 2.23× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 256,532.7 | 114,853.6 | 2.23× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 727.7 | 325.8 | 2.23× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,050.0 | 470.0 | 2.23× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,810.0 | 810.0 | 2.23× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 131,766.0 | 58,966.7 | 2.23× faster |
| 2D vector absolute value | pre-existing rows | 227.6 | 101.8 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,485.6 | 1,111.7 | 2.24× faster |
| Output reuse: greater | 512 × 3, float64 | 533.2 | 238.5 | 2.24× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,556.1 | 47,207.1 | 2.24× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 71,733.0 | 32,066.7 | 2.24× faster |
| Output reuse: equal | 512 × 3, float64 | 560.7 | 250.5 | 2.24× faster |
| Output reuse: greater equal | 512 × 3, float64 | 532.2 | 237.7 | 2.24× faster |
| Output reuse: less | 512 × 3, float64 | 532.5 | 237.5 | 2.24× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 679.7 | 303.1 | 2.24× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 137,132.3 | 61,133.0 | 2.24× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 612.5 | 273.0 | 2.24× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,318.5 | 5,936.5 | 2.24× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,100.0 | 490.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,369.9 | 1,055.5 | 2.25× faster |
| Arguments: sort axis | 8 × 3, float64 | 767.5 | 341.5 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,327.4 | 1,035.2 | 2.25× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,370.1 | 1,942.1 | 2.25× faster |
| Output reuse: less equal | 512 × 3, float64 | 534.5 | 237.5 | 2.25× faster |
| bitwise invert | 3 elements | 212.9 | 94.5 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,458.2 | 1,091.4 | 2.25× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,336.7 | 5,918.4 | 2.25× faster |
| atleast 2d | 1,024 elements | 378.7 | 168.0 | 2.25× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 792.5 | 351.5 | 2.25× faster |
| Arguments: eye dtype | 512 × 3, int64 | 970.0 | 430.0 | 2.26× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,339.5 | 1,036.7 | 2.26× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 257,637.2 | 114,125.1 | 2.26× faster |
| Contour: flatnonzero sparse | 16,384 elements | 2,916.7 | 1,291.7 | 2.26× faster |
| Arguments: eye dtype | 8 × 3, int64 | 760.7 | 336.7 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 673.4 | 298.0 | 2.26× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,682.1 | 2,071.5 | 2.26× faster |
| invert | 3 elements | 212.8 | 94.1 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,467.2 | 1,090.2 | 2.26× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,628.5 | 719.5 | 2.26× faster |
| integer abs | 3 elements, int64 | 213.0 | 94.1 | 2.26× faster |
| Contour: multiply row | 32 × 3, float64 | 587.5 | 259.5 | 2.26× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,300.4 | 46,952.4 | 2.26× faster |
| atleast 2d | 3 elements | 383.0 | 169.0 | 2.27× faster |
| Arguments: fromiter count | 8 Python integers | 515.2 | 227.3 | 2.27× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 141,332.7 | 62,266.3 | 2.27× faster |
| nonzero | 3 elements | 417.7 | 184.0 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 363.7 | 160.2 | 2.27× faster |
| bitwise not | 3 elements | 223.5 | 98.4 | 2.27× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 37,133.3 | 16,333.3 | 2.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 703.5 | 309.4 | 2.27× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 616.8 | 271.1 | 2.28× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,449.2 | 636.9 | 2.28× faster |
| arange: float dtype | 576 elements | 515.7 | 226.5 | 2.28× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 613.3 | 269.1 | 2.28× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,947.8 | 854.2 | 2.28× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 71,766.0 | 31,466.3 | 2.28× faster |
| integer negative | 3 elements, int64 | 217.6 | 95.4 | 2.28× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 800.0 | 350.5 | 2.28× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 36,766.3 | 16,100.0 | 2.28× faster |
| diag | 32 elements | 957.7 | 419.2 | 2.28× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 819.0 | 358.5 | 2.28× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 656.3 | 287.1 | 2.29× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 464,529.6 | 203,144.2 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,419.2 | 1,057.8 | 2.29× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,601.0 | 700.0 | 2.29× faster |
| negative | 3 elements | 217.2 | 95.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,699.2 | 1,179.7 | 2.29× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,961.5 | 857.3 | 2.29× faster |
| squared length | 128 values, packed bool | 204.3 | 89.3 | 2.29× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,220.0 | 970.0 | 2.29× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,585.6 | 692.8 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,889.8 | 1,262.5 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 2,946.1 | 1,285.5 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 686.7 | 299.6 | 2.29× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 376.5 | 164.3 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,542.2 | 1,109.0 | 2.29× faster |
| count nonzero | 1,024 elements | 510.7 | 222.7 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 653.9 | 285.2 | 2.29× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 2,510.6 | 1,094.8 | 2.29× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,116.2 | 922.2 | 2.29× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,981.8 | 863.6 | 2.29× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,975.2 | 2,168.0 | 2.29× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 2,675.5 | 1,164.9 | 2.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 299.2 | 2.30× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 74,232.7 | 32,299.7 | 2.30× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 660.1 | 287.1 | 2.30× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 7,081.9 | 3,080.0 | 2.30× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,464.6 | 636.9 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 730.5 | 317.6 | 2.30× faster |
| absolute | 3 elements | 218.1 | 94.8 | 2.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,406.7 | 1,045.7 | 2.30× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 99,279.6 | 43,074.2 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 931.2 | 403.9 | 2.31× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 490.0 | 2.31× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 5,200.0 | 2.31× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 97,531.4 | 42,227.0 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 739.9 | 320.3 | 2.31× faster |
| atleast 1d | 1,024 elements | 205.0 | 88.7 | 2.31× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 440.6 | 190.6 | 2.31× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 652.0 | 282.0 | 2.31× faster |
| atleast 1d | 3 elements | 205.2 | 88.7 | 2.31× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 36,400.0 | 15,733.3 | 2.31× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,252.1 | 972.9 | 2.31× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,252.1 | 972.9 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,655.9 | 1,146.9 | 2.32× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,417.2 | 1,043.0 | 2.32× faster |
| Contour: multiply row | 36 × 2, float64 | 591.0 | 255.0 | 2.32× faster |
| sign | 3 elements | 219.0 | 94.5 | 2.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,426.2 | 1,046.1 | 2.32× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 644.1 | 277.7 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 730.5 | 314.8 | 2.32× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 689.8 | 297.3 | 2.32× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 645.7 | 278.1 | 2.32× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,066.6 | 2,182.0 | 2.32× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 693.0 | 298.4 | 2.32× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 692.2 | 298.0 | 2.32× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 299,098.3 | 128,632.7 | 2.33× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 135,499.3 | 58,266.3 | 2.33× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 18,700.2 | 8,036.8 | 2.33× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 140,932.7 | 60,566.3 | 2.33× faster |
| interp.periodic | 1,024 elements | 25,817.3 | 11,091.0 | 2.33× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 351.5 | 151.0 | 2.33× faster |
| fmin.different | 3 elements | 250.2 | 107.5 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 676.6 | 290.6 | 2.33× faster |
| abs | 3 elements | 218.9 | 94.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,428.9 | 1,042.6 | 2.33× faster |
| logical and | 1,024 elements | 754.6 | 323.8 | 2.33× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 100,148.4 | 42,968.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 613.7 | 263.3 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 675.0 | 289.4 | 2.33× faster |
| true divide | 3 elements | 237.1 | 101.6 | 2.33× faster |
| Contour: multiply row | 31 × 3, float64 | 598.5 | 256.5 | 2.33× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,529.7 | 1,940.3 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 424.2 | 181.6 | 2.34× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,374.0 | 588.2 | 2.34× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,544.2 | 1,088.7 | 2.34× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,541.0 | 1,087.1 | 2.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,424.2 | 1,037.1 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 679.7 | 290.6 | 2.34× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 581.5 | 248.5 | 2.34× faster |
| repeat | 3 elements | 654.5 | 279.5 | 2.34× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,516.9 | 647.7 | 2.34× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 911.7 | 389.3 | 2.34× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 299,165.3 | 127,699.3 | 2.34× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,513.8 | 646.2 | 2.34× faster |
| right shift | 3 elements | 253.9 | 108.4 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 671.9 | 286.7 | 2.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,057.4 | 1,304.3 | 2.34× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 142,132.7 | 60,566.3 | 2.35× faster |
| integer remainder | 3 elements, int64 | 255.5 | 108.8 | 2.35× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 607.0 | 258.6 | 2.35× faster |
| copysign | 1,024 elements | 744.7 | 317.3 | 2.35× faster |
| integer minimum | 3 elements, int64 | 243.0 | 103.5 | 2.35× faster |
| integer subtract | 3 elements, int64 | 240.3 | 102.2 | 2.35× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 832.0 | 354.0 | 2.35× faster |
| bitwise or | 3 elements | 243.4 | 103.6 | 2.35× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 679.7 | 289.1 | 2.35× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,691.4 | 1,144.5 | 2.35× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 610.9 | 259.8 | 2.35× faster |
| where(condition): 2d | 512 × 2 | 4,140.1 | 1,760.0 | 2.35× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,685.7 | 1,991.7 | 2.35× faster |
| Array protocol: unpickle | 3 int64 elements | 2,486.3 | 1,056.8 | 2.35× faster |
| Contour: multiply row | 40 × 2, float64 | 603.0 | 256.0 | 2.36× faster |
| integer maximum | 3 elements, int64 | 241.0 | 102.2 | 2.36× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,300.0 | 975.0 | 2.36× faster |
| reshape | 1,024 elements | 516.2 | 218.5 | 2.36× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 617.6 | 261.3 | 2.36× faster |
| logical not | 3 elements | 227.0 | 96.0 | 2.36× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 827.4 | 350.0 | 2.36× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 99,039.2 | 41,880.7 | 2.36× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,939.5 | 2,088.0 | 2.37× faster |
| subtract | 3 elements | 242.7 | 102.6 | 2.37× faster |
| integer absolute | 3 elements, int64 | 223.4 | 94.3 | 2.37× faster |
| divide | 3 elements | 241.2 | 101.8 | 2.37× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,204.6 | 3,884.6 | 2.37× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,815.0 | 1,610.0 | 2.37× faster |
| frombuffer | 1,024 elements | 238.8 | 100.7 | 2.37× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,359.4 | 1,838.8 | 2.37× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,057.4 | 2,132.8 | 2.37× faster |
| frombuffer | 3 elements | 239.5 | 101.0 | 2.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,092.9 | 1,303.9 | 2.37× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 792.5 | 334.0 | 2.37× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,040.8 | 2,122.5 | 2.37× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 830.5 | 349.6 | 2.38× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,912.2 | 804.8 | 2.38× faster |
| copy | 1,024 elements | 480.2 | 202.0 | 2.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,183.5 | 497.8 | 2.38× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 25,800.6 | 10,850.2 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,824.6 | 1,187.5 | 2.38× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 289,252.1 | 121,543.3 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,086.7 | 1,294.5 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 684.0 | 286.7 | 2.39× faster |
| add | 3 elements | 243.2 | 101.9 | 2.39× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,627.7 | 681.5 | 2.39× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,834.0 | 767.0 | 2.39× faster |
| left shift | 3 elements | 241.1 | 100.8 | 2.39× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,641.5 | 686.2 | 2.39× faster |
| arange | 3 elements | 271.0 | 113.3 | 2.39× faster |
| result type | 1,024 elements | 166.3 | 69.5 | 2.39× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,615.5 | 1,928.7 | 2.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,244.5 | 1,355.5 | 2.39× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 671.5 | 280.5 | 2.39× faster |
| Contour: multiply row | 48 × 2, float64 | 633.5 | 264.5 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 724.2 | 302.3 | 2.40× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 19,083.3 | 7,966.7 | 2.40× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,904.7 | 2,047.0 | 2.40× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 299,198.3 | 124,866.0 | 2.40× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,612.1 | 1,923.5 | 2.40× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 803.5 | 335.0 | 2.40× faster |
| logical or | 3 elements | 245.4 | 102.3 | 2.40× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 379.4 | 158.1 | 2.40× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,387.5 | 3,077.2 | 2.40× faster |
| logical and | 3 elements | 245.5 | 102.2 | 2.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 692.6 | 288.3 | 2.40× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,368.0 | 569.3 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 618.8 | 257.4 | 2.40× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 299,531.7 | 124,599.3 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 652.7 | 271.5 | 2.40× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,178.0 | 905.5 | 2.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 643.8 | 267.6 | 2.41× faster |
| Array method: prod | 3 elements | 468.0 | 194.5 | 2.41× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 739.9 | 307.4 | 2.41× faster |
| multiply | 3 elements | 244.8 | 101.7 | 2.41× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 811.2 | 337.0 | 2.41× faster |
| Arguments: index tuple | 8 × 3, float64 | 991.5 | 411.5 | 2.41× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,564.6 | 649.2 | 2.41× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,617.6 | 1,086.0 | 2.41× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,184.3 | 905.3 | 2.41× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 140,066.0 | 57,999.7 | 2.41× faster |
| Arguments: take clip | 8 × 3, float64 | 730.7 | 302.5 | 2.42× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 147,832.3 | 61,099.7 | 2.42× faster |
| logical xor | 3 elements | 244.4 | 101.0 | 2.42× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 140,832.3 | 58,200.0 | 2.42× faster |
| 3D vector absolute value | pre-existing rows | 228.0 | 94.1 | 2.42× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,816.3 | 1,987.3 | 2.42× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 698.8 | 288.3 | 2.42× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,089.7 | 449.5 | 2.42× faster |
| bitwise and | 3 elements | 247.1 | 101.9 | 2.43× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 19,083.3 | 7,866.5 | 2.43× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,955.2 | 805.8 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 740.6 | 305.1 | 2.43× faster |
| logical or | 1,024 elements | 787.6 | 324.4 | 2.43× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 793.0 | 326.5 | 2.43× faster |
| full | 1,024 elements | 731.7 | 301.3 | 2.43× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 79,935.0 | 32,900.7 | 2.43× faster |
| diag | 3 elements | 751.5 | 309.2 | 2.43× faster |
| integer multiply | 3 elements, int64 | 246.1 | 101.3 | 2.43× faster |
| minimum | 3 elements | 253.0 | 104.1 | 2.43× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,575.4 | 647.7 | 2.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 2,300.0 | 2.43× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 95,851.4 | 39,321.8 | 2.44× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,604.1 | 657.7 | 2.44× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,434.6 | 1,407.7 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 861.5 | 353.0 | 2.44× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,879.0 | 769.0 | 2.44× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,105.3 | 861.4 | 2.44× faster |
| in-place mod | 1,024 elements | 2,200.0 | 900.0 | 2.44× faster |
| argmin | 1,024 elements | 1,141.2 | 466.7 | 2.45× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 476.3 | 194.8 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 403.1 | 164.8 | 2.45× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 693.8 | 283.6 | 2.45× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,105.0 | 860.0 | 2.45× faster |
| Contour: multiply row | 47 × 2, float64 | 661.0 | 270.0 | 2.45× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 742.2 | 303.1 | 2.45× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 4,900.0 | 2.45× faster |
| random.uniform | 1,024 elements | 4,868.1 | 1,987.5 | 2.45× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 661.3 | 269.9 | 2.45× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 79,635.3 | 32,500.7 | 2.45× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,660.2 | 1,901.2 | 2.45× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 79,768.7 | 32,534.0 | 2.45× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 96,731.4 | 39,447.7 | 2.45× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 616.0 | 251.2 | 2.45× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,068.6 | 7,769.6 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,167.0 | 475.3 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,064.9 | 1,248.1 | 2.46× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 155,399.0 | 63,199.7 | 2.46× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 747.7 | 303.9 | 2.46× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,460.8 | 999.8 | 2.46× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,854.5 | 1,159.7 | 2.46× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 734.8 | 298.4 | 2.46× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 79,568.7 | 32,300.7 | 2.46× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 19,040.9 | 7,727.5 | 2.46× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 103,843.3 | 42,139.5 | 2.46× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,668.5 | 1,082.5 | 2.47× faster |
| Output reuse: clip | 512 × 3, float64 | 1,794.5 | 727.7 | 2.47× faster |
| maximum | 3 elements | 254.3 | 103.1 | 2.47× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,380.0 | 1,370.0 | 2.47× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 26,763.1 | 10,825.3 | 2.47× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,271.4 | 2,132.0 | 2.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,656.1 | 1,882.8 | 2.47× faster |
| Output reuse: not equal | 512 × 3, float64 | 619.5 | 250.5 | 2.47× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 730.5 | 295.3 | 2.47× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 471.5 | 190.5 | 2.48× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 789.1 | 318.8 | 2.48× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 28,225.6 | 11,400.3 | 2.48× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 722.7 | 291.8 | 2.48× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,304,511.8 | 526,676.6 | 2.48× faster |
| integer less | 3 elements, int64 | 243.9 | 98.5 | 2.48× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,466.6 | 995.8 | 2.48× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 738.3 | 298.1 | 2.48× faster |
| operator.floordiv | 3 elements | 263.8 | 106.4 | 2.48× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 150,266.0 | 60,633.0 | 2.48× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 586.7 | 236.7 | 2.48× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 726.6 | 293.0 | 2.48× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 81,568.3 | 32,834.0 | 2.48× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,931.8 | 1,984.0 | 2.49× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 641.4 | 257.8 | 2.49× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 91,933.0 | 36,933.0 | 2.49× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,533.4 | 1,017.6 | 2.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 670.3 | 269.1 | 2.49× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 725.8 | 291.4 | 2.49× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 648.1 | 260.2 | 2.49× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,666.0 | 1,872.8 | 2.49× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,869.0 | 750.0 | 2.49× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,082.5 | 835.3 | 2.49× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 924,921.8 | 370,848.8 | 2.49× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,643.9 | 1,059.7 | 2.50× faster |
| result type | 3 elements | 173.5 | 69.5 | 2.50× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 91,933.0 | 36,833.0 | 2.50× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,898.4 | 760.0 | 2.50× faster |
| divmod | 3 elements | 546.8 | 218.7 | 2.50× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,000.0 | 800.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,447.2 | 978.1 | 2.50× faster |
| integer operator.remainder | 3 elements, int64 | 263.4 | 105.3 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 644.1 | 257.4 | 2.50× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 499.5 | 2.50× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,882.0 | 752.0 | 2.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,937.1 | 1,972.5 | 2.50× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 18,866.5 | 7,533.3 | 2.50× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,938.6 | 773.7 | 2.51× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 681.3 | 271.9 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 689.4 | 275.0 | 2.51× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 9,966.7 | 3,973.6 | 2.51× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.0 | 1,140.0 | 2.51× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 96,845.4 | 38,601.7 | 2.51× faster |
| mean: empty rows | 10,000 elements | 7,987.2 | 3,182.2 | 2.51× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,230.0 | 490.0 | 2.51× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,995.9 | 3,980.9 | 2.51× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 971.0 | 386.5 | 2.51× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 295,345.4 | 117,520.6 | 2.51× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 82,368.7 | 32,767.3 | 2.51× faster |
| bitwise xor | 3 elements | 254.9 | 101.4 | 2.52× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 157,732.3 | 62,699.7 | 2.52× faster |
| integer equal | 3 elements, int64 | 241.9 | 96.1 | 2.52× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,847.4 | 1,129.8 | 2.52× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 738.7 | 293.0 | 2.52× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 950.0 | 376.5 | 2.52× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,913.8 | 758.5 | 2.52× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 722,096.3 | 286,132.0 | 2.52× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 81,635.3 | 32,334.0 | 2.52× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 1,288.0 | 510.0 | 2.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 728.1 | 288.3 | 2.53× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 596.1 | 235.9 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,848.9 | 1,127.4 | 2.53× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,808.2 | 1,111.0 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,818.0 | 1,113.7 | 2.53× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 657.4 | 259.8 | 2.53× faster |
| Arguments: diag offset | 512 × 3, float64 | 760.0 | 300.0 | 2.53× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,885,464.2 | 744,137.6 | 2.53× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 973.0 | 384.0 | 2.53× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 81,768.7 | 32,267.3 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,064.5 | 1,208.6 | 2.54× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 976.5 | 385.0 | 2.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 660.1 | 260.2 | 2.54× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 93,599.3 | 36,833.3 | 2.54× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 585.9 | 230.5 | 2.54× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 651.6 | 256.3 | 2.54× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 965.0 | 379.5 | 2.54× faster |
| integer add | 3 elements, int64 | 257.7 | 101.3 | 2.54× faster |
| integer greater | 3 elements, int64 | 242.4 | 95.2 | 2.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,584.0 | 1,014.8 | 2.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 718.7 | 282.0 | 2.55× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 20,233.2 | 7,933.3 | 2.55× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 976.0 | 382.5 | 2.55× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.0 | 267.2 | 2.55× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 584.4 | 228.9 | 2.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,800.5 | 2.55× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 8,746.2 | 3,422.7 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 669.1 | 261.7 | 2.56× faster |
| bool | scalar 1,024 | 182.2 | 71.3 | 2.56× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,982.1 | 5,072.9 | 2.56× faster |
| integer less equal | 3 elements, int64 | 240.7 | 94.0 | 2.56× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 9,027.1 | 3,523.9 | 2.56× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,037.5 | 405.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,463.7 | 960.9 | 2.56× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 289,515.9 | 112,901.5 | 2.56× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 669.1 | 260.9 | 2.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 694.5 | 270.7 | 2.57× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,420.6 | 943.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 728.5 | 283.6 | 2.57× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 293,351.1 | 114,040.6 | 2.57× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 593.0 | 230.5 | 2.57× faster |
| Arguments: take wrap | 8 × 3, float64 | 758.2 | 294.5 | 2.57× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 4,023.8 | 1,561.9 | 2.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,844.5 | 1,103.9 | 2.58× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,662.2 | 1,807.1 | 2.58× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 298,916.2 | 115,856.4 | 2.58× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,853.5 | 1,880.8 | 2.58× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,200.0 | 465.0 | 2.58× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 432.0 | 167.2 | 2.58× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 13,136.7 | 5,081.9 | 2.58× faster |
| round.decimals | 3 elements | 1,719.5 | 665.0 | 2.59× faster |
| operator.divmod | 3 elements | 567.6 | 219.5 | 2.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,834.0 | 1,095.3 | 2.59× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,449.3 | 946.5 | 2.59× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,446.2 | 558.7 | 2.59× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 4,042.8 | 1,561.9 | 2.59× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 4,042.9 | 1,561.9 | 2.59× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 13,209.5 | 5,100.1 | 2.59× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,364.6 | 1,684.8 | 2.59× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 8,738.4 | 3,372.7 | 2.59× faster |
| transpose | 1 × 3 | 316.7 | 122.2 | 2.59× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,080.7 | 417.0 | 2.59× faster |
| diagonal | 1 × 3 | 507.5 | 195.7 | 2.59× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 4,038.1 | 1,557.1 | 2.59× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 126,832.3 | 48,899.5 | 2.59× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 295,390.7 | 113,882.3 | 2.59× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 588,813.6 | 227,005.2 | 2.59× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 13,000.3 | 5,009.2 | 2.60× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,668.5 | 1,028.1 | 2.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 692.6 | 266.8 | 2.60× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 13,027.5 | 5,018.3 | 2.60× faster |
| transpose | 16 × 64 | 315.0 | 121.2 | 2.60× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 13,209.4 | 5,082.0 | 2.60× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 27,733.0 | 10,666.7 | 2.60× faster |
| bool | scalar 3 | 184.8 | 71.0 | 2.60× faster |
| Arguments: interp boundaries | 8 elements | 935.5 | 359.5 | 2.60× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 20,380.4 | 7,831.7 | 2.60× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,168.8 | 50,013.2 | 2.60× faster |
| Arguments: diag offset | 8 × 3, float64 | 709.2 | 272.5 | 2.60× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,887.1 | 725.0 | 2.60× faster |
| equal | 3 elements | 248.1 | 95.2 | 2.61× faster |
| not equal | 3 elements | 247.5 | 94.9 | 2.61× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 601.9 | 230.9 | 2.61× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 128,578.8 | 49,284.7 | 2.61× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,852,997.0 | 1,476,391.0 | 2.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,918.5 | 3,417.2 | 2.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,281.7 | 874.2 | 2.61× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 310,916.6 | 119,091.3 | 2.61× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 597.6 | 228.9 | 2.61× faster |
| full like | 1,024 elements | 864.7 | 331.0 | 2.61× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,450.2 | 555.0 | 2.61× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 601.2 | 229.7 | 2.62× faster |
| where | 3 elements | 479.0 | 183.0 | 2.62× faster |
| reshape | 3 elements | 523.0 | 199.7 | 2.62× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,696.5 | 1,029.8 | 2.62× faster |
| diagonal | 32 × 32 | 507.7 | 193.7 | 2.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 653.1 | 249.2 | 2.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,966.1 | 3,421.1 | 2.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,807.5 | 3,741.8 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 584.0 | 222.7 | 2.62× faster |
| greater | 3 elements | 249.8 | 95.2 | 2.62× faster |
| Arguments: tile reps | 512 × 3, float64 | 7,399.9 | 2,820.0 | 2.62× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,672.0 | 1,018.3 | 2.62× faster |
| shape | 1,024 elements | 182.5 | 69.5 | 2.63× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,591.9 | 1,748.3 | 2.63× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,356.5 | 1,658.5 | 2.63× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 298,606.2 | 113,664.6 | 2.63× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,935.0 | 1,876.2 | 2.63× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,982.1 | 1,133.6 | 2.63× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 950.0 | 2.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 721.1 | 273.8 | 2.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,612.9 | 992.2 | 2.63× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,914.0 | 726.0 | 2.64× faster |
| Contour: bound column add | 40 × 2, float64 | 341.5 | 129.5 | 2.64× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 13,236.7 | 5,018.3 | 2.64× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,906,679.4 | 722,854.8 | 2.64× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 618.4 | 234.4 | 2.64× faster |
| logical xor | 1,024 elements | 853.4 | 323.2 | 2.64× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 653.9 | 247.7 | 2.64× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 426.5 | 161.5 | 2.64× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 132,539.8 | 50,183.0 | 2.64× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,940.4 | 5,656.8 | 2.64× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 63,465.0 | 24,025.3 | 2.64× faster |
| integer operator.absolute | 3 elements, int64 | 231.9 | 87.7 | 2.64× faster |
| ones | 1,024 elements | 819.7 | 310.0 | 2.64× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,894.8 | 1,094.8 | 2.64× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 10,887.6 | 4,114.8 | 2.65× faster |
| integer operator.invert | 3 elements, int64 | 233.6 | 88.3 | 2.65× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,545.7 | 961.4 | 2.65× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,284.4 | 1,239.9 | 2.65× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,891.3 | 1,091.2 | 2.65× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 291,727.8 | 110,011.5 | 2.65× faster |
| greater equal | 3 elements | 249.0 | 93.9 | 2.65× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 13,309.4 | 5,018.3 | 2.65× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 26,700.0 | 10,066.7 | 2.65× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,155.0 | 435.0 | 2.66× faster |
| around.decimals | 3 elements | 1,752.0 | 659.2 | 2.66× faster |
| count nonzero | 128 values, packed bool | 196.3 | 73.7 | 2.66× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,689.5 | 1,010.6 | 2.66× faster |
| 3D vector component-wise division | pre-existing rows | 259.3 | 97.4 | 2.66× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,747.4 | 1,031.6 | 2.66× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,193.0 | 822.8 | 2.67× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 900.0 | 2.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,174.3 | 3,439.9 | 2.67× faster |
| Arguments: array dtype | 512 × 3, int64 | 87,199.3 | 32,694.8 | 2.67× faster |
| integer operator.bitwise and | 3 elements, int64 | 269.7 | 101.1 | 2.67× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,049.5 | 2.67× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 5,041.6 | 1,889.0 | 2.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,663.0 | 621.7 | 2.67× faster |
| shape | 3 elements | 184.0 | 68.7 | 2.68× faster |
| integer operator.negative | 3 elements, int64 | 234.6 | 87.6 | 2.68× faster |
| 3D vector component-wise multiplication | pre-existing rows | 272.2 | 101.7 | 2.68× faster |
| 2D vector component-wise division | pre-existing rows | 258.8 | 96.6 | 2.68× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 31,075.8 | 11,587.7 | 2.68× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,381.5 | 1,633.5 | 2.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,963.3 | 1,104.7 | 2.68× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 610.9 | 227.3 | 2.69× faster |
| integer not equal | 3 elements, int64 | 253.3 | 94.2 | 2.69× faster |
| operator.right shift | 3 elements | 263.7 | 98.0 | 2.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,146.6 | 3,397.3 | 2.69× faster |
| 3D vector negation | pre-existing rows | 249.3 | 92.6 | 2.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,193.0 | 1,185.6 | 2.69× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,576.0 | 956.0 | 2.69× faster |
| less equal | 3 elements | 253.7 | 94.1 | 2.70× faster |
| Arguments: sort axis | 512 × 3, float64 | 26,749.8 | 9,919.9 | 2.70× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,912.0 | 709.0 | 2.70× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,091.3 | 775.5 | 2.70× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,910.6 | 1,079.0 | 2.70× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,586.0 | 587.7 | 2.70× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,324.6 | 1,602.5 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,185.6 | 1,180.1 | 2.70× faster |
| Output reuse: hypot | 8 × 3, float64 | 413.7 | 153.2 | 2.70× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,859.2 | 687.5 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,950.4 | 1,089.9 | 2.71× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,095.5 | 774.0 | 2.71× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,716.7 | 633.3 | 2.71× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 125,846,095.5 | 46,337,086.7 | 2.72× faster |
| round | 1,024 elements | 830.0 | 305.3 | 2.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,443.4 | 1,266.4 | 2.72× faster |
| integer greater equal | 3 elements, int64 | 255.6 | 94.0 | 2.72× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 32,562.3 | 11,972.4 | 2.72× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,715.0 | 2,100.0 | 2.72× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 5,063.5 | 1,860.5 | 2.72× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,449.5 | 900.0 | 2.72× faster |
| eye | 32 × 32 | 1,019.7 | 374.5 | 2.72× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,573.3 | 944.7 | 2.72× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,959.4 | 1,086.3 | 2.72× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,355.6 | 1,598.0 | 2.73× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 10,300.0 | 3,771.4 | 2.73× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 10,342.9 | 3,785.7 | 2.73× faster |
| arange: integer step | 10,000 elements | 3,415.0 | 1,249.2 | 2.73× faster |
| 2D vector negation | pre-existing rows | 250.4 | 91.6 | 2.73× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 10,314.3 | 3,771.4 | 2.73× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,496.8 | 547.0 | 2.74× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.7 | 97.1 | 2.74× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,700.0 | 620.9 | 2.74× faster |
| 3D vector subtraction | pre-existing rows | 264.5 | 96.6 | 2.74× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 10,328.6 | 3,771.4 | 2.74× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 299,564.9 | 109,376.7 | 2.74× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,937.1 | 707.0 | 2.74× faster |
| eye | 2 × 2 | 750.2 | 273.7 | 2.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,980.1 | 1,086.7 | 2.74× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 535.8 | 195.2 | 2.74× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 26,266.7 | 9,566.7 | 2.75× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 302,601.5 | 110,205.3 | 2.75× faster |
| Output reuse: take | 8 × 3, float64 | 1,018.2 | 370.7 | 2.75× faster |
| less | 3 elements | 259.5 | 94.4 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| integer operator.subtract | 3 elements, int64 | 265.2 | 96.4 | 2.75× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,669.5 | 2,061.5 | 2.75× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 13,538.3 | 4,922.1 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,014.9 | 1,096.1 | 2.75× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,407.0 | 511.5 | 2.75× faster |
| trace | 1 × 3 | 746.2 | 271.2 | 2.75× faster |
| integer operator.multiply | 3 elements, int64 | 266.1 | 96.7 | 2.75× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,251.6 | 50,571.5 | 2.75× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,357.6 | 1,581.5 | 2.76× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 595.3 | 216.0 | 2.76× faster |
| Arguments: reshape copy | 8 × 3, float64 | 736.7 | 267.0 | 2.76× faster |
| integer operator.add | 3 elements, int64 | 265.9 | 96.3 | 2.76× faster |
| 2D vector subtraction | pre-existing rows | 264.9 | 95.8 | 2.76× faster |
| integer divmod | 3 elements, int64 | 562.1 | 203.3 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,245.0 | 1,173.5 | 2.77× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 26,366.3 | 9,533.3 | 2.77× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 26,366.7 | 9,533.3 | 2.77× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 176,592.6 | 63,822.7 | 2.77× faster |
| around | 1,024 elements | 984.8 | 355.8 | 2.77× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 31,838.7 | 11,497.2 | 2.77× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 140,874.6 | 50,860.8 | 2.77× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 26,233.3 | 9,466.7 | 2.77× faster |
| operator.left shift | 3 elements | 267.6 | 96.5 | 2.77× faster |
| trace | 32 × 32 | 761.5 | 274.5 | 2.77× faster |
| operator.xor | 3 elements | 267.7 | 96.4 | 2.78× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| Arguments: interp period | 512 elements | 9,429.9 | 3,390.0 | 2.78× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 293.5 | 105.5 | 2.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,150.0 | 1,850.0 | 2.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,452.8 | 1,239.9 | 2.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 714.9 | 256.6 | 2.79× faster |
| Arguments: full array fill | 512 × 3, float64 | 2,035.0 | 730.0 | 2.79× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 714.5 | 256.3 | 2.79× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,361.0 | 8,017.8 | 2.79× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,454.5 | 8,049.6 | 2.79× faster |
| integer operator.not equal | 3 elements, int64 | 266.3 | 95.5 | 2.79× faster |
| 2D vector component-wise multiplication | pre-existing rows | 267.6 | 95.9 | 2.79× faster |
| Array protocol: pickle | 3 int64 elements | 3,999.5 | 1,432.7 | 2.79× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 900.0 | 322.0 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,135.6 | 1,120.3 | 2.80× faster |
| remainder | 1,024 elements | 4,882.3 | 1,744.1 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 179,735.1 | 64,120.9 | 2.80× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,814.0 | 1,002.5 | 2.81× faster |
| mod | 1,024 elements | 4,927.3 | 1,755.1 | 2.81× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,628.8 | 1,646.8 | 2.81× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 80,966.3 | 28,800.0 | 2.81× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 14,327.6 | 5,091.1 | 2.81× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 76,932.7 | 27,333.0 | 2.81× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 712.9 | 253.1 | 2.82× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 275,255.5 | 97,720.3 | 2.82× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,897.3 | 1,736.5 | 2.82× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 77,299.7 | 27,400.0 | 2.82× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 14,300.3 | 5,063.8 | 2.82× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 77,232.7 | 27,333.3 | 2.83× faster |
| flip | 3 elements | 348.5 | 123.3 | 2.83× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 853.7 | 301.7 | 2.83× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,365.3 | 1,539.8 | 2.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,815.4 | 3,461.4 | 2.84× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,584.5 | 558.8 | 2.84× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 35,540,255.7 | 12,528,324.7 | 2.84× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,100.0 | 740.0 | 2.84× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,062.5 | 726.7 | 2.84× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,860.0 | 1,710.2 | 2.84× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,592.0 | 1,614.7 | 2.84× faster |
| clip | 1,024 elements | 1,711.9 | 602.0 | 2.84× faster |
| flip | 1,024 elements | 348.5 | 122.5 | 2.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.5 | 1,000.0 | 2.85× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,368.4 | 1,180.0 | 2.85× faster |
| vecdot | 1,024 elements | 846.5 | 296.5 | 2.85× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,383.1 | 1,882.5 | 2.86× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 294,316.7 | 102,891.5 | 2.86× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 277,863.9 | 97,051.3 | 2.86× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,596.9 | 556.7 | 2.87× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,601.0 | 556.7 | 2.88× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,358.6 | 1,515.5 | 2.88× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,322.1 | 1,502.8 | 2.88× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,812.4 | 977.2 | 2.88× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,180.0 | 410.0 | 2.88× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 5,154.6 | 1,790.9 | 2.88× faster |
| arange | 1,024 elements | 625.6 | 217.1 | 2.88× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,874.6 | 1,691.0 | 2.88× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,078.5 | 720.7 | 2.88× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,610.3 | 556.7 | 2.89× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,614.4 | 557.7 | 2.89× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 5,191.0 | 1,790.9 | 2.90× faster |
| 3D vector addition | pre-existing rows | 279.3 | 96.3 | 2.90× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,642.3 | 566.3 | 2.90× faster |
| squeeze | 1 × 3 | 240.0 | 82.8 | 2.90× faster |
| copy | 3 elements | 301.2 | 103.7 | 2.90× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,675.0 | 1,610.0 | 2.90× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,514.0 | 1,209.5 | 2.91× faster |
| Array method: sum | 1,024 elements | 512.1 | 176.2 | 2.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 11,885.6 | 4,085.6 | 2.91× faster |
| fliplr | 1,024 elements | 280.7 | 96.5 | 2.91× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 473.0 | 162.5 | 2.91× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 18,630.9 | 6,400.5 | 2.91× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 295,938.9 | 101,649.7 | 2.91× faster |
| fliplr | 3 elements | 281.7 | 96.8 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,319.6 | 796.5 | 2.91× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 11,900.0 | 4,085.7 | 2.91× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 430,297.4 | 147,679.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,750.0 | 2.91× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,625.8 | 557.7 | 2.91× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,551.2 | 1,217.7 | 2.92× faster |
| 2D vector addition | pre-existing rows | 278.8 | 95.6 | 2.92× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,347.6 | 1,490.5 | 2.92× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,880.9 | 2,700.0 | 2.92× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 89,033.0 | 30,466.7 | 2.92× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 11,985.7 | 4,100.0 | 2.92× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,170.0 | 400.0 | 2.93× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 11,871.4 | 4,057.0 | 2.93× faster |
| floor divide | 1,024 elements | 5,080.5 | 1,736.2 | 2.93× faster |
| integer operator.greater | 3 elements, int64 | 266.5 | 90.9 | 2.93× faster |
| integer operator.equal | 3 elements, int64 | 266.6 | 90.9 | 2.93× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,063.9 | 6,158.6 | 2.93× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 11,942.9 | 4,071.3 | 2.93× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 14,427.5 | 4,918.3 | 2.93× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,525.6 | 1,201.8 | 2.93× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 12,114.3 | 4,128.6 | 2.93× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 8,038.1 | 2,738.1 | 2.94× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,300.0 | 1,123.8 | 2.94× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,658.6 | 1,584.0 | 2.94× faster |
| sort | 3 elements, non-monotonic | 614.0 | 208.8 | 2.94× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 468.5 | 159.2 | 2.94× faster |
| integer operator.greater equal | 3 elements, int64 | 278.5 | 94.6 | 2.94× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 11,985.6 | 4,071.4 | 2.94× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,114.1 | 4,114.3 | 2.94× faster |
| integer operator.less | 3 elements, int64 | 267.1 | 90.7 | 2.95× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 14,464.0 | 4,909.2 | 2.95× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,684,668.4 | 571,756.0 | 2.95× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,109.4 | 2,410.0 | 2.95× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,414.2 | 1,495.2 | 2.95× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,144.6 | 726.3 | 2.95× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,959.7 | 1,001.8 | 2.95× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.5 | 1,100.0 | 2.96× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 278,990.8 | 94,366.0 | 2.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,323.2 | 1,462.2 | 2.96× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 8,004.7 | 2,704.7 | 2.96× faster |
| squared distance | 1,024 elements | 1,253.7 | 423.4 | 2.96× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 235,865.4 | 79,641.8 | 2.96× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,171.4 | 2,757.1 | 2.96× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,396.3 | 1,483.0 | 2.96× faster |
| frombuffer.offset | 1,024 elements | 435.5 | 146.7 | 2.97× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 395.2 | 133.0 | 2.97× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,377.0 | 1,472.5 | 2.97× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,119.7 | 713.0 | 2.97× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 11,548.3 | 3,883.1 | 2.97× faster |
| frombuffer.offset | 3 elements | 439.5 | 147.8 | 2.97× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,294.8 | 1,443.8 | 2.97× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,190.0 | 400.0 | 2.98× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,576.2 | 1,538.1 | 2.98× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,308.5 | 1,111.5 | 2.98× faster |
| Arguments: argsort axis | 512 × 3, float64 | 28,029.8 | 9,415.0 | 2.98× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,481.0 | 1,504.8 | 2.98× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 8,071.4 | 2,709.5 | 2.98× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,204.7 | 2,416.7 | 2.98× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,643.0 | 1,557.3 | 2.98× faster |
| integer operator.less equal | 3 elements, int64 | 270.7 | 90.7 | 2.98× faster |
| intp | scalar 1,024 | 209.0 | 70.0 | 2.99× faster |
| unique: return index | 512 elements | 9,080.1 | 3,040.0 | 2.99× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 4,342.8 | 1,452.4 | 2.99× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 7,861.9 | 2,628.6 | 2.99× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,525.2 | 20,232.4 | 2.99× faster |
| intp | scalar 3 | 211.0 | 70.5 | 2.99× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,736.0 | 580.0 | 2.99× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,818.0 | 607.0 | 3.00× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 237,065.6 | 79,081.8 | 3.00× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,366.5 | 1,456.5 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| int64 | scalar 3 | 210.7 | 70.3 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,386.8 | 1,462.3 | 3.00× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,750.0 | 583.3 | 3.00× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 8,960.7 | 2,985.7 | 3.00× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 13,570.9 | 4,518.5 | 3.00× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 8,142.8 | 2,709.5 | 3.01× faster |
| int64 | scalar 1,024 | 210.5 | 70.0 | 3.01× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 292,992.8 | 97,397.4 | 3.01× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,048.5 | 348.5 | 3.01× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 277,182.5 | 92,102.2 | 3.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,428.5 | 1,471.4 | 3.01× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,758.4 | 583.4 | 3.01× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,348.1 | 778.9 | 3.01× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 14,709.5 | 4,872.9 | 3.02× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 8,672.0 | 2,870.7 | 3.02× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,332.5 | 1,102.3 | 3.02× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 399.2 | 132.0 | 3.02× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 30,366.7 | 10,033.3 | 3.03× faster |
| array equal | 1,024 elements | 1,132.2 | 374.0 | 3.03× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,031.7 | 340.7 | 3.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,571.4 | 1,509.5 | 3.03× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,331.2 | 439.6 | 3.03× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 30,499.7 | 10,066.7 | 3.03× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,058.7 | 2,989.1 | 3.03× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,120.5 | 699.5 | 3.03× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,384.0 | 1,446.0 | 3.03× faster |
| array equiv | 1,024 elements | 1,348.2 | 444.2 | 3.03× faster |
| vecdot | 3 elements | 420.5 | 138.5 | 3.04× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,849.5 | 3,900.0 | 3.04× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,005.0 | 330.8 | 3.04× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 30,700.0 | 10,100.0 | 3.04× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,793.0 | 589.5 | 3.04× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,344.0 | 1,427.7 | 3.04× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,582.9 | 1,505.8 | 3.04× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 30,566.7 | 10,033.3 | 3.05× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 8,849.3 | 2,903.9 | 3.05× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 89,299.7 | 29,300.0 | 3.05× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,100.0 | 2,657.1 | 3.05× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 235,625.6 | 77,281.8 | 3.05× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,552.5 | 1,164.7 | 3.05× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 2,915.4 | 955.4 | 3.05× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 25,788.0 | 8,450.3 | 3.05× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,308.2 | 1,084.0 | 3.05× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,157.9 | 707.0 | 3.05× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,466.7 | 1,461.9 | 3.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,268.0 | 742.2 | 3.06× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,231.8 | 730.0 | 3.06× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 298,177.4 | 97,508.2 | 3.06× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,341.0 | 1,091.7 | 3.06× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,665.0 | 544.0 | 3.06× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 19,137.4 | 6,250.0 | 3.06× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 30,433.3 | 9,933.3 | 3.06× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 19,162.4 | 6,250.0 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,134.4 | 696.1 | 3.07× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 273,317.7 | 89,107.7 | 3.07× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 30,366.3 | 9,900.0 | 3.07× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,250.5 | 6,274.0 | 3.07× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,050.0 | 3,600.0 | 3.07× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 30,600.0 | 9,966.7 | 3.07× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 300,127.0 | 97,748.1 | 3.07× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 19,350.0 | 6,299.9 | 3.07× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 2,987.7 | 972.3 | 3.07× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,212.5 | 6,250.0 | 3.07× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 30,433.3 | 9,900.0 | 3.07× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 237,145.6 | 77,121.8 | 3.07× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,427.9 | 1,438.8 | 3.08× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 16,474.9 | 5,350.0 | 3.08× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 803,254.8 | 260,738.2 | 3.08× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,503.0 | 1,136.5 | 3.08× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,940.0 | 953.8 | 3.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 25,825.6 | 8,375.1 | 3.08× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 58,699.7 | 19,033.0 | 3.08× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,368.7 | 1,415.7 | 3.09× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,366.8 | 1,091.0 | 3.09× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 2,981.5 | 966.2 | 3.09× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 25,813.1 | 8,362.6 | 3.09× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 19,099.9 | 6,187.5 | 3.09× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,474.0 | 477.5 | 3.09× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,733.0 | 18,033.3 | 3.09× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 19,162.5 | 6,200.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,066.5 | 2,932.1 | 3.09× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,866.3 | 18,066.7 | 3.09× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 273,812.2 | 88,509.9 | 3.09× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 88,899.7 | 28,733.3 | 3.09× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,744.0 | 563.0 | 3.10× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,249.9 | 6,212.4 | 3.10× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,374.9 | 6,250.0 | 3.10× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 25,788.0 | 8,312.7 | 3.10× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,220.7 | 715.7 | 3.10× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,866.5 | 2,857.5 | 3.10× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,103.1 | 1,000.0 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,131.3 | 686.7 | 3.10× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 2,935.4 | 944.6 | 3.11× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,289.0 | 1,058.0 | 3.11× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,307.1 | 742.1 | 3.11× faster |
| diff | 1,024 elements | 1,630.0 | 524.0 | 3.11× faster |
| amin | 1,024 elements | 1,000.9 | 321.7 | 3.11× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,044.7 | 656.7 | 3.11× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 59,366.3 | 19,066.7 | 3.11× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 89,599.3 | 28,766.3 | 3.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,577.1 | 3,073.9 | 3.12× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,150.0 | 690.0 | 3.12× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,601.8 | 514.0 | 3.12× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,345.0 | 1,073.3 | 3.12× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,121.5 | 1,001.5 | 3.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 9,237.2 | 2,963.7 | 3.12× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,279.0 | 1,051.0 | 3.12× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,032.9 | 2,895.0 | 3.12× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,115.4 | 998.4 | 3.12× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 276,638.9 | 88,620.4 | 3.12× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 844,762.3 | 270,498.7 | 3.12× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,941.5 | 941.5 | 3.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,227.9 | 2,948.9 | 3.13× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,033.8 | 969.2 | 3.13× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,065.1 | 340.0 | 3.13× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,027.0 | 1,604.6 | 3.13× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 90,333.0 | 28,833.3 | 3.13× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,350.0 | 750.0 | 3.13× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,114.2 | 674.5 | 3.13× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 276,401.2 | 88,171.7 | 3.13× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,859.0 | 593.0 | 3.13× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 89,066.3 | 28,400.0 | 3.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,062.2 | 2,888.7 | 3.14× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,872.1 | 1,553.0 | 3.14× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,355.1 | 750.0 | 3.14× faster |
| Arguments: fromiter count | 512 Python integers | 6,940.0 | 2,210.0 | 3.14× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 2,990.8 | 952.3 | 3.14× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 295,155.4 | 93,945.8 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 89,099.7 | 28,333.3 | 3.14× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 297,679.3 | 94,657.8 | 3.14× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 89,199.3 | 28,333.3 | 3.15× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 595,812.8 | 189,077.7 | 3.15× faster |
| broadcast arrays | 1,024 elements | 925.0 | 293.5 | 3.15× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,060.0 | 970.8 | 3.15× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 2,992.3 | 949.2 | 3.15× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,773.1 | 562.0 | 3.15× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,495.8 | 1,108.0 | 3.16× faster |
| Output reuse: remainder | 8 × 3, float64 | 419.7 | 132.7 | 3.16× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 55,766.3 | 17,633.3 | 3.16× faster |
| hstack | 1,024 elements | 1,314.5 | 415.2 | 3.17× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 55,933.3 | 17,666.3 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 58,933.0 | 18,600.0 | 3.17× faster |
| Arguments: full like array fill | 8 × 3, float64 | 558.7 | 176.3 | 3.17× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,121.5 | 984.6 | 3.17× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,889.6 | 1,541.5 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,007.1 | 632.4 | 3.17× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,350.0 | 1,054.5 | 3.18× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 59,099.7 | 18,600.0 | 3.18× faster |
| Arguments: full dtype | 8 × 3, int64 | 618.5 | 194.5 | 3.18× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 352.2 | 110.7 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,277.7 | 1,029.0 | 3.19× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,945.1 | 610.0 | 3.19× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,787.0 | 560.0 | 3.19× faster |
| repeat | 1,024 elements | 1,976.5 | 618.0 | 3.20× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 428,350.2 | 133,883.2 | 3.20× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,354.9 | 5,106.2 | 3.20× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 9,200.0 | 2,870.0 | 3.21× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,639.0 | 511.0 | 3.21× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,607.7 | 1,124.0 | 3.21× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,311.7 | 1,031.5 | 3.21× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,047.7 | 949.2 | 3.21× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,484.9 | 5,130.0 | 3.21× faster |
| Output reuse: amax | 512 × 3, float64 | 8,508.4 | 2,647.2 | 3.21× faster |
| Output reuse: floor divide | 8 × 3, float64 | 427.5 | 133.0 | 3.21× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,217.7 | 999.8 | 3.22× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 320.0 | 3.22× faster |
| logical not | 1,024 elements | 671.0 | 208.3 | 3.22× faster |
| fromiter | 1,024 elements | 14,162.0 | 4,396.0 | 3.22× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,047.7 | 635.6 | 3.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 3,500.0 | 3.23× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 783.2 | 242.2 | 3.23× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,793.0 | 553.0 | 3.24× faster |
| Array protocol: iter | 3 int64 elements | 454.3 | 139.9 | 3.25× faster |
| ones like | 1,024 elements | 1,025.2 | 315.7 | 3.25× faster |
| random.rand | 3 elements | 452.3 | 139.3 | 3.25× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,984.9 | 2,150.0 | 3.25× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 400.0 | 3.25× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,976.0 | 608.0 | 3.25× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,781.0 | 548.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.5 | 600.0 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,214.5 | 988.7 | 3.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,265.7 | 696.1 | 3.25× faster |
| Array method: max | 3 elements | 366.3 | 112.5 | 3.26× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,646.5 | 505.5 | 3.26× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,009.0 | 616.4 | 3.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,070.7 | 634.4 | 3.26× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 836.7 | 256.3 | 3.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,251.6 | 688.3 | 3.27× faster |
| broadcast arrays | 3 elements | 935.2 | 285.7 | 3.27× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,697.5 | 6,016.0 | 3.27× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,259.4 | 689.9 | 3.28× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,159.7 | 354.0 | 3.28× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,723.8 | 2,357.1 | 3.28× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,062.0 | 628.7 | 3.28× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,255.9 | 687.5 | 3.28× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,661.0 | 505.0 | 3.29× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 10,482.9 | 3,185.0 | 3.29× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 917,095.0 | 278,531.7 | 3.29× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 261,406.0 | 79,302.0 | 3.30× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 273,373.5 | 82,914.1 | 3.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,269.2 | 687.1 | 3.30× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 51,536.8 | 15,601.7 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 17,964.3 | 5,434.2 | 3.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,159.4 | 653.1 | 3.31× faster |
| Array method: min | 3 elements | 367.0 | 111.0 | 3.31× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 848.4 | 256.2 | 3.31× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 26,825.6 | 8,100.1 | 3.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.5 | 3,200.0 | 3.31× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 277,293.3 | 83,620.1 | 3.32× faster |
| Output reuse: logical not | 512 × 3, float64 | 877.2 | 264.5 | 3.32× faster |
| amax | 1,024 elements | 1,068.5 | 322.2 | 3.32× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,136.2 | 342.5 | 3.32× faster |
| 3D vector addition | indexed row, tuple as right operand | 518.2 | 156.2 | 3.32× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,538.0 | 463.5 | 3.32× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 489.2 | 147.3 | 3.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,158.2 | 649.6 | 3.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,030.0 | 310.0 | 3.32× faster |
| cumprod | 1,024 elements | 4,357.9 | 1,311.3 | 3.32× faster |
| Array method: sum | 3 elements | 360.5 | 108.3 | 3.33× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 280,734.3 | 84,264.1 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 52,321.2 | 15,689.1 | 3.33× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 25,475.6 | 7,637.6 | 3.34× faster |
| Array method: all | 1,024 elements | 787.8 | 236.1 | 3.34× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 278,789.1 | 83,520.1 | 3.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,176.6 | 651.6 | 3.34× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 258,126.0 | 77,221.8 | 3.34× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,628.0 | 487.0 | 3.34× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,327.5 | 994.5 | 3.35× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,894.0 | 566.0 | 3.35× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,542.8 | 2,252.4 | 3.35× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 845.3 | 252.3 | 3.35× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,481.5 | 1,039.3 | 3.35× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,595.2 | 2,266.6 | 3.35× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 947,961.3 | 282,698.7 | 3.35× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,855.8 | 4,127.9 | 3.36× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 3,300.0 | 3.36× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,164.2 | 1,238.0 | 3.36× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,091.8 | 621.9 | 3.36× faster |
| stack | 1,024 elements | 1,820.3 | 541.1 | 3.36× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,649.0 | 490.0 | 3.37× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 508.0 | 150.9 | 3.37× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,329.0 | 989.0 | 3.37× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 278,707.0 | 82,780.3 | 3.37× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,776.1 | 2,309.5 | 3.37× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,393,584.2 | 710,895.4 | 3.37× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,143.1 | 1,230.3 | 3.37× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,034.2 | 604.0 | 3.37× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,590.4 | 2,252.4 | 3.37× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 856.3 | 253.9 | 3.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,317.2 | 687.1 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.5 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.37× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 7,752.3 | 2,295.2 | 3.38× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,536.7 | 1,046.7 | 3.38× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,219.0 | 656.5 | 3.38× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 19,024.9 | 5,625.0 | 3.38× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,817.0 | 537.0 | 3.38× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,086.7 | 1,207.7 | 3.38× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 854.7 | 252.3 | 3.39× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,264.7 | 963.7 | 3.39× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,234.0 | 954.0 | 3.39× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,952.0 | 575.5 | 3.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,087.5 | 5,625.0 | 3.39× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,887.1 | 556.0 | 3.39× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,112.4 | 5,625.0 | 3.40× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,886.0 | 555.0 | 3.40× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,267.7 | 961.5 | 3.40× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,582.0 | 59,605.5 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,466.2 | 725.0 | 3.40× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,237.4 | 5,650.0 | 3.40× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,348,824.6 | 689,795.6 | 3.41× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,252.7 | 954.7 | 3.41× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,011.0 | 590.0 | 3.41× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,750.0 | 1,100.0 | 3.41× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,808.0 | 530.0 | 3.41× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,966.7 | 576.5 | 3.41× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,262.1 | 1,542.0 | 3.41× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,278.7 | 960.2 | 3.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 3,600.0 | 3.42× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 2,795.6 | 817.0 | 3.42× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,058.5 | 601.5 | 3.42× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 19,037.4 | 5,562.5 | 3.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,450.0 | 1,300.0 | 3.42× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 13,732.5 | 4,011.7 | 3.42× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 862.5 | 251.9 | 3.42× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,013.0 | 588.0 | 3.42× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,585.0 | 1,630.0 | 3.43× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,804.0 | 526.5 | 3.43× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 504.9 | 147.3 | 3.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,750.5 | 3.43× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 515.2 | 150.3 | 3.43× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,382.5 | 986.5 | 3.43× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,723.8 | 2,252.3 | 3.43× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,237.4 | 5,600.0 | 3.44× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 368,537.4 | 107,239.2 | 3.44× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,901.1 | 553.0 | 3.44× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,299.9 | 5,612.5 | 3.44× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,113.6 | 1,196.0 | 3.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.5 | 3,400.0 | 3.44× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 7,704.7 | 2,238.1 | 3.44× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,742.0 | 506.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,257.7 | 945.2 | 3.45× faster |
| identity | 32 × 32 | 1,398.7 | 405.8 | 3.45× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 47,905.9 | 13,895.6 | 3.45× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,411.1 | 988.8 | 3.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 272,678.2 | 78,903.4 | 3.46× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,379.0 | 977.5 | 3.46× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 518.3 | 149.9 | 3.46× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,844.0 | 533.0 | 3.46× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 522.2 | 150.9 | 3.46× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,300.0 | 3.46× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,299.9 | 5,574.9 | 3.46× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,167.2 | 914.5 | 3.46× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 281,704.8 | 81,267.3 | 3.47× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,232.3 | 932.0 | 3.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 1,700.0 | 3.47× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,156,472.8 | 333,137.8 | 3.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 277,923.8 | 80,027.0 | 3.47× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 210,840.8 | 60,689.7 | 3.47× faster |
| 2D vector cross product | pre-existing rows | 334.2 | 96.2 | 3.47× faster |
| 3D vector addition | indexed row, tuple as left operand | 522.2 | 150.3 | 3.47× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 21,132.8 | 6,080.0 | 3.48× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 281,487.5 | 80,938.5 | 3.48× faster |
| 2D vector addition | indexed row, tuple as right operand | 505.3 | 145.2 | 3.48× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,424.7 | 57,528.4 | 3.48× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 509.5 | 146.2 | 3.48× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,003.6 | 575.0 | 3.48× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,211.5 | 921.2 | 3.49× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,499.7 | 15,900.0 | 3.49× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,995.7 | 57,576.8 | 3.49× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,405.2 | 975.2 | 3.49× faster |
| Arguments: full like dtype | 8 × 3, int64 | 777.0 | 222.5 | 3.49× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,230.5 | 637.9 | 3.50× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 279,859.5 | 79,967.9 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.5 | 1,000.0 | 3.50× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 280,164.9 | 79,987.6 | 3.50× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,633.0 | 15,866.7 | 3.51× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,666.3 | 15,866.7 | 3.51× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,799.7 | 15,900.0 | 3.51× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 441,398.4 | 125,721.4 | 3.51× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,645.7 | 468.4 | 3.51× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 984.9 | 280.0 | 3.52× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 55,466.3 | 15,766.3 | 3.52× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,261.3 | 927.0 | 3.52× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,032.1 | 577.4 | 3.52× faster |
| rollaxis | 16 × 64 | 504.7 | 143.2 | 3.52× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,945.8 | 3,672.7 | 3.52× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,567.2 | 2,145.7 | 3.53× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 55,733.0 | 15,800.0 | 3.53× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,211.7 | 627.0 | 3.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.5 | 3,400.0 | 3.53× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 55,533.0 | 15,733.3 | 3.53× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,861.0 | 527.0 | 3.53× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 14,733.3 | 4,166.7 | 3.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 55,633.3 | 15,733.3 | 3.54× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,300.0 | 3.54× faster |
| ix | 3 elements | 1,639.9 | 463.3 | 3.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 3,300.0 | 3.55× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 220.0 | 3.55× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 275,484.1 | 77,675.1 | 3.55× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,329.0 | 938.3 | 3.55× faster |
| 2D vector addition | indexed row, tuple as left operand | 524.4 | 147.8 | 3.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,080.5 | 585.9 | 3.55× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 83,066.3 | 23,366.3 | 3.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,991.8 | 559.8 | 3.56× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,204.5 | 338.5 | 3.56× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 83,066.3 | 23,333.3 | 3.56× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 13,173.0 | 3,700.1 | 3.56× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,139.0 | 881.5 | 3.56× faster |
| rollaxis | 1 × 3 | 514.7 | 144.5 | 3.56× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 359,207.4 | 100,822.2 | 3.56× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,519.2 | 987.7 | 3.56× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 1,973.9 | 553.9 | 3.56× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 13,218.5 | 3,709.1 | 3.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,977.0 | 554.7 | 3.56× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 83,066.3 | 23,299.7 | 3.57× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,143.5 | 881.0 | 3.57× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,112.5 | 870.7 | 3.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,972.7 | 551.6 | 3.58× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,650.5 | 1,300.0 | 3.58× faster |
| radians | 1,024 elements | 1,180.4 | 329.7 | 3.58× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,579.9 | 1,000.0 | 3.58× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,912.0 | 534.0 | 3.58× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 363,647.6 | 101,522.0 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,306.2 | 364.4 | 3.58× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 13,009.4 | 3,627.4 | 3.59× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,054.6 | 293.8 | 3.59× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,357.5 | 935.0 | 3.59× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,320.1 | 924.3 | 3.59× faster |
| nonzero | 1,024 elements | 2,321.2 | 646.0 | 3.59× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,961.0 | 545.7 | 3.59× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 1,971.1 | 548.4 | 3.59× faster |
| rad2deg | 1,024 elements | 1,188.4 | 330.6 | 3.59× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 530.4 | 147.5 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,482.8 | 690.2 | 3.60× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 14,391.3 | 4,000.1 | 3.60× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,867.0 | 1,352.7 | 3.60× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 200,816.8 | 55,792.9 | 3.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,699.5 | 750.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.5 | 500.0 | 3.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,072.3 | 575.4 | 3.60× faster |
| array equiv | 3 elements | 1,070.7 | 297.2 | 3.60× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,977.8 | 548.8 | 3.60× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,219,952.4 | 338,498.0 | 3.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 3,550.0 | 3.61× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 83,899.3 | 23,266.7 | 3.61× faster |
| degrees | 1,024 elements | 1,186.5 | 328.9 | 3.61× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,349.3 | 650.8 | 3.61× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,334.5 | 923.2 | 3.61× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,486.0 | 688.3 | 3.61× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,188.3 | 605.9 | 3.61× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,929.0 | 534.0 | 3.61× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,033.0 | 6,098.6 | 3.61× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,928.1 | 533.4 | 3.62× faster |
| flatnonzero | 3 elements | 748.0 | 206.8 | 3.62× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 84,066.0 | 23,233.3 | 3.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,135.0 | 590.0 | 3.62× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,186.0 | 603.9 | 3.62× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,194.2 | 605.9 | 3.62× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,984.4 | 547.7 | 3.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.63× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,262.7 | 899.5 | 3.63× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 198,331.0 | 54,663.2 | 3.63× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,254.7 | 897.0 | 3.63× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 134,483.2 | 37,060.8 | 3.63× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 528.9 | 145.7 | 3.63× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,959.7 | 539.8 | 3.63× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,140.4 | 4,720.8 | 3.63× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,182.4 | 600.4 | 3.63× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 40,025.9 | 11,002.7 | 3.64× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 27,063.1 | 7,437.6 | 3.64× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 13,309.4 | 3,654.6 | 3.64× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 544.5 | 149.5 | 3.64× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 84,766.0 | 23,266.7 | 3.64× faster |
| ix | 1,024 elements | 1,715.2 | 470.8 | 3.64× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 397,497.2 | 109,059.2 | 3.64× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,246.9 | 615.6 | 3.65× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,370.3 | 648.4 | 3.66× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,900.5 | 519.7 | 3.66× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,293.5 | 626.7 | 3.66× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 13,318.5 | 3,636.5 | 3.66× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,961.0 | 535.0 | 3.67× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 391,208.2 | 106,702.2 | 3.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,531.6 | 54,678.0 | 3.67× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,216.5 | 876.5 | 3.67× faster |
| Arguments: ones dtype | 8 × 3, int64 | 605.7 | 165.0 | 3.67× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,979.1 | 539.0 | 3.67× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 27,013.1 | 7,350.1 | 3.68× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 27,200.6 | 7,400.1 | 3.68× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,219,707.4 | 603,676.6 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 539.2 | 146.6 | 3.68× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 2,146.7 | 583.5 | 3.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.0 | 610.1 | 3.68× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,314.5 | 628.9 | 3.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,345.7 | 636.7 | 3.68× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 25,663.1 | 6,962.8 | 3.69× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 201,271.5 | 54,601.4 | 3.69× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,227.0 | 603.1 | 3.69× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 203,556.0 | 55,126.1 | 3.69× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 14,899.7 | 4,033.3 | 3.69× faster |
| identity | 2 × 2 | 1,116.0 | 302.0 | 3.70× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,659.9 | 990.0 | 3.70× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,104.7 | 839.2 | 3.70× faster |
| Contour: assign row | 40 × 2, float64 | 185.0 | 50.0 | 3.70× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 38,640.8 | 10,435.2 | 3.70× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 392,928.2 | 106,102.2 | 3.70× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 551.1 | 148.8 | 3.70× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 91,866.0 | 24,800.0 | 3.70× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,059.3 | 555.5 | 3.71× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 27,213.1 | 7,337.6 | 3.71× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 198,187.7 | 53,435.6 | 3.71× faster |
| array equal | 3 elements | 847.7 | 228.5 | 3.71× faster |
| full | 3 elements | 489.0 | 131.8 | 3.71× faster |
| dot | 3 elements | 353.4 | 95.2 | 3.71× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 200,476.8 | 53,926.3 | 3.72× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,240.0 | 602.2 | 3.72× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 26,063.1 | 7,000.2 | 3.72× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 26,075.6 | 7,000.1 | 3.73× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,808.2 | 32,153.2 | 3.73× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,535.5 | 412.0 | 3.73× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,209.5 | 324.3 | 3.73× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 197,738.9 | 53,009.6 | 3.73× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,694.0 | 454.0 | 3.73× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 120,607.9 | 32,304.4 | 3.73× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,936.5 | 518.5 | 3.73× faster |
| Output reuse: round | 8 × 3, float64 | 659.2 | 176.5 | 3.74× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,789.5 | 479.0 | 3.74× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 202,206.5 | 54,041.8 | 3.74× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 198,888.0 | 53,153.1 | 3.74× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,128.5 | 836.0 | 3.74× faster |
| Output reuse: minimum | 8 × 3, float64 | 341.5 | 91.2 | 3.74× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,703.0 | 455.0 | 3.74× faster |
| Output reuse: fmin | 8 × 3, float64 | 360.2 | 96.2 | 3.74× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,201,047.6 | 587,596.6 | 3.75× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,039.5 | 544.1 | 3.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,474.6 | 658.6 | 3.76× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 4,275.1 | 1,137.5 | 3.76× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,590.0 | 423.0 | 3.76× faster |
| Output reuse: divide | 8 × 3, float64 | 332.7 | 88.5 | 3.76× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 29,950.6 | 7,963.2 | 3.76× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,898.3 | 55,502.1 | 3.76× faster |
| Output reuse: fmax | 8 × 3, float64 | 360.5 | 95.8 | 3.76× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 600.0 | 3.77× faster |
| full like | 3 elements | 614.2 | 163.0 | 3.77× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,148.5 | 835.5 | 3.77× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,681.0 | 446.0 | 3.77× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 886.0 | 235.0 | 3.77× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,963.6 | 53,818.4 | 3.77× faster |
| deg2rad | 1,024 elements | 1,237.5 | 328.0 | 3.77× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 418.1 | 110.7 | 3.78× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,095.0 | 290.0 | 3.78× faster |
| Output reuse: maximum | 8 × 3, float64 | 341.7 | 90.5 | 3.78× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,035.5 | 539.0 | 3.78× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 2,408.4 | 637.5 | 3.78× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,390.2 | 897.3 | 3.78× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 122,133.0 | 32,312.6 | 3.78× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 123,129.0 | 32,563.6 | 3.78× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,189.7 | 843.2 | 3.78× faster |
| Output reuse: copysign | 8 × 3, float64 | 356.0 | 94.0 | 3.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 620.0 | 3.79× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,287.7 | 867.2 | 3.79× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,525.0 | 402.0 | 3.79× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,663.7 | 53,136.3 | 3.80× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,320.4 | 1,927.5 | 3.80× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,222.5 | 848.2 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.5 | 500.0 | 3.80× faster |
| 2D vector subtraction | existing row, tuple as right operand | 447.5 | 117.7 | 3.80× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,644.8 | 52,780.9 | 3.80× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,907,408.6 | 501,597.0 | 3.80× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 19,160.7 | 5,035.3 | 3.81× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 418.3 | 109.9 | 3.81× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 26,413.0 | 6,937.6 | 3.81× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 9,189.9 | 2,410.0 | 3.81× faster |
| Output reuse: subtract | 8 × 3, float64 | 337.7 | 88.5 | 3.82× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 885.5 | 232.0 | 3.82× faster |
| distance | 1,024 elements | 1,734.1 | 454.3 | 3.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,546.9 | 667.2 | 3.82× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,131.5 | 820.3 | 3.82× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,149.0 | 824.5 | 3.82× faster |
| dot | 1,024 elements | 793.6 | 207.7 | 3.82× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 122,288.1 | 31,965.9 | 3.83× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 196,195.6 | 51,239.1 | 3.83× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 3,481.9 | 909.1 | 3.83× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 2,062.7 | 538.5 | 3.83× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 255,849.7 | 66,769.4 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,177.2 | 827.8 | 3.84× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,890.7 | 492.5 | 3.84× faster |
| Output reuse: add | 8 × 3, float64 | 345.7 | 90.0 | 3.84× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,702.0 | 443.0 | 3.84× faster |
| ptp | 3 elements | 1,371.5 | 356.7 | 3.84× faster |
| 2D vector dot product | pre-existing rows | 369.0 | 95.8 | 3.85× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 123,802.1 | 32,124.4 | 3.85× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 260,949.3 | 67,623.2 | 3.86× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,311.7 | 1,892.5 | 3.86× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,922.0 | 497.0 | 3.87× faster |
| Output reuse: multiply | 8 × 3, float64 | 342.2 | 88.5 | 3.87× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 194,878.8 | 50,322.4 | 3.87× faster |
| 2D vector subtraction | existing row, tuple as left operand | 429.3 | 110.8 | 3.87× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 256,848.5 | 66,242.7 | 3.88× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,021.6 | 521.3 | 3.88× faster |
| normalize | 1,024 elements | 1,871.1 | 482.3 | 3.88× faster |
| unique: return counts | 512 elements | 7,650.1 | 1,970.0 | 3.88× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,896.7 | 1,003.2 | 3.88× faster |
| Output reuse: prod | 512 × 3, float64 | 4,275.2 | 1,100.0 | 3.89× faster |
| diff | 3 elements | 1,379.7 | 354.8 | 3.89× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,057,662.0 | 271,885.6 | 3.89× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 42,052.3 | 10,808.9 | 3.89× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 121,731.3 | 31,288.6 | 3.89× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,643.7 | 422.0 | 3.90× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 442.7 | 113.6 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,717.2 | 696.9 | 3.90× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,472.3 | 634.0 | 3.90× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,341.8 | 600.4 | 3.90× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.5 | 500.0 | 3.90× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 212,838.6 | 54,479.6 | 3.91× faster |
| Array method: any | 3 elements | 750.3 | 192.0 | 3.91× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 442.9 | 113.3 | 3.91× faster |
| 3D vector dot product | pre-existing rows | 375.2 | 95.9 | 3.91× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,426.5 | 364.4 | 3.91× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 192,830.4 | 49,251.9 | 3.92× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,954.8 | 499.3 | 3.92× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 438.6 | 112.0 | 3.92× faster |
| Output reuse: any | 512 × 3, float64 | 4,879.7 | 1,245.7 | 3.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,359.4 | 602.0 | 3.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,350.8 | 599.2 | 3.92× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,180.0 | 1,320.0 | 3.92× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,074,562.2 | 273,825.8 | 3.92× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,254.3 | 319.5 | 3.93× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 328,679.1 | 83,699.0 | 3.93× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 194,585.4 | 49,541.9 | 3.93× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 121,879.8 | 30,973.9 | 3.93× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 258,914.0 | 65,794.6 | 3.94× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,717.0 | 49,218.9 | 3.94× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 351,958.0 | 89,399.4 | 3.94× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,260.0 | 320.0 | 3.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 1,600.0 | 3.94× faster |
| 2D vector addition | existing row, tuple as right operand | 452.9 | 115.0 | 3.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 429.1 | 108.9 | 3.94× faster |
| unique: return index | 8 elements | 2,915.1 | 740.0 | 3.94× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,679.0 | 425.0 | 3.95× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,413.8 | 48,690.4 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,432.1 | 614.1 | 3.96× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 21,469.0 | 5,418.6 | 3.96× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,573.5 | 649.2 | 3.96× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,904.6 | 732.3 | 3.97× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 478,856.6 | 120,699.2 | 3.97× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,230.0 | 310.0 | 3.97× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 440.4 | 110.9 | 3.97× faster |
| Arguments: full like shape | 8 × 3, float64 | 801.0 | 201.5 | 3.98× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,101.5 | 780.0 | 3.98× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,030.2 | 2,270.2 | 3.98× faster |
| take | 3 elements | 733.0 | 184.3 | 3.98× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,777.5 | 446.5 | 3.98× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 20,487.9 | 5,146.1 | 3.98× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 443.5 | 111.1 | 3.99× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 2,984.6 | 747.7 | 3.99× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,885,500.2 | 722,355.0 | 3.99× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,698.5 | 674.6 | 4.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,406.3 | 601.6 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,660.0 | 415.0 | 4.00× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,040.1 | 510.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.5 | 900.0 | 4.00× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,927.7 | 730.8 | 4.01× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,927.7 | 729.2 | 4.01× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 369,517.6 | 92,019.4 | 4.02× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 2,010.5 | 500.5 | 4.02× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,464.2 | 1,608.2 | 4.02× faster |
| Output reuse: all | 512 × 3, float64 | 5,025.5 | 1,249.5 | 4.02× faster |
| 2D vector addition | existing row, tuple as left operand | 445.6 | 110.8 | 4.02× faster |
| Arguments: ones like shape | 8 × 3, float64 | 810.2 | 201.0 | 4.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,536.4 | 628.9 | 4.03× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 530.0 | 4.04× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 230,398.4 | 57,039.6 | 4.04× faster |
| Output reuse: right shift | 8 × 3, int64 | 400.0 | 99.0 | 4.04× faster |
| interp.unordered | 3 elements | 586.3 | 145.0 | 4.04× faster |
| inner | 1,024 elements | 976.5 | 241.2 | 4.05× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 190,505.2 | 47,053.9 | 4.05× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,029.2 | 747.7 | 4.05× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,002.7 | 494.2 | 4.05× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 402.2 | 99.3 | 4.05× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 405.5 | 100.0 | 4.05× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 194,663.7 | 47,997.9 | 4.06× faster |
| flatnonzero | 1,024 elements | 2,647.2 | 652.2 | 4.06× faster |
| array | 1,024 elements | 18,522.9 | 4,561.3 | 4.06× faster |
| inner | 3 elements | 506.0 | 124.5 | 4.06× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,419.4 | 47,095.4 | 4.06× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 12,480.0 | 3,069.9 | 4.07× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 402.5 | 99.0 | 4.07× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,050.8 | 3,942.6 | 4.07× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 812.5 | 199.5 | 4.07× faster |
| Output reuse: left shift | 8 × 3, int64 | 404.5 | 99.2 | 4.08× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,669.9 | 1,145.0 | 4.08× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,564.6 | 47,186.9 | 4.08× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 6,716.4 | 1,645.7 | 4.08× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 2,433.4 | 595.8 | 4.08× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,791.0 | 46,406.6 | 4.09× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 520.0 | 4.10× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 190,350.2 | 46,470.4 | 4.10× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,590.7 | 1,363.8 | 4.10× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,976.9 | 726.1 | 4.10× faster |
| Arguments: index range | 8 × 3, float64 | 1,416.5 | 345.5 | 4.10× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| 3D vector addition | existing row, tuple as left operand | 463.2 | 113.0 | 4.10× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.5 | 500.0 | 4.10× faster |
| 3D vector subtraction | existing row, tuple as right operand | 456.3 | 111.3 | 4.10× faster |
| interp | 3 elements | 584.8 | 142.5 | 4.10× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 223,458.4 | 54,379.6 | 4.11× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,434.7 | 1,565.5 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 3D vector subtraction | existing row, tuple as left operand | 464.1 | 112.9 | 4.11× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,904,240.0 | 705,755.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 850.5 | 4.12× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 6,495.7 | 1,577.5 | 4.12× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,452.8 | 838.0 | 4.12× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,635.0 | 880.0 | 4.13× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,430.2 | 1,556.0 | 4.13× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,328.4 | 1,531.0 | 4.13× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 212,218.8 | 51,259.6 | 4.14× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,484.7 | 1,565.5 | 4.14× faster |
| Arguments: isclose atol | 512 × 3, float64 | 11,019.9 | 2,660.0 | 4.14× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 8,772.4 | 2,115.5 | 4.15× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 2,989.2 | 720.0 | 4.15× faster |
| 3D vector addition | existing row, tuple as right operand | 465.1 | 112.0 | 4.15× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,113.8 | 749.2 | 4.16× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,376.0 | 812.2 | 4.16× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,128.2 | 752.5 | 4.16× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 11,044.9 | 2,649.9 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 599.5 | 4.17× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,824.7 | 8,827.9 | 4.17× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,940.4 | 464.9 | 4.17× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,632.0 | 391.0 | 4.17× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,385.7 | 331.7 | 4.18× faster |
| squared length | 1,024 elements | 831.0 | 198.8 | 4.18× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.7 | 237.0 | 4.18× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 489,191.1 | 116,922.1 | 4.18× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 420.8 | 100.5 | 4.19× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 2,938.4 | 701.5 | 4.19× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 530.0 | 4.19× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,147.9 | 4,092.0 | 4.19× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 4,350.0 | 1,037.5 | 4.19× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 37,159.7 | 8,848.9 | 4.20× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| matmul | 1,024 elements | 886.1 | 210.7 | 4.20× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 8,162.2 | 1,940.5 | 4.21× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 240.0 | 4.21× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,082.6 | 732.0 | 4.21× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,040.0 | 721.5 | 4.21× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 192,146.2 | 45,605.7 | 4.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,741.1 | 650.4 | 4.21× faster |
| integer divide | 1,024 elements, int64 | 1,197.9 | 284.2 | 4.22× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,464.7 | 1,532.2 | 4.22× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 190,030.1 | 45,014.0 | 4.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 196,324.4 | 46,462.2 | 4.23× faster |
| stack | 3 elements | 1,309.1 | 309.8 | 4.23× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 3,536.5 | 836.4 | 4.23× faster |
| integer true divide | 1,024 elements, int64 | 1,208.0 | 285.6 | 4.23× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 2,587.8 | 610.7 | 4.24× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 8,980.4 | 2,115.5 | 4.25× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,185.0 | 279.0 | 4.25× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,620.0 | 381.2 | 4.25× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,078.2 | 44,916.6 | 4.25× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 384,417.9 | 90,280.8 | 4.26× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,553.0 | 364.0 | 4.27× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 450.0 | 4.27× faster |
| Output reuse: amin | 512 × 3, float64 | 8,521.7 | 1,996.5 | 4.27× faster |
| broadcast shapes | 1,024 elements | 921.0 | 215.0 | 4.28× faster |
| Output reuse: not equal | 8 × 3, float64 | 361.0 | 84.3 | 4.28× faster |
| broadcast shapes | 3 elements | 927.7 | 216.2 | 4.29× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,440,530.6 | 335,717.8 | 4.29× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,130.0 | 495.0 | 4.30× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,716.2 | 44,780.6 | 4.30× faster |
| Output reuse: radians | 512 × 3, float64 | 1,649.0 | 383.0 | 4.31× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,668.7 | 44,976.3 | 4.31× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.0 | 260.0 | 4.31× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 8,611.9 | 1,999.0 | 4.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 1,600.0 | 4.31× faster |
| Output reuse: stack | 8 × 3, float64 | 1,571.2 | 364.2 | 4.31× faster |
| cumsum | 1,024 elements | 4,699.0 | 1,087.7 | 4.32× faster |
| Output reuse: greater | 8 × 3, float64 | 345.7 | 80.0 | 4.32× faster |
| Output reuse: greater equal | 8 × 3, float64 | 345.7 | 80.0 | 4.32× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,349.2 | 1,236.9 | 4.32× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 44,741.2 | 10,320.2 | 4.34× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 13,729.9 | 3,165.0 | 4.34× faster |
| Output reuse: equal | 8 × 3, float64 | 369.0 | 85.0 | 4.34× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,087.8 | 1,172.0 | 4.34× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 185,999.7 | 42,780.7 | 4.35× faster |
| operator.matmul | 1,024 elements | 865.0 | 198.7 | 4.35× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,801.3 | 5,005.9 | 4.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,220.6 | 280.2 | 4.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 3,600.0 | 4.36× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,091.4 | 1,166.7 | 4.36× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,720.0 | 1,309.9 | 4.37× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 185,185.7 | 42,381.2 | 4.37× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 417,428.6 | 95,502.0 | 4.37× faster |
| Output reuse: less | 8 × 3, float64 | 367.2 | 84.0 | 4.37× faster |
| linspace: dtype=int64 | 512 samples | 3,980.0 | 910.0 | 4.37× faster |
| outer | 1,024 elements | 6,488.7 | 1,482.7 | 4.38× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 191,969.3 | 43,807.5 | 4.38× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,445,990.6 | 329,857.8 | 4.38× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 525,272.4 | 119,822.8 | 4.38× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 180.0 | 4.39× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 116,486.1 | 26,527.5 | 4.39× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,119.4 | 1,164.9 | 4.39× faster |
| hstack | 3 elements | 914.6 | 208.0 | 4.40× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,935.0 | 440.0 | 4.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 189,928.7 | 43,155.0 | 4.40× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,245.9 | 4,371.5 | 4.40× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 403,388.4 | 91,621.8 | 4.40× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,740.7 | 1,758.0 | 4.40× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 1,931.5 | 438.0 | 4.41× faster |
| Output reuse: less equal | 8 × 3, float64 | 351.7 | 79.8 | 4.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 3,163.1 | 716.9 | 4.41× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 190.0 | 4.42× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 114,106.1 | 25,778.7 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 12,219.9 | 2,750.0 | 4.44× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 180.0 | 4.44× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,800.0 | 405.0 | 4.44× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 351,827.2 | 79,021.6 | 4.45× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 20,513.9 | 4,603.0 | 4.46× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 8,393.7 | 1,882.5 | 4.46× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 505,706.6 | 113,375.8 | 4.46× faster |
| Arguments: allclose atol | 512 × 3, float64 | 12,269.9 | 2,750.0 | 4.46× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 496.5 | 111.2 | 4.46× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 1,913.0 | 428.2 | 4.47× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,752.0 | 392.0 | 4.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,201.0 | 3,400.0 | 4.47× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,074.6 | 2,924.3 | 4.47× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 9,394.9 | 2,098.0 | 4.48× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,951.8 | 40,403.2 | 4.48× faster |
| meshgrid | two 32-element vectors | 7,928.3 | 1,769.7 | 4.48× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,490.3 | 555.5 | 4.48× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,921.0 | 1,542.7 | 4.49× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 354,567.4 | 78,961.6 | 4.49× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,022.6 | 1,118.0 | 4.49× faster |
| Array protocol: iter | 1,024 int64 elements | 23,166.8 | 5,155.8 | 4.49× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,097.2 | 41,804.7 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.5 | 500.0 | 4.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,900.0 | 2,850.5 | 4.53× faster |
| around | 3 elements | 781.5 | 172.5 | 4.53× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,226.2 | 490.6 | 4.54× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,613.3 | 40,013.4 | 4.54× faster |
| Arguments: searchsorted right | 8 elements | 735.5 | 162.0 | 4.54× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 107,236.1 | 23,556.5 | 4.55× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 113,376.1 | 24,904.1 | 4.55× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,668.4 | 41,435.7 | 4.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 2,700.0 | 4.56× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 49,676.6 | 10,899.2 | 4.56× faster |
| integer operator.matmul | 3 elements, int64 | 461.5 | 101.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: argmax | 8 × 3, float64 | 687.0 | 150.2 | 4.57× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 8,223.4 | 1,798.5 | 4.57× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,301.8 | 5,750.8 | 4.57× faster |
| squared length | 3 elements | 413.9 | 90.5 | 4.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 3,300.0 | 4.58× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,990.9 | 44,979.7 | 4.58× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,273.3 | 5,734.6 | 4.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,571.7 | 776.7 | 4.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 500.0 | 4.60× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 400.0 | 4.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 500.0 | 4.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.5 | 500.0 | 4.60× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 773.0 | 168.0 | 4.60× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,384.3 | 1,170.2 | 4.60× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,115.9 | 1,110.6 | 4.61× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 403,689.4 | 87,622.0 | 4.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 2,600.0 | 4.62× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,163.6 | 24,075.9 | 4.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,573.5 | 773.7 | 4.62× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 9,086.4 | 1,965.5 | 4.62× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| indices | 32 × 32 | 2,377.5 | 513.7 | 4.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,200.0 | 3,500.0 | 4.63× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 206,178.4 | 44,439.8 | 4.64× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,487.7 | 751.5 | 4.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,000.5 | 2,800.0 | 4.64× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 365,608.4 | 78,741.8 | 4.64× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 9,182.9 | 1,975.5 | 4.65× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 208,036.1 | 44,683.5 | 4.66× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,154.5 | 1,107.0 | 4.66× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,107,986.0 | 237,805.6 | 4.66× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 182,304.3 | 39,102.2 | 4.66× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,480.8 | 745.3 | 4.67× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,173.8 | 1,107.1 | 4.67× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,032.6 | 862.0 | 4.68× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 48,402.0 | 10,342.7 | 4.68× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,026.1 | 646.1 | 4.68× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,706.4 | 23,837.1 | 4.69× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 1,300.0 | 4.69× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,300.0 | 4.69× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 112,782.6 | 24,015.4 | 4.70× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,480.5 | 315.2 | 4.70× faster |
| 3D vector squared length | pre-existing rows | 411.8 | 87.6 | 4.70× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,087.5 | 4,697.1 | 4.70× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 170.0 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,639.0 | 772.5 | 4.71× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 181,355.2 | 38,444.6 | 4.72× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,095.5 | 442.7 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,479.3 | 312.5 | 4.73× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 959,099.8 | 202,444.2 | 4.74× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 5,138.7 | 1,084.2 | 4.74× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,983.0 | 38,358.6 | 4.74× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,013.1 | 5,687.6 | 4.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 181,604.9 | 38,222.7 | 4.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,625.0 | 762.0 | 4.76× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 26,925.6 | 5,650.1 | 4.77× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,150.0 | 1,500.0 | 4.77× faster |
| 2D vector squared length | pre-existing rows | 412.4 | 86.5 | 4.77× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 182,204.5 | 38,208.6 | 4.77× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,266.7 | 265.2 | 4.78× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 206,378.6 | 43,139.6 | 4.78× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,495.5 | 37,725.4 | 4.78× faster |
| integer true divide | 3 elements, int64 | 511.3 | 106.9 | 4.79× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 7,637.9 | 1,595.0 | 4.79× faster |
| moveaxis | 16 × 64 | 2,008.7 | 418.7 | 4.80× faster |
| zeros like: dtype=float | 512 elements | 960.0 | 200.1 | 4.80× faster |
| broadcast to | 3 elements | 1,643.7 | 342.5 | 4.80× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 113,051.9 | 23,545.2 | 4.80× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,761.8 | 37,424.9 | 4.80× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 183,617.9 | 38,220.9 | 4.80× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,025.6 | 5,625.1 | 4.80× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,116,626.6 | 232,345.6 | 4.81× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,583.4 | 37,340.9 | 4.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,720.1 | 38,980.7 | 4.82× faster |
| Output reuse: argmin | 8 × 3, float64 | 699.5 | 145.3 | 4.82× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 113,099.4 | 23,478.4 | 4.82× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 26,988.1 | 5,600.1 | 4.82× faster |
| ones | 3 elements | 547.0 | 113.4 | 4.82× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 24,858.5 | 5,151.6 | 4.83× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 185,140.7 | 38,365.4 | 4.83× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 206,518.6 | 42,759.8 | 4.83× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 113,438.4 | 23,481.6 | 4.83× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,970.3 | 1,028.1 | 4.83× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,129,046.8 | 233,505.4 | 4.84× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 446,530.4 | 92,222.0 | 4.84× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 5,094.9 | 1,050.9 | 4.85× faster |
| broadcast to | 1,024 elements | 1,636.5 | 337.5 | 4.85× faster |
| zeros like: dtype=int | 512 elements | 970.1 | 200.0 | 4.85× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 33,134.8 | 6,829.7 | 4.85× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 8,474.4 | 1,745.0 | 4.86× faster |
| matmul | 3 elements | 469.3 | 96.5 | 4.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,991.8 | 409.4 | 4.87× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 26,116.6 | 5,360.1 | 4.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 19,556.4 | 4,008.1 | 4.88× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,352,411.4 | 276,786.4 | 4.89× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,244.0 | 1,072.0 | 4.89× faster |
| moveaxis | 1 × 3 | 2,025.5 | 413.3 | 4.90× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,654.5 | 1,152.7 | 4.91× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 5,007.1 | 1,019.3 | 4.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,300.0 | 2,700.0 | 4.93× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,283,853.6 | 463,451.0 | 4.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 1,400.0 | 4.93× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,933.3 | 1,609.5 | 4.93× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 182,993.5 | 37,121.4 | 4.93× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 8,009.5 | 1,623.8 | 4.93× faster |
| isneginf | 1,024 elements | 1,213.7 | 246.0 | 4.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,350.5 | 2,500.0 | 4.94× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 8,190.4 | 1,657.1 | 4.94× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,288,893.8 | 462,170.8 | 4.95× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 37,985.8 | 7,661.7 | 4.96× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 39,925.3 | 8,050.2 | 4.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 2,500.0 | 4.96× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 8,152.3 | 1,642.9 | 4.96× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,070.0 | 1,020.0 | 4.97× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 211,538.8 | 42,479.8 | 4.98× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 113,421.1 | 22,732.2 | 4.99× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,326.4 | 1,066.7 | 4.99× faster |
| operator.matmul | 3 elements | 447.2 | 89.5 | 5.00× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,049.9 | 1,010.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 8,071.4 | 1,614.2 | 5.00× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,461.9 | 1,490.5 | 5.01× faster |
| argsort | 3 elements, non-monotonic | 908.8 | 181.2 | 5.01× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,476.1 | 1,490.5 | 5.02× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 177,563.3 | 35,392.2 | 5.02× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,640.2 | 1,122.6 | 5.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,772.7 | 750.7 | 5.03× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,495.2 | 1,490.5 | 5.03× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,618.7 | 321.7 | 5.03× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 206,458.6 | 40,999.8 | 5.04× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 113,679.3 | 22,563.2 | 5.04× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 2,500.0 | 5.04× faster |
| Arguments: unique options | 512 elements | 16,499.8 | 3,270.0 | 5.05× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,909.5 | 1,566.7 | 5.05× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 8,141.4 | 1,612.0 | 5.05× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 26,375.6 | 5,212.6 | 5.06× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,976.1 | 1,576.1 | 5.06× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,547.6 | 1,490.5 | 5.06× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 19,829.4 | 3,914.1 | 5.07× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 212,558.4 | 41,939.8 | 5.07× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,996.9 | 3,935.1 | 5.08× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,299.9 | 3,787.5 | 5.10× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,855.2 | 3,500.0 | 5.10× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,648.5 | 323.0 | 5.10× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 8,047.6 | 1,576.2 | 5.11× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,670.3 | 1,110.5 | 5.11× faster |
| integer divide | 3 elements, int64 | 518.5 | 101.5 | 5.11× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,648.0 | 322.5 | 5.11× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 19,100.0 | 3,737.5 | 5.11× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 182,739.5 | 35,747.5 | 5.11× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,072.0 | 991.2 | 5.12× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 9,643.7 | 1,882.0 | 5.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,150.0 | 1,200.0 | 5.13× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 19,237.5 | 3,749.9 | 5.13× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,653.3 | 322.3 | 5.13× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 19,049.9 | 3,712.5 | 5.13× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,285.0 | 250.0 | 5.14× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,782.1 | 735.5 | 5.14× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 18,999.9 | 3,687.5 | 5.15× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 178,286.3 | 34,589.7 | 5.15× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,444.0 | 1,056.2 | 5.15× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,087.4 | 3,700.0 | 5.16× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 27,025.6 | 5,237.6 | 5.16× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 19,162.5 | 3,712.5 | 5.16× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,174.9 | 3,712.5 | 5.16× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 5,310.6 | 1,028.1 | 5.17× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,101,061.4 | 599,256.4 | 5.17× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 27,000.5 | 5,212.6 | 5.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,150.5 | 800.0 | 5.19× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 177,521.5 | 34,157.4 | 5.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.5 | 750.0 | 5.20× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,822.5 | 735.0 | 5.20× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 11,112.7 | 2,129.0 | 5.22× faster |
| round | 3 elements | 712.3 | 136.4 | 5.22× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,294.9 | 1,014.1 | 5.22× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,890.5 | 744.0 | 5.23× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 29,180.6 | 5,580.2 | 5.23× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 64,566.4 | 12,345.8 | 5.23× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 33,573.2 | 6,417.1 | 5.23× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 340.0 | 5.24× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 210,078.6 | 40,059.8 | 5.24× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,419.0 | 461.2 | 5.24× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 5,073.8 | 964.9 | 5.26× faster |
| Arguments: index range | 512 × 3, float64 | 22,494.8 | 4,270.0 | 5.27× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 5,242.2 | 994.8 | 5.27× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,795.1 | 340.0 | 5.28× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 34,474.7 | 6,530.4 | 5.28× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,950,746.4 | 369,228.8 | 5.28× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,620.7 | 306.7 | 5.28× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,902.5 | 738.5 | 5.28× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,908.6 | 738.5 | 5.29× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,340.5 | 1,008.8 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 330.0 | 5.30× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,098,761.6 | 581,436.6 | 5.33× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,168.6 | 781.5 | 5.33× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 537,036.6 | 100,679.4 | 5.33× faster |
| tile | 1,024 elements | 2,261.2 | 423.7 | 5.34× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,058.0 | 947.4 | 5.34× faster |
| interp.unordered | 1,024 elements | 45,064.0 | 8,436.8 | 5.34× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 273,109.3 | 50,943.7 | 5.36× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,654.1 | 868.0 | 5.36× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,655.1 | 868.0 | 5.36× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 210,918.6 | 39,319.8 | 5.36× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,539.8 | 846.3 | 5.36× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,682.2 | 683.5 | 5.39× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,574,492.6 | 292,166.0 | 5.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,008,814.2 | 741,997.4 | 5.40× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,639.1 | 6,594.0 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 55,499.7 | 10,233.3 | 5.42× faster |
| linspace: dtype=bool | 512 samples | 3,580.0 | 660.1 | 5.42× faster |
| Array method: any | 1,024 elements | 937.2 | 172.7 | 5.43× faster |
| diagflat | 32 elements | 2,603.7 | 479.5 | 5.43× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 55,566.7 | 10,233.0 | 5.43× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 55,699.7 | 10,233.3 | 5.44× faster |
| Arguments: split axis | 512 × 3, float64 | 4,465.0 | 820.0 | 5.45× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 5,531.7 | 1,015.8 | 5.45× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 30,650.6 | 5,625.1 | 5.45× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,531.6 | 831.5 | 5.45× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 8,658.7 | 1,586.5 | 5.46× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 55,533.0 | 10,166.7 | 5.46× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,770.0 | 690.0 | 5.46× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 5,249.2 | 959.7 | 5.47× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,656.5 | 302.5 | 5.48× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,699.8 | 675.0 | 5.48× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 30,800.6 | 5,600.1 | 5.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,600.0 | 1,200.0 | 5.50× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,535,771.8 | 278,085.8 | 5.52× faster |
| Arguments: split axis | 8 × 3, float64 | 4,410.5 | 796.7 | 5.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 55,566.3 | 10,033.3 | 5.54× faster |
| split | 1,024 elements | 5,154.7 | 930.7 | 5.54× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 55,766.3 | 10,066.7 | 5.54× faster |
| array split | 1,024 elements | 4,428.7 | 799.0 | 5.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 55,466.3 | 10,000.0 | 5.55× faster |
| integer operator.true divide | 3 elements, int64 | 542.3 | 97.4 | 5.57× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 18,787.5 | 3,362.5 | 5.59× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,102,093.0 | 554,853.0 | 5.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,652.2 | 293.7 | 5.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 550.0 | 5.64× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,634.0 | 644.5 | 5.64× faster |
| ones like | 3 elements | 798.2 | 141.5 | 5.64× faster |
| nanmin | 1,024 elements, finite/NaN | 1,833.8 | 325.0 | 5.64× faster |
| Output reuse: stack | 512 × 3, float64 | 4,839.0 | 857.2 | 5.64× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,121,073.4 | 552,913.0 | 5.64× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 1,989.0 | 352.3 | 5.65× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 18,812.5 | 3,325.0 | 5.66× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 52,267.6 | 9,235.9 | 5.66× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 1,985.2 | 350.8 | 5.66× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 1,200.0 | 5.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,700.1 | 300.0 | 5.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,256.0 | 749.5 | 5.68× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,319.4 | 3,217.5 | 5.69× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 8,080.2 | 1,418.5 | 5.70× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,170.0 | 205.0 | 5.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 700.0 | 5.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 2,100.0 | 5.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.1 | 315.0 | 5.71× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,706.0 | 473.5 | 5.71× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 18,862.5 | 3,300.0 | 5.72× faster |
| searchsorted | 3 elements | 714.7 | 125.0 | 5.72× faster |
| meshgrid | two 3-element vectors | 7,166.3 | 1,253.3 | 5.72× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 164,234.7 | 28,718.3 | 5.72× faster |
| nanmax | 1,024 elements, finite/NaN | 1,852.0 | 323.7 | 5.72× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,761.5 | 307.5 | 5.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,050.5 | 2,100.0 | 5.74× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 18,874.9 | 3,287.5 | 5.74× faster |
| array split | 3 elements | 3,888.5 | 677.2 | 5.74× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 50,177.6 | 8,720.2 | 5.75× faster |
| all | 1,024 elements | 1,296.7 | 224.9 | 5.77× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,523,496.2 | 264,146.2 | 5.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,207.8 | 382.0 | 5.78× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 50,175.6 | 8,676.2 | 5.78× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,995.0 | 690.0 | 5.79× faster |
| Array protocol: contains | 1,024 int64 elements | 1,241.3 | 214.3 | 5.79× faster |
| split | 3 elements | 4,584.0 | 788.7 | 5.81× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,734.2 | 640.7 | 5.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| outer | 3 elements | 1,126.5 | 193.0 | 5.84× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 105,608.6 | 18,088.2 | 5.84× faster |
| isclose | 1,024 elements | 10,636.2 | 1,820.7 | 5.84× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,540,236.8 | 263,246.2 | 5.85× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,692.5 | 629.3 | 5.87× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 26,062.6 | 4,441.1 | 5.87× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,750.0 | 1,150.0 | 5.87× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,632.1 | 618.8 | 5.87× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 800.0 | 5.87× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.5 | 800.0 | 5.88× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,849.7 | 314.7 | 5.88× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 52,644.6 | 8,955.4 | 5.88× faster |
| linspace: dtype=int64 | 8 samples | 3,295.1 | 560.0 | 5.88× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 3,819.0 | 647.6 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.5 | 500.0 | 5.90× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 26,196.6 | 4,437.1 | 5.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 2,200.0 | 5.91× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,166.3 | 9,333.3 | 5.91× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 3,828.5 | 647.6 | 5.91× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,984.6 | 673.8 | 5.91× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,665.3 | 4,335.1 | 5.92× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 107,142.8 | 18,090.7 | 5.92× faster |
| argwhere | 1,024 elements | 3,461.2 | 583.7 | 5.93× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 59,966.3 | 10,100.0 | 5.94× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 6,312.4 | 1,061.4 | 5.95× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 55,166.7 | 9,266.7 | 5.95× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,199.7 | 9,266.3 | 5.96× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 7,024.5 | 1,179.0 | 5.96× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,640.3 | 4,300.0 | 5.96× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,467.5 | 581.5 | 5.96× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,325.5 | 221.5 | 5.98× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 295,526.2 | 49,341.0 | 5.99× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 55,133.0 | 9,200.0 | 5.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,660.1 | 610.0 | 6.00× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,770.9 | 2,126.0 | 6.01× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 106,598.6 | 17,679.4 | 6.03× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 33,680.8 | 5,580.0 | 6.04× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 98,162.0 | 16,260.2 | 6.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,300.0 | 2,700.0 | 6.04× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,597.5 | 264.5 | 6.04× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,945.5 | 652.7 | 6.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 2,050.0 | 6.05× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 297,446.2 | 49,061.0 | 6.06× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 76,654.1 | 12,638.3 | 6.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 2,500.0 | 6.08× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 103,650.4 | 17,035.7 | 6.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,350.5 | 1,700.0 | 6.09× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,913.8 | 478.5 | 6.09× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,955.8 | 647.8 | 6.11× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,604.8 | 590.3 | 6.11× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 1,700.0 | 6.12× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,435.3 | 4,320.1 | 6.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 2,500.0 | 6.12× faster |
| logical and: int64 / float scalar first | 576 elements | 1,054.7 | 172.3 | 6.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 800.0 | 6.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 800.0 | 6.12× faster |
| mean: empty rows | 576 elements | 4,912.5 | 802.0 | 6.13× faster |
| zeros like | 1,024 elements | 931.0 | 151.9 | 6.13× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,705.0 | 1,420.0 | 6.13× faster |
| expand dims | 1,024 elements | 1,211.7 | 197.2 | 6.14× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,360.3 | 4,290.0 | 6.14× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,935.4 | 476.9 | 6.15× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,121.2 | 182.0 | 6.16× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 600.0 | 6.17× faster |
| logical and: int64 / float scalar | 576 elements | 1,053.0 | 170.8 | 6.17× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 6,113.9 | 991.0 | 6.17× faster |
| expand dims | 3 elements | 1,193.0 | 193.0 | 6.18× faster |
| Array method: mean | 1,024 elements | 1,694.2 | 273.5 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 2,500.0 | 6.20× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 39,740.8 | 6,409.6 | 6.20× faster |
| logical and: int64 / int scalar first | 576 elements | 1,111.2 | 179.0 | 6.21× faster |
| coplanar: integer points | 10,000 elements | 75,600.4 | 12,165.6 | 6.21× faster |
| linspace: dtype=bool | 8 samples | 3,045.0 | 490.0 | 6.21× faster |
| random.uniform | 3 elements | 1,173.5 | 188.8 | 6.22× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 27,463.3 | 4,415.0 | 6.22× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 5,185.6 | 832.5 | 6.23× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,303.5 | 530.3 | 6.23× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,016.5 | 643.5 | 6.24× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 103,432.1 | 16,543.4 | 6.25× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,345.3 | 4,210.0 | 6.26× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 27,457.8 | 4,385.0 | 6.26× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 5,209.6 | 830.0 | 6.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,300.0 | 1,800.0 | 6.28× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 104,370.9 | 16,620.4 | 6.28× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 327,626.8 | 52,161.2 | 6.28× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 218,005.0 | 34,700.8 | 6.28× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,205.3 | 4,330.1 | 6.28× faster |
| logical and: int64 / int scalar | 576 elements | 1,123.2 | 178.7 | 6.28× faster |
| linalg.norm | 1,024 elements | 1,203.7 | 191.5 | 6.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,495.3 | 4,530.1 | 6.29× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 1,700.0 | 6.29× faster |
| isposinf | 1,024 elements | 1,530.2 | 243.0 | 6.30× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,332,735.0 | 370,208.6 | 6.30× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,688.1 | 743.5 | 6.31× faster |
| random.randint | 1,024 elements | 8,799.6 | 1,394.3 | 6.31× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,412.0 | 699.0 | 6.31× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,411.1 | 698.5 | 6.31× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,714.5 | 587.7 | 6.32× faster |
| allclose | 1,024 elements | 12,549.9 | 1,985.7 | 6.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 511,852.0 | 80,722.0 | 6.34× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,265.0 | 830.0 | 6.34× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,457.6 | 702.0 | 6.35× faster |
| Output reuse: clip | 8 × 3, float64 | 1,324.7 | 208.5 | 6.35× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,212.2 | 661.2 | 6.37× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,670.0 | 262.0 | 6.37× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,637.4 | 16,096.2 | 6.38× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,676.2 | 262.5 | 6.39× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 280.0 | 6.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.5 | 500.0 | 6.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.5 | 500.0 | 6.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.5 | 500.0 | 6.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,550.4 | 4,300.1 | 6.41× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 225,165.2 | 35,140.8 | 6.41× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,502.0 | 702.5 | 6.41× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,885.0 | 450.0 | 6.41× faster |
| clip | 3 elements | 1,319.7 | 205.6 | 6.42× faster |
| Array method: all | 3 elements | 633.7 | 98.7 | 6.42× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,800.3 | 4,330.0 | 6.42× faster |
| diagflat | 3 elements | 2,366.5 | 368.2 | 6.43× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,138.7 | 643.0 | 6.44× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,088.2 | 169.0 | 6.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,874.9 | 2,310.0 | 6.44× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,110.3 | 4,210.0 | 6.44× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 103,924.1 | 16,113.9 | 6.45× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,935.0 | 300.0 | 6.45× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 7,104.4 | 1,101.0 | 6.45× faster |
| linspace: endpoint=False | 512 samples | 2,840.1 | 440.0 | 6.45× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 103,070.2 | 15,950.4 | 6.46× faster |
| sum | 1,024 elements | 1,091.0 | 168.7 | 6.47× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,781,531.0 | 738,157.2 | 6.48× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,943.5 | 300.0 | 6.48× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,942.2 | 608.3 | 6.48× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,850.4 | 4,450.1 | 6.48× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,434.0 | 221.1 | 6.49× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,734.9 | 2,270.0 | 6.49× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,155.0 | 639.8 | 6.49× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,466.0 | 379.7 | 6.49× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,360.1 | 1,590.0 | 6.52× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,227.5 | 188.3 | 6.52× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 322,126.8 | 49,361.2 | 6.53× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 104,211.4 | 15,962.4 | 6.53× faster |
| isneginf | 3 elements | 823.7 | 126.0 | 6.54× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,162.5 | 177.7 | 6.54× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,330.3 | 4,445.0 | 6.60× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,862.0 | 585.3 | 6.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,176.7 | 178.0 | 6.61× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,833.2 | 275.7 | 6.65× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 460.0 | 6.65× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,483.5 | 223.0 | 6.65× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,454.8 | 2,170.0 | 6.66× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 10,810.9 | 1,622.5 | 6.66× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,004.5 | 748.5 | 6.69× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 7,335.0 | 1,095.0 | 6.70× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,204.9 | 2,120.0 | 6.70× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,299.6 | 193.7 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| Output reuse: sum | 512 × 3, float64 | 6,270.4 | 925.7 | 6.77× faster |
| Arguments: std correction | 512 × 3, float64 | 15,624.9 | 2,299.9 | 6.79× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 7,135.0 | 1,050.0 | 6.80× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 7,439.9 | 1,094.0 | 6.80× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 7,800.9 | 1,144.5 | 6.82× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,829.5 | 268.0 | 6.83× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,887.2 | 275.5 | 6.85× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,810.5 | 264.0 | 6.86× faster |
| linspace: endpoint=False | 8 samples | 2,440.0 | 355.0 | 6.87× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,289.1 | 187.5 | 6.88× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,178.5 | 4,243.5 | 6.88× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,169.3 | 606.3 | 6.88× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,291.4 | 187.5 | 6.89× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,387.9 | 201.2 | 6.90× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,289.9 | 185.9 | 6.94× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,380.5 | 198.8 | 6.94× faster |
| Arguments: var correction | 512 × 3, float64 | 15,014.9 | 2,160.0 | 6.95× faster |
| Output reuse: isneginf | 8 × 3, float64 | 766.0 | 109.5 | 7.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,421.1 | 345.3 | 7.01× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,843.0 | 404.0 | 7.04× faster |
| cross | 1,024 × 3 | 16,483.9 | 2,332.1 | 7.07× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,635.1 | 1,500.0 | 7.09× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 10,104.2 | 1,422.0 | 7.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,090.1 | 1,420.0 | 7.11× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,420.0 | 340.0 | 7.12× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,912.0 | 268.5 | 7.12× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,205.5 | 168.5 | 7.15× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,415.6 | 197.7 | 7.16× faster |
| linspace: retstep=True | 8 samples | 2,650.0 | 370.0 | 7.16× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 230.0 | 7.17× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,203.7 | 862.5 | 7.19× faster |
| Array method: mean | 3 elements | 1,502.7 | 208.7 | 7.20× faster |
| fabs | 1,024 elements | 2,197.7 | 304.7 | 7.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 1,500.0 | 7.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 1,400.0 | 7.29× faster |
| Output reuse: mean | 512 × 3, float64 | 7,099.9 | 973.5 | 7.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 1,300.0 | 7.31× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,915.8 | 809.0 | 7.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 600.0 | 7.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,275.0 | 310.0 | 7.34× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 255,565.8 | 34,800.8 | 7.34× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.1 | 230.0 | 7.35× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,280.0 | 310.0 | 7.35× faster |
| Output reuse: std | 512 × 3, float64 | 17,207.6 | 2,334.7 | 7.37× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 640.0 | 7.38× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 256,666.0 | 34,800.8 | 7.38× faster |
| argmax | 3 elements | 832.2 | 112.7 | 7.38× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 257,506.0 | 34,880.8 | 7.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 1,350.5 | 7.40× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 258,546.0 | 34,900.8 | 7.41× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,270.0 | 440.1 | 7.43× faster |
| Output reuse: var | 512 × 3, float64 | 16,595.1 | 2,231.5 | 7.44× faster |
| linspace: dtype=float64 | 512 samples | 3,280.0 | 440.0 | 7.45× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,122.0 | 284.0 | 7.47× faster |
| linspace | 1,024 elements | 3,304.0 | 441.6 | 7.48× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,424.0 | 190.0 | 7.49× faster |
| argmin | 3 elements | 840.0 | 112.0 | 7.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 600.0 | 7.50× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,278.7 | 170.3 | 7.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 1,500.0 | 7.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,300.0 | 1,500.0 | 7.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 1,300.0 | 7.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,850.5 | 1,300.0 | 7.58× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,549.5 | 600.0 | 7.58× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,929.7 | 781.3 | 7.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,501.0 | 1,250.0 | 7.60× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,896.8 | 774.5 | 7.61× faster |
| indices | 2 × 2 | 1,720.3 | 225.3 | 7.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,300.0 | 1,600.0 | 7.69× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,195.3 | 3,660.0 | 7.70× faster |
| 2D vector squared distance | pre-existing rows | 624.0 | 81.0 | 7.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,800.5 | 1,400.0 | 7.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 1,500.0 | 7.73× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,081.0 | 268.0 | 7.77× faster |
| roll | 1,024 elements | 4,538.2 | 584.0 | 7.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 1,400.0 | 7.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 1,450.0 | 7.79× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,516.8 | 194.5 | 7.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,640.3 | 3,660.1 | 7.83× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,754.0 | 224.0 | 7.83× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 1,300.0 | 7.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,470.2 | 1,715.0 | 7.85× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,718.5 | 218.7 | 7.86× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,419.5 | 813.3 | 7.89× faster |
| cumsum | 3 elements | 1,086.5 | 137.3 | 7.92× faster |
| zeros like | 3 elements | 689.4 | 86.7 | 7.95× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.5 | 1,400.0 | 8.00× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 10,300.0 | 1,285.7 | 8.01× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,132.2 | 140.7 | 8.04× faster |
| linspace: dtype=float64 | 8 samples | 2,870.0 | 355.0 | 8.08× faster |
| squared distance | 3 elements | 618.0 | 76.2 | 8.11× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 10,314.1 | 1,271.4 | 8.11× faster |
| isposinf | 3 elements | 1,031.5 | 127.0 | 8.12× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,380.0 | 291.0 | 8.18× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,550.0 | 800.0 | 8.19× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,358.2 | 776.2 | 8.19× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,740.7 | 211.8 | 8.22× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,810.0 | 340.0 | 8.26× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,485.4 | 3,670.0 | 8.31× faster |
| prod | 3 elements | 964.7 | 115.7 | 8.33× faster |
| 3D vector squared distance | pre-existing rows | 653.2 | 77.4 | 8.44× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,160.4 | 3,670.0 | 8.49× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 100,679.4 | 11,806.2 | 8.53× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,650.0 | 310.0 | 8.55× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,861.7 | 683.0 | 8.58× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,901.0 | 800.0 | 8.63× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,521.6 | 639.0 | 8.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 700.0 | 8.64× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,275.3 | 3,140.0 | 8.69× faster |
| tile | 3 elements | 1,989.7 | 229.0 | 8.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.5 | 700.0 | 8.72× faster |
| Output reuse: amax | 8 × 3, float64 | 1,312.5 | 150.5 | 8.72× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,051.5 | 348.5 | 8.76× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 99,637.1 | 11,236.7 | 8.87× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,385.3 | 3,080.0 | 8.89× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,955.4 | 3,140.0 | 8.90× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,210.0 | 360.0 | 8.92× faster |
| Output reuse: nansum | 512 × 3, float64 | 8,088.4 | 906.7 | 8.92× faster |
| determinant | 3 × 3 | 1,542.0 | 172.0 | 8.96× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,845.3 | 2,880.1 | 8.97× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,880.0 | 320.0 | 9.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 983.5 | 109.3 | 9.00× faster |
| Output reuse: logical xor | 8 × 3, float64 | 876.0 | 97.2 | 9.01× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,680.4 | 2,850.0 | 9.01× faster |
| Output reuse: logical and | 8 × 3, float64 | 849.7 | 94.0 | 9.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 26,233.3 | 2,900.0 | 9.05× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 7,699.9 | 850.0 | 9.06× faster |
| linalg.det | 3 × 3 | 1,481.7 | 163.3 | 9.07× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,870.3 | 3,070.0 | 9.08× faster |
| Arguments: unique equal nan | 8 elements | 4,876.5 | 536.5 | 9.09× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,827.7 | 641.0 | 9.09× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,827.1 | 640.8 | 9.09× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,595.3 | 2,920.0 | 9.11× faster |
| amax | 3 elements | 914.8 | 100.3 | 9.12× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,650.0 | 290.0 | 9.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| interp.periodic | 3 elements | 5,654.5 | 615.8 | 9.18× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,577.5 | 171.5 | 9.20× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,385.3 | 2,860.0 | 9.23× faster |
| Output reuse: all | 8 × 3, float64 | 1,225.5 | 132.5 | 9.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 800.0 | 9.25× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,985.0 | 639.0 | 9.37× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 26,300.0 | 2,800.0 | 9.39× faster |
| Output reuse: amin | 8 × 3, float64 | 1,293.7 | 137.2 | 9.43× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,455.1 | 1,000.0 | 9.46× faster |
| amin | 3 elements | 896.1 | 94.6 | 9.47× faster |
| linspace | 3 elements | 2,451.7 | 258.7 | 9.48× faster |
| Arguments: interp period | 8 elements | 5,896.5 | 619.5 | 9.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,310.0 | 240.0 | 9.62× faster |
| Output reuse: any | 8 × 3, float64 | 1,221.2 | 125.7 | 9.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| Arguments: unique options | 8 elements | 8,588.2 | 880.2 | 9.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 700.0 | 9.79× faster |
| Output reuse: logical or | 8 × 3, float64 | 847.5 | 86.3 | 9.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,961.0 | 603.7 | 9.87× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,797.7 | 587.0 | 9.88× faster |
| cumprod | 3 elements | 984.6 | 99.4 | 9.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,950.0 | 700.0 | 9.93× faster |
| Output reuse: prod | 8 × 3, float64 | 1,174.7 | 118.0 | 9.96× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,490.1 | 850.0 | 9.99× faster |
| Arguments: randint dtype | 8 Boolean elements | 3,170.2 | 317.2 | 9.99× faster |
| linalg.norm | 3 elements | 751.4 | 74.9 | 10.03× faster |
| 2D vector length (norm) | pre-existing rows | 761.5 | 75.8 | 10.04× faster |
| mean | 1,024 elements | 1,886.0 | 187.0 | 10.09× faster |
| 2D vector distance | pre-existing rows | 1,083.1 | 107.2 | 10.10× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,982.5 | 195.8 | 10.12× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 200,850.9 | 19,829.3 | 10.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 700.0 | 10.14× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 197,746.5 | 19,482.5 | 10.15× faster |
| sum | 3 elements | 934.0 | 92.0 | 10.15× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 199,101.8 | 19,597.0 | 10.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 600.0 | 10.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.5 | 600.0 | 10.17× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 208,094.3 | 20,390.8 | 10.21× faster |
| 3D vector distance | pre-existing rows | 1,084.6 | 106.1 | 10.22× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 93,869.7 | 9,166.2 | 10.24× faster |
| distance | 3 elements | 1,103.9 | 107.6 | 10.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 700.0 | 10.29× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,404.4 | 19,560.8 | 10.30× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,852.3 | 761.9 | 10.31× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,757.2 | 1,528.0 | 10.31× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,734.3 | 360.0 | 10.37× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 77,266.3 | 7,433.0 | 10.40× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 76,933.0 | 7,399.7 | 10.40× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,658.5 | 159.5 | 10.40× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,890.4 | 757.1 | 10.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 700.0 | 10.43× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 204,218.0 | 19,577.0 | 10.43× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 6,994.0 | 670.0 | 10.44× faster |
| 3D vector length (norm) | pre-existing rows | 793.3 | 76.0 | 10.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 650.0 | 10.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 600.0 | 10.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.5 | 600.0 | 10.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,850.5 | 650.0 | 10.54× faster |
| Output reuse: sum | 8 × 3, float64 | 1,326.7 | 125.7 | 10.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 650.0 | 10.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 650.0 | 10.62× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 217,815.4 | 20,505.0 | 10.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 600.0 | 10.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| roll | 3 elements | 4,252.2 | 397.2 | 10.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 600.0 | 10.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 7,257.4 | 669.5 | 10.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 700.0 | 10.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 700.0 | 10.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 700.0 | 10.86× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,285.1 | 300.0 | 10.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 600.0 | 11.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 600.0 | 11.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 700.0 | 11.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 600.0 | 11.00× faster |
| any | 3 elements | 1,206.2 | 109.2 | 11.04× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 226,040.0 | 20,460.2 | 11.05× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 219,527.8 | 19,785.9 | 11.10× faster |
| linspace: subnormal scalar endpoints | 8 samples | 3,115.1 | 280.1 | 11.12× faster |
| Arguments: size axis | 512 × 3, float64 | 1,780.0 | 160.0 | 11.13× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 217,887.7 | 19,542.7 | 11.15× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,488.7 | 133.5 | 11.15× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 218,379.7 | 19,534.0 | 11.18× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 7,550.4 | 673.5 | 11.21× faster |
| nanmax | 3 elements, finite/NaN | 1,677.2 | 149.2 | 11.24× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 226,975.2 | 20,128.5 | 11.28× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 370,300.1 | 32,721.2 | 11.32× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 372,853.6 | 32,926.4 | 11.32× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 600.0 | 11.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 600.0 | 11.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 600.0 | 11.33× faster |
| nanmin | 3 elements, finite/NaN | 1,669.8 | 147.0 | 11.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.5 | 600.0 | 11.42× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 245,363.3 | 21,360.2 | 11.49× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.5 | 600.0 | 11.50× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 16,800.4 | 1,460.0 | 11.51× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 6,105.7 | 530.0 | 11.52× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 7,853.4 | 671.5 | 11.70× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 369,939.8 | 31,396.6 | 11.78× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 372,478.4 | 31,597.0 | 11.79× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,715.0 | 230.0 | 11.80× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 243,419.8 | 20,436.5 | 11.91× faster |
| random.randint | 3 elements | 2,760.3 | 231.5 | 11.92× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 236,349.9 | 19,715.7 | 11.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,201.0 | 600.0 | 12.00× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,268.5 | 105.5 | 12.02× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 233,155.9 | 19,379.2 | 12.03× faster |
| argwhere | 3 elements | 1,623.1 | 133.9 | 12.12× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,449.7 | 201.7 | 12.14× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,411.2 | 528.0 | 12.14× faster |
| any | 1,024 elements | 1,396.7 | 113.8 | 12.28× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 251,355.0 | 20,292.1 | 12.39× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 396,521.2 | 31,808.2 | 12.47× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,255.0 | 100.0 | 12.55× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 401,809.1 | 31,927.0 | 12.59× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 247,761.6 | 19,596.5 | 12.64× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,453.5 | 114.3 | 12.72× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,287.7 | 100.0 | 12.88× faster |
| mean | 3 elements | 1,672.2 | 129.5 | 12.91× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,577.3 | 1,740.0 | 12.98× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,901.5 | 223.0 | 13.01× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,486.2 | 113.8 | 13.07× faster |
| sum | 16,384 values, packed bool | 7,989.8 | 611.0 | 13.08× faster |
| Output reuse: var | 8 × 3, float64 | 5,185.2 | 396.2 | 13.09× faster |
| unique: axis=0, return counts | 512 × 2 | 133,021.6 | 9,980.2 | 13.33× faster |
| normalize | 3 elements | 1,167.6 | 87.3 | 13.37× faster |
| 3D vector normalization | pre-existing rows | 1,214.3 | 90.3 | 13.45× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,434.3 | 839.3 | 13.62× faster |
| all | 3 elements | 1,117.4 | 80.9 | 13.81× faster |
| unique: axis=0, return index | 512 × 2 | 139,826.6 | 9,960.1 | 14.04× faster |
| Arguments: size axis | 8 × 3, float64 | 1,716.2 | 121.7 | 14.10× faster |
| 2D vector normalization | pre-existing rows | 1,247.0 | 87.6 | 14.24× faster |
| unique: return counts | 8 elements | 5,430.1 | 380.0 | 14.29× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 146,836.8 | 10,260.1 | 14.31× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,369.8 | 793.3 | 14.33× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 110,237.4 | 7,682.1 | 14.35× faster |
| Output reuse: std | 8 × 3, float64 | 5,489.7 | 382.0 | 14.37× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 21,320.4 | 1,460.0 | 14.60× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 19,025.0 | 1,300.0 | 14.63× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 18,887.4 | 1,287.5 | 14.67× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,800.2 | 527.7 | 14.78× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,070.4 | 3,759.5 | 14.91× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,905.1 | 530.0 | 14.92× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 291,826.0 | 19,540.4 | 14.93× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,480.8 | 834.0 | 14.96× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,275.1 | 820.0 | 14.97× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 293,246.0 | 19,520.4 | 15.02× faster |
| Arguments: var correction | 8 × 3, float64 | 5,250.0 | 348.5 | 15.06× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,321.5 | 353.0 | 15.07× faster |
| var | 1,024 elements | 5,626.0 | 367.5 | 15.31× faster |
| Array protocol: contains | 3 int64 elements | 1,013.5 | 65.7 | 15.43× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 60,801.2 | 3,920.0 | 15.51× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,632.2 | 358.3 | 15.72× faster |
| Arguments: std correction | 8 × 3, float64 | 5,517.0 | 348.7 | 15.82× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,254.7 | 328.5 | 16.00× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,702.0 | 231.0 | 16.03× faster |
| std | 1,024 elements | 6,387.8 | 388.3 | 16.45× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,268.5 | 11,219.9 | 16.69× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 345,845.7 | 20,540.5 | 16.84× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 329,706.8 | 19,520.4 | 16.89× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 330,946.8 | 19,560.4 | 16.92× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,524.2 | 326.2 | 16.93× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 346,528.8 | 20,463.3 | 16.93× faster |
| sum | 128 values, packed bool | 1,339.0 | 77.8 | 17.22× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 55,166.7 | 3,200.0 | 17.24× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 363,656.9 | 21,001.2 | 17.32× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 340,454.8 | 19,579.7 | 17.39× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 55,099.7 | 3,066.7 | 17.97× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,785.0 | 98.3 | 18.17× faster |
| nansum | 1,024 elements, finite/NaN | 4,468.5 | 243.5 | 18.35× faster |
| Output reuse: mean | 8 × 3, float64 | 2,352.2 | 126.7 | 18.56× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 369,483.0 | 19,888.7 | 18.58× faster |
| nansum | 3 elements, finite/NaN | 2,320.7 | 123.7 | 18.75× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 372,480.5 | 19,530.0 | 19.07× faster |
| unique: axis=0, return index | 8 × 2 | 17,660.2 | 850.0 | 20.78× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,860.3 | 137.5 | 20.80× faster |
| unique: axis=0, return counts | 8 × 2 | 18,175.2 | 860.0 | 21.13× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,653.0 | 120.3 | 22.06× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,030.3 | 960.0 | 22.95× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,421.1 | 832.7 | 23.32× faster |
| coplanar: integer points | 576 elements | 19,883.6 | 742.2 | 26.79× faster |
| var | 3 elements | 4,789.3 | 166.5 | 28.76× faster |
| Arguments: allclose atol | 8 × 3, float64 | 9,500.7 | 310.5 | 30.60× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 10,482.4 | 338.7 | 30.94× faster |
| std | 3 elements | 5,498.3 | 177.2 | 31.02× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,511.7 | 304.5 | 31.24× faster |
| allclose | 3 elements | 10,143.4 | 310.2 | 32.69× faster |
| unique | 3 elements | 5,100.0 | 154.0 | 33.12× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 9,331.7 | 264.5 | 35.28× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 8,415.7 | 233.5 | 36.04× faster |
| Arguments: isclose atol | 8 × 3, float64 | 8,619.2 | 234.7 | 36.72× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 70,222.7 | 1,911.5 | 36.74× faster |
| isclose | 3 elements | 8,475.7 | 227.7 | 37.21× faster |
| 3D vector cross product | pre-existing rows | 10,886.9 | 125.7 | 86.64× faster |
| cross | 3 elements | 10,988.9 | 126.5 | 86.88× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,062.0 | 230.8 | 91.28× faster |
| Array protocol: repr | 3 int64 elements | 12,948.4 | 104.1 | 124.43× faster |
| coplanar | 4 points | 13,409.9 | 71.2 | 188.21× faster |
| coplanar | 1,024 points | 713,558.8 | 1,002.0 | 712.13× faster |
| get vector math | Python setting | — | 56.9 | — |
| set vector math | Python setting | — | 56.9 | — |
| vector math | Python setting | — | 958.9 | — |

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

# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-28 14:24 MST on **fred**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4730/5042**
Output reuse at or above 2.0× NumPy: **806/1372**
Median nvarray vs NumPy: **2.46× faster** · Average nvarray vs NumPy: **3.56× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 11,972.0 | 29,167.2 | 2.44× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 19,908.3 | 47,518.0 | 2.39× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,500.0 | 29,580.0 | 2.37× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 10,026.7 | 22,389.0 | 2.23× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,220.0 | 27,160.0 | 2.05× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 17,100.0 | 34,133.3 | 2.00× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 210.0 | 407.0 | 1.94× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,800.0 | 24,540.0 | 1.92× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,420.0 | 25,320.0 | 1.89× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,780.0 | 23,440.0 | 1.83× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 8,966.7 | 16,300.0 | 1.82× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 9,000.0 | 16,333.3 | 1.81× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 260.0 | 470.0 | 1.81× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 18,166.7 | 32,666.7 | 1.80× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,500.0 | 20,660.0 | 1.80× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,900.0 | 26,620.0 | 1.79× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 4,597.8 | 8,179.0 | 1.78× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 4,632.1 | 8,164.4 | 1.76× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 4,800.0 | 8,266.7 | 1.72× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,276.2 | 2,173.0 | 1.70× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,600.0 | 24,800.0 | 1.70× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,840.0 | 20,100.0 | 1.70× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,380.0 | 20,840.0 | 1.68× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,360.0 | 20,760.0 | 1.68× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 4,850.0 | 8,116.7 | 1.67× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,920.0 | 24,880.0 | 1.67× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,200.0 | 20,200.0 | 1.66× slower |
| interp **NumPy wins** | 1,024 elements | 2,960.3 | 4,788.7 | 1.62× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 4,525.0 | 7,262.0 | 1.60× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 2,809.1 | 4,490.9 | 1.60× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 127,933.3 | 202,466.7 | 1.58× slower |
| Output reuse: nanmax across rows **Below 2.0×** | 512 × 64, float64 | 10,035.3 | 15,839.5 | 1.58× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,680.0 | 18,180.0 | 1.56× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 4,709.6 | 7,325.2 | 1.56× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 62,966.7 | 97,666.7 | 1.55× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 2,836.4 | 4,354.5 | 1.54× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,000.0 | 18,420.0 | 1.53× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 1,704.8 | 2,609.5 | 1.53× slower |
| argsort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 3,921.3 | 6,001.0 | 1.53× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 19,699.0 | 30,012.8 | 1.52× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 128,400.0 | 194,866.7 | 1.52× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,960.0 | 19,600.0 | 1.51× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 7,175.0 | 10,812.5 | 1.51× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 61,966.7 | 93,366.7 | 1.51× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 7,187.5 | 10,812.6 | 1.50× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 7,212.5 | 10,825.0 | 1.50× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 7,200.0 | 10,800.0 | 1.50× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 31,566.7 | 46,633.3 | 1.48× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 1,554.2 | 2,291.7 | 1.47× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 7,225.0 | 10,650.0 | 1.47× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,280.0 | 19,140.0 | 1.44× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 7,237.5 | 10,350.0 | 1.43× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 17,166.7 | 24,533.3 | 1.43× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 1,801.2 | 2,561.8 | 1.42× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,280.0 | 18,880.0 | 1.42× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 36,900.0 | 52,433.3 | 1.42× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 7,162.5 | 10,162.5 | 1.42× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 7,162.5 | 10,087.5 | 1.41× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,740.0 | 16,500.0 | 1.41× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,940.0 | 16,780.0 | 1.41× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 9,566.7 | 13,400.0 | 1.40× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 512 × 128 | 16,466.7 | 23,033.3 | 1.40× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,040.0 | 16,820.0 | 1.40× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,180.0 | 19,760.0 | 1.39× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 4,359.0 | 6,029.0 | 1.38× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,900.0 | 17,800.0 | 1.38× slower |
| sort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,185.5 | 5,774.7 | 1.38× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 8,533.3 | 11,666.7 | 1.37× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 1,247.8 | 1,699.8 | 1.36× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 1,248.8 | 1,700.5 | 1.36× slower |
| argmin: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 31,333.3 | 42,600.0 | 1.36× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,560.0 | 17,000.0 | 1.35× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 1,790.0 | 2,415.0 | 1.35× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 65,100.0 | 87,066.7 | 1.34× slower |
| sort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 4,279.0 | 5,711.0 | 1.33× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 17,100.0 | 22,766.7 | 1.33× slower |
| integer operator.power **NumPy wins** | 1,024 elements, int64 | 1,276.3 | 1,698.0 | 1.33× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 1,541.7 | 2,045.8 | 1.33× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 1,661.9 | 2,204.8 | 1.33× slower |
| argmin: axis=0, width 17, float64, columns, periodic **NumPy wins** | 4,097 × 17 | 17,200.0 | 22,766.7 | 1.32× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,500.0 | 19,160.0 | 1.32× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 61,800.0 | 81,300.0 | 1.32× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 127,966.7 | 167,866.7 | 1.31× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 9,533.3 | 12,500.0 | 1.31× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 6,000.0 | 1.30× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,040.0 | 19,600.0 | 1.30× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,440.0 | 18,700.0 | 1.30× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 125,833.3 | 162,599.7 | 1.29× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 13,225.8 | 17,080.0 | 1.29× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,680.0 | 17,580.0 | 1.29× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,259.3 | 4,179.5 | 1.28× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 8,566.7 | 10,966.7 | 1.28× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 13,280.0 | 17,000.0 | 1.28× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 36,700.0 | 46,966.7 | 1.28× slower |
| argmin: axis=0, width 9, float64, columns, periodic **NumPy wins** | 4,097 × 9 | 9,533.3 | 12,200.0 | 1.28× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 4,583.3 | 5,850.0 | 1.28× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,032.5 | 1,317.7 | 1.28× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 2,010.0 | 2,565.0 | 1.28× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,340.0 | 16,960.0 | 1.27× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,200.0 | 16,780.0 | 1.27× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 512 × 128 | 16,400.0 | 20,833.3 | 1.27× slower |
| argmin: axis=0, width 8, float64, columns, periodic **NumPy wins** | 4,097 × 8 | 8,566.7 | 10,866.7 | 1.27× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 512 × 64 | 8,700.0 | 11,033.3 | 1.27× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,340.0 | 18,120.0 | 1.26× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,046.1 | 1,316.4 | 1.26× slower |
| argmax: axis=0, width 17, float64, columns, periodic **NumPy wins** | 4,097 × 17 | 17,066.7 | 21,466.7 | 1.26× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,700.0 | 18,440.0 | 1.25× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,319.0 | 4,155.5 | 1.25× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,238.7 | 6,537.5 | 1.25× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,149.8 | 6,423.2 | 1.25× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 351.5 | 437.0 | 1.24× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,300.0 | 16,500.0 | 1.24× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 13,856.8 | 17,144.0 | 1.24× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,149.6 | 6,339.6 | 1.23× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,020.0 | 17,240.0 | 1.23× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 36,140.0 | 44,300.0 | 1.23× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 40,180.0 | 49,200.0 | 1.22× slower |
| argmin: axis=0, width 2, float64, columns, periodic **NumPy wins** | 4,097 × 2 | 2,583.3 | 3,150.0 | 1.22× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 512 × 64 | 8,666.7 | 10,566.7 | 1.22× slower |
| argmax: axis=0, width 9, float64, columns, periodic **NumPy wins** | 4,097 × 9 | 9,466.7 | 11,533.3 | 1.22× slower |
| Column-major output: square **NumPy wins** | 99 × 331, float64, transposed | 5,221.8 | 6,351.0 | 1.22× slower |
| argmax: axis=0, width 8, float64, columns, periodic **NumPy wins** | 4,097 × 8 | 8,533.3 | 10,333.3 | 1.21× slower |
| argmin: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 3,625.0 | 4,387.5 | 1.21× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 35,620.0 | 43,100.0 | 1.21× slower |
| argmax: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 4,616.7 | 5,583.3 | 1.21× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,480.0 | 15,080.0 | 1.21× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,080.0 | 18,220.0 | 1.21× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 4,100.0 | 1.21× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 5,112.3 | 6,162.7 | 1.21× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,650.0 | 4,400.0 | 1.21× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,720.0 | 18,880.0 | 1.20× slower |
| argmin: axis=0, width 4, float64, columns, periodic **NumPy wins** | 4,097 × 4 | 4,616.7 | 5,483.3 | 1.19× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 363.0 | 431.0 | 1.19× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 4,650.0 | 5,500.0 | 1.18× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 39,780.0 | 47,040.0 | 1.18× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,700.0 | 17,280.0 | 1.18× slower |
| argmin: axis=0, width 32, float64, columns, periodic **NumPy wins** | 512 × 32 | 4,766.7 | 5,600.0 | 1.17× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 46,060.0 | 54,060.0 | 1.17× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 13,740.0 | 16,080.0 | 1.17× slower |
| argmin: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 2,550.0 | 2,983.3 | 1.17× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 30,700.0 | 35,620.0 | 1.16× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,560.0 | 18,020.0 | 1.16× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 371.5 | 429.5 | 1.16× slower |
| argmax: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 3,712.5 | 4,287.5 | 1.15× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 512 × 32 | 4,666.7 | 5,383.3 | 1.15× slower |
| argmin: axis=0, width 3, float64, columns, periodic **NumPy wins** | 4,097 × 3 | 3,625.0 | 4,162.5 | 1.15× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 18,333.3 | 21,000.0 | 1.15× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 18,333.3 | 21,000.0 | 1.15× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 375.0 | 429.5 | 1.15× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 18,333.3 | 20,966.7 | 1.14× slower |
| argmax: axis=0, width 4, float64, columns, periodic **NumPy wins** | 4,097 × 4 | 4,600.0 | 5,250.0 | 1.14× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 33.6 | 38.3 | 1.14× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,060.0 | 14,800.0 | 1.13× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 21,500.0 | 24,333.3 | 1.13× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 21,466.7 | 24,266.7 | 1.13× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 33.6 | 38.0 | 1.13× slower |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 6,746.0 | 7,606.0 | 1.13× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,680.0 | 13,100.0 | 1.12× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,600.0 | 18,600.0 | 1.12× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 2,800.0 | 1.12× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 2,800.0 | 1.12× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 123,720.0 | 138,140.0 | 1.12× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,820.0 | 16,540.0 | 1.12× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 346.5 | 386.5 | 1.12× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 351.5 | 391.5 | 1.11× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 415.0 | 460.0 | 1.11× slower |
| argmax: axis=0, width 3, float64, columns, periodic **NumPy wins** | 4,097 × 3 | 3,612.5 | 4,000.0 | 1.11× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 23,180.0 | 25,660.0 | 1.11× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 512 × 4 | 1,016.7 | 1,122.9 | 1.10× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,780.0 | 15,220.0 | 1.10× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,679.1 | 1,851.3 | 1.10× slower |
| argmax: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 2,558.3 | 2,816.7 | 1.10× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,460.0 | 17,000.0 | 1.10× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 5,520.6 | 6,069.4 | 1.10× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 351.0 | 385.5 | 1.10× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 404,340.0 | 443,920.0 | 1.10× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 349.0 | 383.0 | 1.10× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,620.0 | 12,740.0 | 1.10× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 19,100.0 | 20,940.0 | 1.10× slower |
| argmin: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 4,097 × 8 | 27,066.7 | 29,633.3 | 1.09× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 22,720.0 | 24,820.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 38,766.7 | 42,333.3 | 1.09× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 44,820.0 | 48,880.0 | 1.09× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 32,220.0 | 35,100.0 | 1.09× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 20,560.0 | 22,300.0 | 1.08× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 366.5 | 397.5 | 1.08× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,980.0 | 16,220.0 | 1.08× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 2,700.0 | 1.08× slower |
| Contour: isfinite all **NumPy wins** | 16,384 elements | 2,308.3 | 2,491.7 | 1.08× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 2,800.0 | 1.08× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 400,220.0 | 430,180.0 | 1.07× slower |
| fmin.different **NumPy wins** | 1,024 elements | 404.8 | 434.7 | 1.07× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 129,320.0 | 138,760.0 | 1.07× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,320.0 | 13,200.0 | 1.07× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 14,360.0 | 15,380.0 | 1.07× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 368.5 | 392.5 | 1.07× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,100.0 | 10,750.0 | 1.06× slower |
| bitwise or: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 6,620.0 | 7,028.0 | 1.06× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 34,440.0 | 36,540.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 45.7 | 48.5 | 1.06× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 22,940.0 | 24,300.0 | 1.06× slower |
| argmax: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 4,097 × 8 | 27,033.3 | 28,600.0 | 1.06× slower |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 6,716.0 | 7,098.0 | 1.06× slower |
| argmin: axis=0, width 17, float64, columns, periodic **NumPy wins** | 512 × 17 | 2,818.2 | 2,972.7 | 1.05× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 366.0 | 386.0 | 1.05× slower |
| argmax: axis=0, width 17, float64, columns, periodic **NumPy wins** | 512 × 17 | 2,718.2 | 2,863.6 | 1.05× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 21,680.0 | 22,840.0 | 1.05× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 348.0 | 365.5 | 1.05× slower |
| take **NumPy wins** | 1,024 elements | 1,152.3 | 1,209.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 46.0 | 48.2 | 1.05× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,300.0 | 10,800.0 | 1.05× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,160.0 | 1,216.0 | 1.05× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 7,914.0 | 8,296.0 | 1.05× slower |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 8,000.0 | 8,384.0 | 1.05× slower |
| argmax: axis=0, width 2, float64, columns, periodic **NumPy wins** | 4,097 × 2 | 2,558.3 | 2,675.0 | 1.05× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 360.0 | 374.5 | 1.04× slower |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 6,700.0 | 6,966.0 | 1.04× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,154.0 | 1,198.0 | 1.04× slower |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 7,778.0 | 8,068.0 | 1.04× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 18,940.0 | 19,640.0 | 1.04× slower |
| logical and: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 7,848.0 | 8,136.0 | 1.04× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 30,066.7 | 31,166.7 | 1.04× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 373.0 | 386.5 | 1.04× slower |
| stack: rank 3, int64, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 34,100.0 | 35,333.3 | 1.04× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 13,840.0 | 14,340.0 | 1.04× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,880.0 | 13,340.0 | 1.04× slower |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 65,802.0 | 68,078.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 46.0 | 47.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 46.0 | 47.5 | 1.03× slower |
| stack: rank 3, float64, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 29,766.7 | 30,733.3 | 1.03× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 54,088.0 | 55,822.0 | 1.03× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,164.0 | 1,200.0 | 1.03× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 36,120.0 | 37,220.0 | 1.03× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 5,911.0 | 6,088.8 | 1.03× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 7,144.0 | 7,358.0 | 1.03× slower |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 6,866.0 | 7,070.0 | 1.03× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 368.5 | 379.0 | 1.03× slower |
| fmin **NumPy wins** | 1,024 elements | 427.0 | 438.8 | 1.03× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,005.8 | 5,139.2 | 1.03× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 35,040.0 | 35,880.0 | 1.02× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,560.0 | 13,880.0 | 1.02× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,417.5 | 5,542.8 | 1.02× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 22,720.0 | 23,200.0 | 1.02× slower |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 65,896.0 | 67,248.0 | 1.02× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 13,400.0 | 13,666.7 | 1.02× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,116.7 | 5,216.1 | 1.02× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 6,908.0 | 7,038.0 | 1.02× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 43,720.0 | 44,540.0 | 1.02× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,080.0 | 16,380.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 2,750.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 29.1 | 29.7 | 1.02× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,016.0 | 5,101.1 | 1.02× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 4,958.8 | 5,040.7 | 1.02× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 7,820.0 | 7,946.0 | 1.02× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 6,886.0 | 6,994.0 | 1.02× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 5,052.3 | 5,131.4 | 1.02× slower |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,170.0 | 7,282.0 | 1.02× slower |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 6,666.0 | 6,770.0 | 1.02× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 16,060.0 | 16,300.0 | 1.01× slower |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,836.0 | 10,995.0 | 1.01× slower |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,171.7 | 5,245.8 | 1.01× slower |
| divide: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, float64 | 66,162.0 | 67,074.0 | 1.01× slower |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 53,984.0 | 54,708.0 | 1.01× slower |
| Contour: isfinite all **NumPy wins** | 10,000 elements | 1,575.0 | 1,595.0 | 1.01× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 32,080.0 | 32,480.0 | 1.01× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 19,320.0 | 19,560.0 | 1.01× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 6,820.0 | 6,900.0 | 1.01× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 20,040.0 | 20,260.0 | 1.01× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 8,752.0 | 8,844.0 | 1.01× slower |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,151.2 | 5,203.7 | 1.01× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 23,680.0 | 23,920.0 | 1.01× slower |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 6,678.0 | 6,744.0 | 1.01× slower |
| argmin: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 4,097 × 8 | 27,000.0 | 27,266.7 | 1.01× slower |
| divide: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, float64 | 67,382.0 | 68,020.0 | 1.01× slower |
| bitwise or: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 6,678.0 | 6,740.0 | 1.01× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 6,800.0 | 6,862.0 | 1.01× slower |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,193.3 | 5,238.9 | 1.01× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,340.0 | 12,440.0 | 1.01× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 53,442.0 | 53,834.0 | 1.01× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,720.0 | 11,800.0 | 1.01× slower |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 6,908.0 | 6,954.0 | 1.01× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,740.0 | 12,820.0 | 1.01× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 22,540.0 | 22,680.0 | 1.01× slower |
| Contour: minimum identical **NumPy wins** | 4,096 elements | 720.8 | 725.0 | 1.01× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 68,188.0 | 68,566.0 | 1.01× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 21,780.0 | 21,900.0 | 1.01× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 8,210.2 | 8,255.3 | 1.01× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 12,433.3 | 12,500.0 | 1.01× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 68,766.0 | 69,128.0 | 1.01× slower |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 8,292.0 | 8,328.0 | 1.00× slower |
| argmin: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 11,983.3 | 12,033.3 | 1.00× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 21,260.0 | 21,340.0 | 1.00× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,648.9 | 5,670.1 | 1.00× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 46,420.0 | 46,580.0 | 1.00× slower |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 7,774.0 | 7,800.0 | 1.00× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,680.0 | 12,720.0 | 1.00× slower |
| divide: rank 1, same shape, in-place **NumPy wins** | 300,000, float64 | 54,756.0 | 54,924.0 | 1.00× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 361.0 | 362.0 | 1.00× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 12,400.0 | 12,433.3 | 1.00× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 380.0 | 381.0 | 1.00× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,120.0 | 23,180.0 | 1.00× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 15,780.0 | 15,820.0 | 1.00× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,649.7 | 5,663.7 | 1.00× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 407.0 | 408.0 | 1.00× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,658.2 | 5,670.7 | 1.00× slower |
| logical xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 8,188.0 | 8,206.0 | 1.00× slower |
| Column-major output: floor **NumPy wins** | 99 × 331, float64, transposed | 5,099.5 | 5,108.1 | 1.00× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,800.0 | 13,820.0 | 1.00× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 42,780.0 | 42,840.0 | 1.00× slower |
| in-place power **NumPy wins** | 1,024 elements | 1,000.0 | 1,000.0 | 1.00× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 2,700.0 | 1.00× slower |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,700.0 | same speed |
| multiply: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,246.0 | 1,246.0 | 1.00× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | 1.00× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,233.3 | 3,232.7 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 33.9 | 33.9 | 1.00× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 19,340.0 | 19,320.0 | 1.00× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 16,100.0 | 16,080.0 | 1.00× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 391.0 | 390.5 | 1.00× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 892.3 | 890.8 | 1.00× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 20,880.0 | 20,840.0 | 1.00× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,658.6 | 5,647.6 | 1.00× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 23,100.0 | 23,040.0 | 1.00× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 21,760.0 | 21,700.0 | 1.00× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 5,656.1 | 5,640.3 | 1.00× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 9,883.3 | 9,850.0 | 1.00× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 6,686.0 | 6,662.0 | 1.00× faster |
| divide: rank 3, same shape, in-place | 1,000 × 100 × 3, float64 | 55,106.0 | 54,908.0 | 1.00× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 15,940.0 | 15,880.0 | 1.00× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 395.0 | 393.5 | 1.00× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 5,269.5 | 5,248.2 | 1.00× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,200.0 | 7,170.0 | 1.00× faster |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 66,482.0 | 66,158.0 | 1.00× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 11,560.0 | 11,500.0 | 1.01× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 5,675.1 | 5,645.3 | 1.01× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 54,390.0 | 54,094.0 | 1.01× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 13,800.0 | 13,720.0 | 1.01× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 59,364.0 | 58,994.0 | 1.01× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,715.6 | 7,666.9 | 1.01× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 9,850.0 | 9,783.3 | 1.01× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 7,608.9 | 7,553.7 | 1.01× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 27,033.3 | 26,833.3 | 1.01× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 7,768.0 | 7,708.0 | 1.01× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 12,620.0 | 12,520.0 | 1.01× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,190.0 | 7,132.0 | 1.01× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 56,680.0 | 56,202.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 21,600.0 | 1.01× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 21,280.0 | 21,080.0 | 1.01× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 368.0 | 364.5 | 1.01× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 55,270.0 | 54,708.0 | 1.01× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 19,280.0 | 19,080.0 | 1.01× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 19,100.0 | 18,900.0 | 1.01× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 56,954.0 | 56,332.0 | 1.01× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 25,730.0 | 25,447.5 | 1.01× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 357.5 | 353.5 | 1.01× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 5,220.2 | 5,160.5 | 1.01× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 31,833.3 | 31,466.7 | 1.01× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 6,770.0 | 6,692.0 | 1.01× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,384.0 | 7,298.0 | 1.01× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 69,342.0 | 68,522.0 | 1.01× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,140.0 | 15,940.0 | 1.01× faster |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,724.3 | 5,647.2 | 1.01× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 69,118.0 | 68,184.0 | 1.01× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 6,642.0 | 6,552.0 | 1.01× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 9,833.3 | 9,700.0 | 1.01× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 8,012.0 | 7,902.0 | 1.01× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,782.2 | 7,672.8 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 8,498.8 | 8,377.0 | 1.01× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 7,707.7 | 7,595.1 | 1.01× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 9,816.7 | 9,666.7 | 1.02× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 34,200.0 | 33,666.7 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,700.0 | 12,500.0 | 1.02× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 68,634.0 | 67,534.0 | 1.02× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 31,400.0 | 30,880.0 | 1.02× faster |
| integer divmod | 1,024 elements, int64 | 1,864.0 | 1,832.8 | 1.02× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 9,866.7 | 9,700.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 17,600.0 | 17,300.0 | 1.02× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 8,010.0 | 7,872.0 | 1.02× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 69,222.0 | 68,022.0 | 1.02× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 7,673.2 | 7,535.1 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,000.0 | 21,600.0 | 1.02× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 9,143.2 | 8,976.3 | 1.02× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 70,062.0 | 68,772.0 | 1.02× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,822.5 | 7,674.9 | 1.02× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 7,860.0 | 7,710.0 | 1.02× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 11,983.3 | 11,750.0 | 1.02× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 383.5 | 376.0 | 1.02× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,160.0 | 13,880.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,800.0 | 1.02× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 5,785.3 | 5,667.6 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 9,600.0 | 1.02× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 25,828.5 | 25,292.5 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 14,400.0 | 14,100.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 11,650.0 | 1.02× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 7,988.0 | 7,816.0 | 1.02× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,134.2 | 8,935.6 | 1.02× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 7,676.2 | 7,508.3 | 1.02× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 7,732.9 | 7,563.6 | 1.02× faster |
| arctan2 | 1,024 elements | 7,310.1 | 7,149.3 | 1.02× faster |
| integer mod | 1,024 elements, int64 | 1,406.5 | 1,373.3 | 1.02× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 349.5 | 341.0 | 1.02× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 56,506.0 | 55,118.0 | 1.03× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 20,040.0 | 19,540.0 | 1.03× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 8,378.0 | 8,168.0 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,850.0 | 17,400.0 | 1.03× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 32,933.3 | 32,100.0 | 1.03× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 30,133.3 | 29,366.7 | 1.03× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 5,538.5 | 5,397.2 | 1.03× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 7,822.0 | 7,622.0 | 1.03× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 200,311.3 | 195,171.5 | 1.03× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,481.5 | 1,443.1 | 1.03× faster |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 55,160.0 | 53,720.0 | 1.03× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,144.0 | 8,903.9 | 1.03× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 14,460.0 | 14,080.0 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,100.0 | 14,700.0 | 1.03× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 6,744.0 | 6,564.0 | 1.03× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,352.5 | 3,262.8 | 1.03× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 54,630.0 | 53,162.0 | 1.03× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 1,484.6 | 1,444.6 | 1.03× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 887,180.0 | 863,259.8 | 1.03× faster |
| log1p | 1,024 elements | 7,325.3 | 7,125.8 | 1.03× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 9,225.8 | 8,973.2 | 1.03× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,936.0 | 8,691.0 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,282.5 | 7,080.5 | 1.03× faster |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 56,322.0 | 54,754.0 | 1.03× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 34,333.3 | 33,366.7 | 1.03× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 6,856.0 | 6,662.0 | 1.03× faster |
| Column-major output: add | 99 × 331, float64, transposed | 7,668.7 | 7,451.2 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,879.0 | 9,597.5 | 1.03× faster |
| multiply: rank 2, same shape, in-place | 100,000 × 3, float64 | 56,082.0 | 54,482.0 | 1.03× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 5,522.5 | 5,363.5 | 1.03× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 35,800.0 | 34,766.7 | 1.03× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,731.0 | 7,507.5 | 1.03× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 8,068.0 | 7,834.0 | 1.03× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,747.0 | 7,513.8 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 14,650.0 | 14,200.0 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 9,400.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,900.0 | 12,500.0 | 1.03× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,487.7 | 1,441.5 | 1.03× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 16,000.0 | 15,500.0 | 1.03× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 67,476.0 | 65,352.0 | 1.03× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 58,080.0 | 56,214.0 | 1.03× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 22,320.0 | 21,600.0 | 1.03× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,600.0 | 13,160.0 | 1.03× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 29,866.7 | 28,900.0 | 1.03× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,160.0 | 13,700.0 | 1.03× faster |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,567.9 | 5,386.5 | 1.03× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,799.6 | 7,544.8 | 1.03× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 13,266.7 | 12,833.3 | 1.03× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,397.0 | 7,155.0 | 1.03× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 71,878.0 | 69,516.0 | 1.03× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 5,569.0 | 5,385.1 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,700.0 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,085.5 | 4,917.2 | 1.03× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,618.8 | 5,432.2 | 1.03× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,767.7 | 7,508.7 | 1.03× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 7,996.0 | 7,728.0 | 1.03× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 58,276.0 | 56,322.0 | 1.03× faster |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,620.8 | 5,430.4 | 1.04× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 7,794.5 | 7,526.5 | 1.04× faster |
| arcsinh | 1,024 elements | 5,529.0 | 5,338.5 | 1.04× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 22,600.0 | 21,820.0 | 1.04× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,066.8 | 3,925.0 | 1.04× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,489.2 | 1,436.9 | 1.04× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 7,749.8 | 7,476.3 | 1.04× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 19,260.0 | 18,580.0 | 1.04× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,700.0 | 1.04× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,700.0 | 1.04× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,180.0 | 15,600.0 | 1.04× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 56,944.0 | 54,896.0 | 1.04× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,252.0 | 6,988.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,200.0 | 7,900.0 | 1.04× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 1,685.7 | 1,623.8 | 1.04× faster |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,634.7 | 5,427.1 | 1.04× faster |
| Column-major output: add | 99 × 331, int64, transposed | 7,860.8 | 7,570.7 | 1.04× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 70,358.0 | 67,748.0 | 1.04× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 7,914.0 | 7,620.0 | 1.04× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,162.2 | 8,816.5 | 1.04× faster |
| Column-major output: less | 128 × 256, float64, transposed | 5,602.4 | 5,390.9 | 1.04× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,680.0 | 12,200.0 | 1.04× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 7,808.0 | 7,512.0 | 1.04× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,751.6 | 7,456.5 | 1.04× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,634.7 | 5,419.8 | 1.04× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 1,492.3 | 1,435.4 | 1.04× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 8,512.5 | 8,187.5 | 1.04× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 13,600.0 | 13,080.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 162.8 | 156.5 | 1.04× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 8,460.0 | 8,136.0 | 1.04× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,752.6 | 7,454.3 | 1.04× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 7,642.4 | 7,348.3 | 1.04× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,572.6 | 5,358.0 | 1.04× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 401.5 | 386.0 | 1.04× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,802.3 | 7,500.1 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,300.0 | 9,900.0 | 1.04× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 29,933.3 | 28,766.7 | 1.04× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 384.5 | 369.5 | 1.04× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,988.7 | 4,790.3 | 1.04× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,727.5 | 7,418.9 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,000.0 | 9,600.0 | 1.04× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,789.3 | 7,474.1 | 1.04× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 57,774.0 | 55,430.0 | 1.04× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 23,100.0 | 22,160.0 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,249.0 | 5,034.7 | 1.04× faster |
| Array method: min | 1,024 elements | 380.6 | 365.0 | 1.04× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,278.0 | 6,980.0 | 1.04× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 5,651.3 | 5,419.5 | 1.04× faster |
| Column-major output: add | 128 × 256, float64, transposed | 7,658.0 | 7,340.8 | 1.04× faster |
| log10 | 1,024 elements | 4,785.5 | 4,586.5 | 1.04× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,833.3 | 39,133.3 | 1.04× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 19,040.0 | 18,240.0 | 1.04× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 59,056.0 | 56,562.0 | 1.04× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 13,680.0 | 13,100.0 | 1.04× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 15,960.0 | 15,280.0 | 1.04× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 29,533.3 | 28,266.7 | 1.04× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,343.7 | 5,112.8 | 1.05× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 8,512.0 | 8,144.0 | 1.05× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 16,460.0 | 15,740.0 | 1.05× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,795.8 | 7,454.2 | 1.05× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,340.6 | 2,237.9 | 1.05× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 5,574.6 | 5,327.7 | 1.05× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 23,020.0 | 22,000.0 | 1.05× faster |
| Output reuse: argmax **Below 2.0×** | 512 × 3, float64 | 1,578.0 | 1,508.0 | 1.05× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,379.5 | 7,049.0 | 1.05× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 8,350.0 | 7,976.0 | 1.05× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 15,620.0 | 14,920.0 | 1.05× faster |
| Column-major output: less | 99 × 331, float64, transposed | 5,602.5 | 5,350.3 | 1.05× faster |
| arccos | 1,024 elements | 3,589.6 | 3,427.4 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,850.0 | 9,400.0 | 1.05× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 35,700.0 | 34,066.7 | 1.05× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 5,615.1 | 5,356.2 | 1.05× faster |
| sinh | 1,024 elements | 6,085.8 | 5,805.0 | 1.05× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,771.4 | 7,402.3 | 1.05× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 32,900.0 | 31,333.3 | 1.05× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,438.6 | 1,368.8 | 1.05× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 7,799.0 | 7,418.8 | 1.05× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 29,933.3 | 28,466.7 | 1.05× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 15,720.0 | 14,940.0 | 1.05× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,100.0 | 15,300.0 | 1.05× faster |
| Column-major output: add | 128 × 256, int64, transposed | 7,777.6 | 7,385.4 | 1.05× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 5,025.0 | 4,771.0 | 1.05× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 14,560.0 | 13,820.0 | 1.05× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 33,366.7 | 31,633.3 | 1.05× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,696.2 | 5,399.6 | 1.05× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 7,776.5 | 7,370.5 | 1.06× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 38,516.0 | 36,504.0 | 1.06× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 38,900.0 | 36,866.7 | 1.06× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,768.8 | 7,361.7 | 1.06× faster |
| expm1 | 1,024 elements | 3,295.2 | 3,121.0 | 1.06× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 54,516.0 | 51,612.0 | 1.06× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 8,000.0 | 7,570.0 | 1.06× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 7,753.1 | 7,335.7 | 1.06× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 5,423.9 | 5,131.6 | 1.06× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,840.1 | 7,411.8 | 1.06× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 5,684.1 | 5,373.5 | 1.06× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 12,380.0 | 11,700.0 | 1.06× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,137.5 | 2,962.5 | 1.06× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 41,233.3 | 38,933.3 | 1.06× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 7,823.9 | 7,386.7 | 1.06× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,390.0 | 6,976.0 | 1.06× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 4,887.5 | 4,612.5 | 1.06× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,060.0 | 1,000.0 | 1.06× faster |
| integer remainder | 1,024 elements, int64 | 1,418.5 | 1,337.4 | 1.06× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 20,260.0 | 19,100.0 | 1.06× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 33,166.7 | 31,266.7 | 1.06× faster |
| Array method: max | 1,024 elements | 380.6 | 358.6 | 1.06× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,544.6 | 1,455.4 | 1.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,356.3 | 2,219.1 | 1.06× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 23,000.0 | 21,660.0 | 1.06× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 8,110.0 | 7,634.0 | 1.06× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 281.0 | 264.5 | 1.06× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,492.3 | 1,404.6 | 1.06× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 10,733.3 | 10,100.0 | 1.06× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 36,666.7 | 34,500.0 | 1.06× faster |
| cos | 1,024 elements | 3,882.7 | 3,651.9 | 1.06× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 1,661.9 | 1,561.9 | 1.06× faster |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,461.3 | 5,127.7 | 1.07× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 4,687.5 | 4,400.0 | 1.07× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,260.0 | 13,380.0 | 1.07× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,600.0 | 11,820.0 | 1.07× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 11,983.3 | 11,233.3 | 1.07× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 12,760.0 | 11,960.0 | 1.07× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 38,333.3 | 35,900.0 | 1.07× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 8,262.5 | 7,737.5 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,188.0 | 5,790.0 | 1.07× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,492.8 | 5,139.1 | 1.07× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 8,525.0 | 7,975.0 | 1.07× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,220.0 | 13,300.0 | 1.07× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 39,112.0 | 36,568.0 | 1.07× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 405.0 | 378.5 | 1.07× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 7,963.3 | 7,440.1 | 1.07× faster |
| Arguments: unique equal nan | 512 elements | 5,460.0 | 5,100.0 | 1.07× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 4,712.5 | 4,400.0 | 1.07× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 14,460.0 | 13,500.0 | 1.07× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 15,940.0 | 14,880.0 | 1.07× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,620.0 | 12,700.0 | 1.07× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 15,940.0 | 14,860.0 | 1.07× faster |
| arctan | 1,024 elements | 2,859.0 | 2,664.3 | 1.07× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 7,414.0 | 6,904.0 | 1.07× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 23,240.0 | 21,640.0 | 1.07× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,562.5 | 1,454.2 | 1.07× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 13,540.0 | 12,600.0 | 1.07× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 15,940.0 | 14,800.0 | 1.08× faster |
| sin out **Below 2.0×** | 512 elements | 1,910.0 | 1,770.0 | 1.08× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,740.0 | 11,800.0 | 1.08× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,867.2 | 2,654.7 | 1.08× faster |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,657.8 | 5,232.7 | 1.08× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,136.5 | 5,673.5 | 1.08× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,475.4 | 1,363.1 | 1.08× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,268.5 | 8,562.5 | 1.08× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 10,483.3 | 9,683.3 | 1.08× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 359.5 | 332.0 | 1.08× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,560.0 | 12,520.0 | 1.08× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 269.7 | 249.0 | 1.08× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,200.0 | 1.08× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 11,684.5 | 10,766.8 | 1.09× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 5,518.2 | 5,081.8 | 1.09× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,525.0 | 1,404.2 | 1.09× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 6,963.2 | 6,410.7 | 1.09× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 43,648.8 | 40,174.3 | 1.09× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,612.8 | 5,165.2 | 1.09× faster |
| Contour: read-only buffer | 100 × 2, float64 | 274.5 | 252.5 | 1.09× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 30,600.0 | 28,133.3 | 1.09× faster |
| arcsin | 1,024 elements | 3,554.5 | 3,265.0 | 1.09× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 38,799.7 | 35,633.3 | 1.09× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 12,000.0 | 11,016.7 | 1.09× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 12,680.0 | 11,640.0 | 1.09× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 976,480.0 | 896,320.0 | 1.09× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 3,718.2 | 3,409.1 | 1.09× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 4,800.0 | 4,400.0 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 11,270.5 | 10,327.0 | 1.09× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 32,933.3 | 30,166.7 | 1.09× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 33,466.7 | 30,633.3 | 1.09× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 5,391.7 | 4,925.0 | 1.09× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 13,800.0 | 12,600.0 | 1.10× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,980.0 | 12,760.0 | 1.10× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 4,725.0 | 4,312.5 | 1.10× faster |
| Array method: tolist | 3 elements | 72.2 | 65.9 | 1.10× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 9,002.0 | 8,202.0 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 43,119.0 | 39,261.5 | 1.10× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 31,033.3 | 28,233.3 | 1.10× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,327.0 | 5,755.5 | 1.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 13,540.0 | 12,280.0 | 1.10× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,676.0 | 2,425.5 | 1.10× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 4,800.0 | 4,350.0 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 87.0 | 78.7 | 1.10× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 13,600.0 | 12,300.0 | 1.11× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,600.0 | 12,300.0 | 1.11× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 3,763.6 | 3,400.0 | 1.11× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,179,580.0 | 1,065,220.0 | 1.11× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 14,200.0 | 12,820.0 | 1.11× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,213.5 | 5,607.0 | 1.11× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 5,500.0 | 4,954.5 | 1.11× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 10,733.3 | 9,666.7 | 1.11× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 223,497.2 | 201,111.7 | 1.11× faster |
| Array method: tolist | 1,024 elements | 8,482.1 | 7,620.5 | 1.11× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,552.3 | 1,394.0 | 1.11× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,667.0 | 2,395.0 | 1.11× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,194.5 | 2,854.3 | 1.12× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,740.0 | 11,380.0 | 1.12× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 12,680.0 | 11,320.0 | 1.12× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 3,809.1 | 3,400.0 | 1.12× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,569.2 | 1,400.5 | 1.12× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,740.0 | 11,360.0 | 1.12× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 371.5 | 331.0 | 1.12× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 45,766.7 | 40,766.7 | 1.12× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 369.0 | 328.5 | 1.12× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 8,525.0 | 7,587.5 | 1.12× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 12,720.0 | 11,320.0 | 1.12× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,559.5 | 1,387.5 | 1.12× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 223,339.2 | 198,683.7 | 1.12× faster |
| Array method: transpose | 1,024 elements | 133.5 | 118.8 | 1.12× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,563.2 | 1,389.8 | 1.12× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 224,672.2 | 199,614.5 | 1.13× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 224,695.2 | 199,352.0 | 1.13× faster |
| sin | 1,024 elements | 3,828.2 | 3,391.9 | 1.13× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 39,333.3 | 34,833.3 | 1.13× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 5,366.7 | 4,741.7 | 1.13× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,225,380.0 | 1,081,880.0 | 1.13× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 1,717.2 | 1,516.0 | 1.13× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,576.7 | 1,391.0 | 1.13× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 747.4 | 658.8 | 1.13× faster |
| Array method: tobytes | 3 elements | 57.3 | 50.5 | 1.13× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,002.1 | 881.3 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 90.8 | 79.8 | 1.14× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 1,837.5 | 1,614.6 | 1.14× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 415.5 | 365.0 | 1.14× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 8,512.5 | 7,475.0 | 1.14× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,558.0 | 1,368.0 | 1.14× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 388,693.0 | 341,243.0 | 1.14× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 379.5 | 332.5 | 1.14× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 401.5 | 351.5 | 1.14× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 313.0 | 274.0 | 1.14× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 374.5 | 327.5 | 1.14× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 16,110.8 | 14,087.3 | 1.14× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,596.3 | 1,395.2 | 1.14× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 8,982.0 | 7,850.0 | 1.14× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 393.5 | 343.5 | 1.15× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,646.5 | 7,546.0 | 1.15× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 685.2 | 597.2 | 1.15× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 5,854.5 | 5,100.0 | 1.15× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 5,527.3 | 4,809.1 | 1.15× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,260.2 | 1,096.0 | 1.15× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 13,266.7 | 11,533.3 | 1.15× faster |
| Contour: minimum identical | 10,000 elements | 2,060.0 | 1,790.0 | 1.15× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,137.5 | 2,725.0 | 1.15× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 4,033.3 | 3,500.0 | 1.15× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 389,658.2 | 338,112.0 | 1.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 2,944.1 | 2,552.0 | 1.15× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 388,653.5 | 336,881.0 | 1.15× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 387,552.7 | 335,683.5 | 1.15× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 5,418.2 | 4,690.9 | 1.16× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,549.0 | 7,397.0 | 1.16× faster |
| tan | 1,024 elements | 4,343.4 | 3,755.5 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,034.8 | 894.7 | 1.16× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 5,836.4 | 5,045.5 | 1.16× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 9,454.8 | 8,159.0 | 1.16× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,223.8 | 2,781.0 | 1.16× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 216,711.2 | 186,626.7 | 1.16× faster |
| Arguments: bincount weights | 512 elements | 790.0 | 680.0 | 1.16× faster |
| Contour: minimum identical | 16,384 elements | 3,350.0 | 2,883.3 | 1.16× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 5,863.6 | 5,045.5 | 1.16× faster |
| Arguments: tobytes order | 8 × 3, float64 | 202.0 | 173.8 | 1.16× faster |
| argsort | 64 × 64, bool, strided axis 0 | 22,565.0 | 19,396.5 | 1.16× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 87,566.7 | 75,200.0 | 1.16× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 2,991.4 | 2,568.7 | 1.16× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 4,550.0 | 3,900.0 | 1.17× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 120.0 | 1.17× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 120.0 | 1.17× faster |
| Arguments: astype copy | 512 × 3, float64 | 140.0 | 120.0 | 1.17× faster |
| in-place power | 3 elements | 700.0 | 600.0 | 1.17× faster |
| Contour: minimum identical | 2,048 elements | 460.8 | 394.8 | 1.17× faster |
| Contour: read-only buffer | 36 × 2, float64 | 295.5 | 253.0 | 1.17× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 2,661.0 | 2,278.2 | 1.17× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 12,077.0 | 10,331.5 | 1.17× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 215,536.7 | 184,374.0 | 1.17× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 215,763.0 | 184,414.0 | 1.17× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,015.0 | 5,135.0 | 1.17× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 7,812.5 | 6,662.5 | 1.17× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,558.0 | 1,328.0 | 1.17× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,555.0 | 2,176.5 | 1.17× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 1,560.0 | 1,328.0 | 1.17× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 218,301.0 | 185,679.7 | 1.18× faster |
| pow | 1,024 elements | 6,361.7 | 5,408.5 | 1.18× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 5,685.7 | 4,828.6 | 1.18× faster |
| power | 1,024 elements | 6,340.9 | 5,377.7 | 1.18× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,466.0 | 2,091.0 | 1.18× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 415,462.2 | 352,127.5 | 1.18× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 87,733.3 | 74,266.7 | 1.18× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 12,153.0 | 10,283.5 | 1.18× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 33,566.7 | 28,400.0 | 1.18× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 3,357.1 | 2,838.1 | 1.18× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,562.0 | 1,318.0 | 1.19× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 33,033.3 | 27,866.7 | 1.19× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 1,992.5 | 1,680.5 | 1.19× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 7,162.5 | 6,037.5 | 1.19× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 5,554.5 | 4,681.8 | 1.19× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 401.0 | 338.0 | 1.19× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 5,554.5 | 4,681.8 | 1.19× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 2,908.3 | 2,450.0 | 1.19× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 3,745.5 | 3,154.5 | 1.19× faster |
| ravel multi index | 3 elements | 527.0 | 443.7 | 1.19× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 11,600.0 | 9,760.0 | 1.19× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 7,775.0 | 6,537.5 | 1.19× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 47,833.3 | 40,200.0 | 1.19× faster |
| bincount | 1,024 elements | 1,067.5 | 896.7 | 1.19× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 666.7 | 559.5 | 1.19× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 2,975.0 | 2,495.8 | 1.19× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 7,837.5 | 6,575.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 80.5 | 67.5 | 1.19× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 7,175.0 | 6,012.5 | 1.19× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 357.5 | 299.5 | 1.19× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 7,987.5 | 6,687.5 | 1.19× faster |
| linalg.det | 32 × 32 | 5,097.5 | 4,267.6 | 1.19× faster |
| Array method: reshape | 1,024 elements | 112.3 | 94.0 | 1.19× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 8,200.0 | 6,862.5 | 1.19× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 51,900.0 | 43,433.3 | 1.19× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 40,333.3 | 33,733.3 | 1.20× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 1,950.0 | 1,630.0 | 1.20× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 8,212.5 | 6,862.5 | 1.20× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,680.0 | 9,760.0 | 1.20× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 5,358.3 | 4,475.0 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 98.2 | 82.0 | 1.20× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 1,988.5 | 1,659.0 | 1.20× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 7,137.5 | 5,950.0 | 1.20× faster |
| Arguments: bincount minlength | 512 elements | 720.0 | 600.0 | 1.20× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 8,325.0 | 6,937.5 | 1.20× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 8,312.5 | 6,925.0 | 1.20× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 8,000.0 | 6,662.5 | 1.20× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 3,338.1 | 2,776.2 | 1.20× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,600.0 | 1,330.0 | 1.20× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,875.5 | 2,389.8 | 1.20× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 8,227.3 | 6,836.4 | 1.20× faster |
| Contour: bound column add | 1,000 × 2, float64 | 410.5 | 341.0 | 1.20× faster |
| unique | 1,024 elements | 6,738.3 | 5,595.7 | 1.20× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 3,688.7 | 3,062.7 | 1.20× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 7,800.0 | 1.21× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 404.5 | 335.5 | 1.21× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 7,162.5 | 5,937.5 | 1.21× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 7,162.5 | 5,937.5 | 1.21× faster |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 10,696.3 | 8,850.5 | 1.21× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 87,333.3 | 72,233.3 | 1.21× faster |
| Array protocol: reversed | 3 int64 elements | 159.8 | 131.9 | 1.21× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,754.5 | 6,401.0 | 1.21× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 165.5 | 136.5 | 1.21× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,041.3 | 4,156.7 | 1.21× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 422,798.5 | 348,451.5 | 1.21× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 427,631.0 | 352,116.5 | 1.21× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,753.7 | 3,914.3 | 1.21× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 3,661.7 | 3,012.5 | 1.22× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 54,833.3 | 45,066.7 | 1.22× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,540.0 | 6,193.5 | 1.22× faster |
| Array method: transpose | 3 elements | 142.0 | 116.5 | 1.22× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 6,255.0 | 5,127.2 | 1.22× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 7,137.5 | 5,850.0 | 1.22× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,225.0 | 2,643.0 | 1.22× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 343.5 | 281.3 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 220.0 | 180.0 | 1.22× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 7,150.0 | 5,850.0 | 1.22× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| log2 | 1,024 elements | 3,329.0 | 2,723.0 | 1.22× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,185.7 | 2,604.8 | 1.22× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 412.5 | 337.0 | 1.22× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,168.7 | 5,038.0 | 1.22× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 5,845.5 | 4,772.7 | 1.22× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 5,790.9 | 4,727.3 | 1.23× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,780.0 | 12,880.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 7,500.0 | 1.23× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 5,366.7 | 4,375.0 | 1.23× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 423,176.2 | 344,956.5 | 1.23× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 401.5 | 327.0 | 1.23× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 7,200.0 | 5,862.5 | 1.23× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,192.0 | 7,484.0 | 1.23× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,223.8 | 2,619.0 | 1.23× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 6,230.5 | 5,061.5 | 1.23× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,000.0 | 40,600.0 | 1.23× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 10,419.1 | 8,456.6 | 1.23× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 6,154.5 | 4,990.9 | 1.23× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 2,883.3 | 2,337.5 | 1.23× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 10,239.8 | 8,294.9 | 1.23× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 53,500.0 | 43,333.3 | 1.23× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 372.5 | 301.5 | 1.24× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 3,769.3 | 3,049.0 | 1.24× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,214.3 | 2,600.0 | 1.24× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,119.0 | 4,947.7 | 1.24× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,170,400.0 | 945,939.8 | 1.24× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 5,445.5 | 4,400.0 | 1.24× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,095,379.8 | 884,940.0 | 1.24× faster |
| Contour: isfinite all | 4,096 elements | 887.5 | 716.7 | 1.24× faster |
| isclose | 128 × 128, strided int64, broadcast column | 41,740.8 | 33,688.5 | 1.24× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 6,070.3 | 4,898.5 | 1.24× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 310.0 | 250.0 | 1.24× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 55,600.0 | 44,800.0 | 1.24× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,045.5 | 7,284.5 | 1.24× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 12,080.0 | 9,720.0 | 1.24× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,218.0 | 980.0 | 1.24× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,067,739.8 | 858,980.0 | 1.24× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 5,481.8 | 4,409.1 | 1.24× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 972,780.0 | 781,759.8 | 1.24× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 89,233.3 | 71,666.7 | 1.25× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 6,963.6 | 5,590.9 | 1.25× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,776.5 | 5,438.5 | 1.25× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 374.0 | 300.0 | 1.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,100.0 | 8,100.0 | 1.25× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,217.2 | 2,578.5 | 1.25× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 3,752.5 | 3,007.0 | 1.25× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 6,294.0 | 5,043.0 | 1.25× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,637.5 | 5,318.0 | 1.25× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 337.7 | 270.5 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,200.0 | 1.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 8,000.0 | 1.25× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 5,500.0 | 4,400.0 | 1.25× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,238.1 | 2,590.5 | 1.25× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 2,937.5 | 2,350.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,250.0 | 1,000.0 | 1.25× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 337.7 | 270.0 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,411.5 | 1,127.5 | 1.25× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 6,227.3 | 4,972.7 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,400.0 | 7,500.0 | 1.25× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 5,981.8 | 4,772.7 | 1.25× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 5,453.5 | 4,348.8 | 1.25× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 5,545.5 | 4,418.2 | 1.26× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,228.0 | 978.0 | 1.26× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 875.4 | 696.9 | 1.26× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 3,909.1 | 3,109.1 | 1.26× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 5,981.8 | 4,754.5 | 1.26× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,466.7 | 40,100.0 | 1.26× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 323.5 | 257.0 | 1.26× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,963.6 | 5,527.3 | 1.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,051.8 | 834.8 | 1.26× faster |
| Arguments: astype copy | 8 × 3, float64 | 96.7 | 76.7 | 1.26× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 339.7 | 269.5 | 1.26× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 5,963.6 | 4,727.3 | 1.26× faster |
| squared length | 16,384 values, packed bool | 643.3 | 509.8 | 1.26× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 5,954.5 | 4,718.2 | 1.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,055.3 | 836.0 | 1.26× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,380.0 | 10,600.0 | 1.26× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,245.5 | 4,945.5 | 1.26× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,266.0 | 1,002.0 | 1.26× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 2,975.0 | 2,354.2 | 1.26× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 5,563.6 | 4,400.0 | 1.26× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 2,925.0 | 2,312.5 | 1.26× faster |
| Arguments: take clip | 512 × 3, float64 | 1,480.0 | 1,170.0 | 1.26× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,295.2 | 1,814.3 | 1.27× faster |
| Arguments: full dtype | 512 × 3, int64 | 810.0 | 640.0 | 1.27× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,313.8 | 4,987.0 | 1.27× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,085,279.8 | 857,200.0 | 1.27× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 987,880.0 | 780,140.0 | 1.27× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 5,572.7 | 4,400.0 | 1.27× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,254.5 | 4,936.4 | 1.27× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 5,563.6 | 4,390.9 | 1.27× faster |
| Contour: read-only buffer | 12 × 2, float64 | 305.5 | 241.0 | 1.27× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 1,754.2 | 1,383.3 | 1.27× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 367.3 | 289.5 | 1.27× faster |
| count nonzero | 16,384 values, packed bool | 644.5 | 507.5 | 1.27× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 352.0 | 277.0 | 1.27× faster |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 13,015.8 | 10,242.5 | 1.27× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 13,117.0 | 10,321.3 | 1.27× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 6,354.5 | 4,990.9 | 1.27× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 23,100.0 | 18,133.3 | 1.27× faster |
| argmax | 1,024 elements | 717.5 | 563.0 | 1.27× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,036.4 | 4,736.4 | 1.27× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 3,338.1 | 2,619.0 | 1.27× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,520.0 | 5,115.0 | 1.27× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 343.0 | 269.0 | 1.28× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,260.0 | 988.0 | 1.28× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 1,793.8 | 1,406.3 | 1.28× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 23,100.0 | 18,100.0 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,186.3 | 34,617.8 | 1.28× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 91,566.7 | 71,700.0 | 1.28× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 92,333.3 | 72,233.3 | 1.28× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 4,975.0 | 3,891.7 | 1.28× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 865.0 | 676.5 | 1.28× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 6,336.3 | 4,954.5 | 1.28× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,208,919.8 | 943,280.0 | 1.28× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 384.0 | 299.5 | 1.28× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 3,554.2 | 2,770.8 | 1.28× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 23,033.3 | 17,933.3 | 1.28× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,617.2 | 2,813.8 | 1.29× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 2,966.3 | 2,307.2 | 1.29× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 15,660.0 | 12,180.0 | 1.29× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,400.0 | 1.29× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 23,066.7 | 17,933.3 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,166.1 | 906.4 | 1.29× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 8,562.5 | 6,650.0 | 1.29× faster |
| log | 1,024 elements | 3,719.7 | 2,887.7 | 1.29× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 6,481.8 | 5,000.0 | 1.30× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 12,079.2 | 9,307.8 | 1.30× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 13,333.3 | 10,266.7 | 1.30× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 3,637.5 | 2,800.0 | 1.30× faster |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 13,359.5 | 10,276.0 | 1.30× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,581.0 | 2,752.4 | 1.30× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 10,828.1 | 8,318.4 | 1.30× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 19,933.3 | 15,300.0 | 1.30× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 5,581.8 | 4,281.8 | 1.30× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 362.5 | 278.0 | 1.30× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 37,600.0 | 28,833.3 | 1.30× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,016.7 | 779.2 | 1.30× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 5,685.7 | 4,357.1 | 1.30× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,236.0 | 6,310.0 | 1.31× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 390.5 | 299.0 | 1.31× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 367.0 | 281.0 | 1.31× faster |
| fmax | 1,024 elements | 437.0 | 334.5 | 1.31× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 366.5 | 280.5 | 1.31× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,556.7 | 2,721.0 | 1.31× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 3,414.3 | 2,609.5 | 1.31× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 10,018.7 | 7,656.0 | 1.31× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 392.0 | 299.0 | 1.31× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,554.5 | 4,236.4 | 1.31× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 8,227.3 | 6,263.6 | 1.31× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,204.8 | 2,438.1 | 1.31× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 3,600.0 | 2,737.5 | 1.32× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,629.5 | 2,757.5 | 1.32× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,966.8 | 2,252.7 | 1.32× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 1,762.5 | 1,337.5 | 1.32× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 354.5 | 269.0 | 1.32× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 26,666.7 | 20,233.3 | 1.32× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 4,991.7 | 3,783.3 | 1.32× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 1,831.2 | 1,387.5 | 1.32× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,518.2 | 4,936.4 | 1.32× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 399.0 | 302.0 | 1.32× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 26,733.3 | 20,233.3 | 1.32× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 2,900.0 | 2,191.7 | 1.32× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 2,929.2 | 2,212.5 | 1.32× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,139.5 | 6,147.5 | 1.32× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 191,137.0 | 144,335.0 | 1.32× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 371.5 | 280.5 | 1.32× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 305.0 | 230.0 | 1.33× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 4,975.0 | 3,750.0 | 1.33× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 366.0 | 275.5 | 1.33× faster |
| determinant | 32 × 32 | 5,133.7 | 3,864.2 | 1.33× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 212,600.0 | 159,948.2 | 1.33× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 370.3 | 278.3 | 1.33× faster |
| in-place true divide | 1,024 elements | 1,200.0 | 900.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,050.0 | 1.33× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 26,633.3 | 19,966.7 | 1.33× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 7,862.5 | 5,887.5 | 1.34× faster |
| isfinite | 1,024 elements | 310.3 | 232.0 | 1.34× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 3,890.9 | 2,909.1 | 1.34× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 4,572.7 | 3,418.2 | 1.34× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,006.3 | 752.1 | 1.34× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 623.2 | 465.5 | 1.34× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 7,850.0 | 5,862.5 | 1.34× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 26,700.0 | 19,933.3 | 1.34× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,360.0 | 1,015.0 | 1.34× faster |
| Array method: ravel | 1,024 elements | 71.1 | 53.1 | 1.34× faster |
| Array method: ravel | 3 elements | 71.4 | 53.3 | 1.34× faster |
| float64 | scalar 1,024 | 68.5 | 51.0 | 1.34× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 1,752.1 | 1,302.1 | 1.35× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 5,091.7 | 3,783.3 | 1.35× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,276.2 | 2,433.3 | 1.35× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 386.0 | 286.5 | 1.35× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,500.0 | 6,300.0 | 1.35× faster |
| Arguments: empty dtype | 8 × 3, int64 | 161.7 | 119.7 | 1.35× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 358.0 | 265.0 | 1.35× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 8,875.0 | 6,562.5 | 1.35× faster |
| Arguments: identity dtype | 512 × 512, int64 | 19,610.0 | 14,500.0 | 1.35× faster |
| hypot | 1,024 elements | 3,743.5 | 2,766.5 | 1.35× faster |
| Arguments: ravel multi index modes | 8 elements | 515.0 | 380.5 | 1.35× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,236.4 | 5,345.5 | 1.35× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 3,566.7 | 2,633.3 | 1.35× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,706.5 | 2,736.5 | 1.35× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 824.0 | 608.2 | 1.35× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 9,162.5 | 6,762.5 | 1.35× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 7,962.5 | 5,875.0 | 1.36× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 4,850.0 | 3,575.0 | 1.36× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 10,399.2 | 7,662.9 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,700.0 | 6,400.0 | 1.36× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 752.6 | 553.6 | 1.36× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,224.0 | 5,313.0 | 1.36× faster |
| absolute | 1,024 elements | 329.5 | 242.3 | 1.36× faster |
| Array method: reshape | 3 elements | 110.6 | 81.4 | 1.36× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 23,133.3 | 17,000.0 | 1.36× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 23,166.7 | 17,000.0 | 1.36× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 20,133.3 | 14,766.7 | 1.36× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 8,354.5 | 6,127.3 | 1.36× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,100.0 | 1.36× faster |
| Output reuse: take **Below 2.0×** | 512 × 3, float64 | 1,648.8 | 1,209.0 | 1.36× faster |
| abs | 1,024 elements | 331.1 | 242.7 | 1.36× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,800.0 | 2,050.0 | 1.37× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 3,484.5 | 2,550.5 | 1.37× faster |
| Contour: column slice add | 1,000 × 2, float64 | 607.5 | 444.5 | 1.37× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 950.0 | 1.37× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,128.0 | 5,202.0 | 1.37× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 10,776.6 | 7,857.8 | 1.37× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 350.5 | 255.5 | 1.37× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 363.0 | 264.5 | 1.37× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 1,804.2 | 1,312.5 | 1.37× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 391,739.8 | 284,980.0 | 1.37× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,323.8 | 1,690.5 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.37× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.37× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.37× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 23,066.3 | 16,766.7 | 1.38× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 1,764.6 | 1,281.3 | 1.38× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 10,343.7 | 7,505.1 | 1.38× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 387.5 | 281.0 | 1.38× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 390,560.0 | 283,040.0 | 1.38× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 23,133.3 | 16,733.3 | 1.38× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 409.5 | 296.0 | 1.38× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,010.0 | 730.0 | 1.38× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,145,880.0 | 827,420.0 | 1.38× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 367.0 | 265.0 | 1.38× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 1,783.3 | 1,287.5 | 1.39× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,516.7 | 6,855.3 | 1.39× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 416.0 | 299.5 | 1.39× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,104,520.0 | 794,980.0 | 1.39× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,836.4 | 9,209.1 | 1.39× faster |
| Arguments: ones dtype | 512 × 3, int64 | 795.0 | 570.0 | 1.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 670.0 | 480.0 | 1.40× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 6,751.0 | 4,831.5 | 1.40× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 366.0 | 261.5 | 1.40× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 997.0 | 712.3 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 393.0 | 280.5 | 1.40× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 19,800.0 | 14,100.0 | 1.40× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,036.4 | 5,009.1 | 1.40× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 26,666.7 | 18,966.7 | 1.41× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,812.5 | 3,415.0 | 1.41× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 4,983.3 | 3,533.3 | 1.41× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 26,800.0 | 19,000.0 | 1.41× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,520.0 | 1,076.9 | 1.41× faster |
| Arguments: astype dtype | 512 × 3, float64 | 480.0 | 340.0 | 1.41× faster |
| Arguments: interp boundaries | 512 elements | 1,610.0 | 1,140.0 | 1.41× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 4,666.7 | 3,300.0 | 1.41× faster |
| float64 | scalar 3 | 76.7 | 54.2 | 1.41× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 404.0 | 285.5 | 1.42× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 4,958.3 | 3,500.0 | 1.42× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 260,120.0 | 183,560.0 | 1.42× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 320.0 | 225.5 | 1.42× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 344.5 | 242.5 | 1.42× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,018.2 | 4,227.3 | 1.42× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 26,633.3 | 18,700.0 | 1.42× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 292.5 | 205.3 | 1.43× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,036.4 | 4,936.4 | 1.43× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 106,168.0 | 74,412.0 | 1.43× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 783.5 | 549.0 | 1.43× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 26,700.0 | 18,700.0 | 1.43× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 53,666.7 | 37,533.3 | 1.43× faster |
| Arguments: full like dtype | 512 × 3, int64 | 930.0 | 650.0 | 1.43× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 364.5 | 254.5 | 1.43× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 356.5 | 248.5 | 1.43× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 353.0 | 246.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,566.0 | 1,090.6 | 1.44× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 262,940.0 | 183,080.0 | 1.44× faster |
| maximum | 1,024 elements | 379.6 | 264.1 | 1.44× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 360.0 | 250.5 | 1.44× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 293.0 | 203.5 | 1.44× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,800.0 | 3,333.3 | 1.44× faster |
| sqrt | 1,024 elements | 477.1 | 331.3 | 1.44× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,072.0 | 3,521.5 | 1.44× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 412.0 | 286.0 | 1.44× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 50,300.0 | 34,900.0 | 1.44× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 20,466.7 | 14,200.0 | 1.44× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 37,566.7 | 26,033.3 | 1.44× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 53,600.0 | 37,133.3 | 1.44× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 53,133.3 | 36,800.0 | 1.44× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 180.5 | 125.0 | 1.44× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 4,983.3 | 3,450.0 | 1.44× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 50,410.8 | 34,893.3 | 1.44× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 8,845.5 | 6,118.2 | 1.45× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 3,195.8 | 2,208.3 | 1.45× faster |
| exp | 1,024 elements | 3,088.5 | 2,131.0 | 1.45× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 4,991.7 | 3,441.7 | 1.45× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 422,366.7 | 291,166.7 | 1.45× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 55,766.7 | 38,400.0 | 1.45× faster |
| integer multiply | 1,024 elements, int64 | 526.1 | 362.2 | 1.45× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 62,700.0 | 43,166.7 | 1.45× faster |
| zeros | 1,024 elements | 156.6 | 107.7 | 1.45× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 44,200.0 | 30,400.0 | 1.45× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,818.2 | 6,063.6 | 1.45× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 44,133.3 | 30,300.0 | 1.46× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,346.0 | 924.0 | 1.46× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 2,954.5 | 2,027.3 | 1.46× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 311.0 | 213.2 | 1.46× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 30,600.0 | 20,966.7 | 1.46× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 387.0 | 265.0 | 1.46× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 890.8 | 609.2 | 1.46× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 53,100.0 | 36,300.0 | 1.46× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,836.4 | 8,772.7 | 1.46× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 2,050.0 | 1.46× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 412.5 | 281.5 | 1.47× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 355.5 | 242.5 | 1.47× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 750.0 | 1.47× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 761.5 | 519.0 | 1.47× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 422,266.7 | 287,600.0 | 1.47× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 62,600.0 | 42,633.3 | 1.47× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 3,470.8 | 2,362.5 | 1.47× faster |
| Arguments: empty dtype | 512 × 3, int64 | 250.0 | 170.0 | 1.47× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 105,550.0 | 71,774.0 | 1.47× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 389.0 | 264.5 | 1.47× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 13,366.7 | 9,083.3 | 1.47× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 2,300.0 | 1,562.5 | 1.47× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 2,300.0 | 1,562.5 | 1.47× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 771.5 | 524.0 | 1.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 590.0 | 400.0 | 1.47× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 20,166.7 | 13,666.7 | 1.48× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 10,684.5 | 7,234.9 | 1.48× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 875.4 | 592.3 | 1.48× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 55,133.3 | 37,300.0 | 1.48× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 283.2 | 191.5 | 1.48× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 53,800.0 | 36,366.7 | 1.48× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 3,650.0 | 1.48× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 751.0 | 507.5 | 1.48× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 6,727.3 | 4,545.5 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,607.8 | 1,759.8 | 1.48× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 1,230.0 | 830.0 | 1.48× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 53,866.7 | 36,333.3 | 1.48× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,509.1 | 5,063.6 | 1.48× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 13,366.7 | 9,000.0 | 1.49× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,460.2 | 2,328.9 | 1.49× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 3,516.7 | 2,366.7 | 1.49× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 2,890.9 | 1,945.5 | 1.49× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 51,633.3 | 34,733.3 | 1.49× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 3,587.5 | 2,412.5 | 1.49× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 361.5 | 243.0 | 1.49× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 3,645.8 | 2,445.8 | 1.49× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 362.5 | 243.0 | 1.49× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 363.5 | 243.5 | 1.49× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 3,645.8 | 2,441.7 | 1.49× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 2,345.8 | 1,570.8 | 1.49× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 3,562.5 | 2,383.3 | 1.49× faster |
| Array method: astype | 1,024 elements | 367.1 | 245.4 | 1.50× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 52,900.0 | 35,333.3 | 1.50× faster |
| integer negative | 1,024 elements, int64 | 322.0 | 215.0 | 1.50× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,304.8 | 1,538.1 | 1.50× faster |
| sqrt out **Below 2.0×** | 512 elements | 405.0 | 270.0 | 1.50× faster |
| where(condition): 1d | 8 elements | 240.0 | 160.0 | 1.50× faster |
| in-place floor divide | 3 elements | 900.0 | 600.0 | 1.50× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 20,400.0 | 13,600.0 | 1.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| in-place multiply | 3 elements | 900.0 | 600.0 | 1.50× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 52,966.7 | 35,300.0 | 1.50× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 755.5 | 503.0 | 1.50× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 50,733.3 | 33,766.7 | 1.50× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 264,780.0 | 176,220.0 | 1.50× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 3,575.0 | 2,379.2 | 1.50× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 405.0 | 269.5 | 1.50× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 17,233.3 | 11,466.7 | 1.50× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 30,366.7 | 20,200.0 | 1.50× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 402.5 | 267.5 | 1.50× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 53,033.3 | 35,233.3 | 1.51× faster |
| isinf | 1,024 elements | 316.5 | 210.3 | 1.51× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 3,670.8 | 2,437.5 | 1.51× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 368.5 | 244.5 | 1.51× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 27,566.7 | 18,266.7 | 1.51× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 61,533.3 | 40,766.7 | 1.51× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 30,366.7 | 20,100.0 | 1.51× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 6,800.0 | 4,500.0 | 1.51× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 3,420.8 | 2,262.5 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,448.4 | 957.8 | 1.51× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,180.0 | 780.0 | 1.51× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 4,533.5 | 2,996.5 | 1.51× faster |
| square | 1,024 elements | 348.8 | 230.5 | 1.51× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 324.0 | 214.0 | 1.51× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 7,192.0 | 4,750.0 | 1.51× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 397.0 | 262.0 | 1.52× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,427.3 | 4,900.0 | 1.52× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 368.5 | 243.0 | 1.52× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 3,375.0 | 2,225.0 | 1.52× faster |
| floor | 1,024 elements | 323.0 | 212.8 | 1.52× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 3,687.5 | 2,429.2 | 1.52× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 495.5 | 326.0 | 1.52× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 27,666.7 | 18,200.0 | 1.52× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 17,233.3 | 11,333.3 | 1.52× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 30,333.3 | 19,933.3 | 1.52× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 365.5 | 240.0 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,819.9 | 1,194.9 | 1.52× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 27,033.3 | 17,733.3 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,050.0 | 2,000.0 | 1.53× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 426,800.0 | 279,800.0 | 1.53× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 28,000.0 | 18,333.3 | 1.53× faster |
| ceil | 1,024 elements | 327.6 | 214.4 | 1.53× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 324.0 | 212.0 | 1.53× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 54,866.7 | 35,900.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,516.4 | 992.2 | 1.53× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 3,658.3 | 2,391.7 | 1.53× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 425,966.7 | 278,300.0 | 1.53× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 322.0 | 210.0 | 1.53× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 13,216.7 | 8,616.7 | 1.53× faster |
| where | 1,024 elements | 952.7 | 621.1 | 1.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,609.8 | 1,700.4 | 1.53× faster |
| iterable | 1,024 elements | 71.0 | 46.2 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 17,300.0 | 11,266.7 | 1.54× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,141.7 | 2,045.8 | 1.54× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 28,000.0 | 18,233.3 | 1.54× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 804.0 | 523.5 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 16,800.0 | 10,933.3 | 1.54× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 375.0 | 244.0 | 1.54× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 210,200.0 | 136,766.7 | 1.54× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 650.0 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,745.3 | 1,134.0 | 1.54× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 210,633.3 | 136,733.3 | 1.54× faster |
| rint | 1,024 elements | 353.3 | 229.3 | 1.54× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 254,620.0 | 165,240.0 | 1.54× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,201.0 | 779.4 | 1.54× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 54,400.0 | 35,300.0 | 1.54× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 431,400.0 | 279,866.7 | 1.54× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 584.2 | 379.0 | 1.54× faster |
| where(condition): 2d | 8 × 2 | 370.0 | 240.0 | 1.54× faster |
| trunc | 1,024 elements | 348.0 | 225.2 | 1.54× faster |
| in-place bitwise or | 3 elements | 850.0 | 550.0 | 1.55× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 17,466.7 | 11,300.0 | 1.55× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 251.3 | 162.5 | 1.55× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 366.5 | 237.0 | 1.55× faster |
| integer operator.multiply | 1,024 elements, int64 | 537.5 | 347.6 | 1.55× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 214,266.7 | 138,533.3 | 1.55× faster |
| negative | 1,024 elements | 333.7 | 215.5 | 1.55× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,854.5 | 8,300.0 | 1.55× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 13,350.0 | 8,616.7 | 1.55× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 194.5 | 125.5 | 1.55× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,208.2 | 779.4 | 1.55× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 377.0 | 243.0 | 1.55× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 210,800.0 | 135,766.7 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,550.0 | 998.0 | 1.55× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,138,160.0 | 732,680.0 | 1.55× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 776.0 | 499.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 56,300.0 | 36,180.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,497.7 | 961.7 | 1.56× faster |
| isclose | 128 × 128, strided float64, broadcast column | 40,889.0 | 26,248.8 | 1.56× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 353.0 | 226.5 | 1.56× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,137.5 | 2,012.5 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,700.8 | 1,090.6 | 1.56× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 14,672.5 | 9,402.8 | 1.56× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 390.5 | 250.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,544.9 | 988.7 | 1.56× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 216,566.7 | 138,533.3 | 1.56× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 13,550.0 | 8,666.7 | 1.56× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,718.2 | 5,572.7 | 1.56× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 332.0 | 212.0 | 1.57× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 423.0 | 270.0 | 1.57× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 390.0 | 248.5 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,536.3 | 978.5 | 1.57× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 433,900.0 | 276,133.3 | 1.57× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place add | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place subtract | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,345.5 | 7,854.5 | 1.57× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 321.8 | 204.5 | 1.57× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 827.0 | 525.5 | 1.57× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 27,266.7 | 17,300.0 | 1.58× faster |
| allclose | 128 × 128, strided float64, broadcast column | 41,731.3 | 26,471.3 | 1.58× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,245.5 | 5,863.6 | 1.58× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 32,700.0 | 20,733.3 | 1.58× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 32,733.3 | 20,733.3 | 1.58× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 11,445.8 | 7,249.2 | 1.58× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 900.0 | 570.0 | 1.58× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,687.5 | 13,092.0 | 1.58× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 19,500.0 | 12,340.0 | 1.58× faster |
| prod | 1,024 elements | 1,730.5 | 1,095.0 | 1.58× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 60,533.3 | 38,300.0 | 1.58× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 1,785.4 | 1,129.2 | 1.58× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 32,733.3 | 20,700.0 | 1.58× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 477.8 | 302.0 | 1.58× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 32,700.0 | 20,666.7 | 1.58× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 13,583.3 | 8,566.7 | 1.59× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 358.5 | 226.0 | 1.59× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 421.5 | 265.5 | 1.59× faster |
| sin out **Below 2.0×** | 8 elements | 270.0 | 170.0 | 1.59× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 52,200.0 | 32,866.7 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| mean: empty rows | 10,000 elements | 6,035.3 | 3,798.5 | 1.59× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 53,100.0 | 33,366.7 | 1.59× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,218.2 | 5,790.9 | 1.59× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 430.0 | 270.0 | 1.59× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 376.0 | 236.0 | 1.59× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 168,481.0 | 105,725.8 | 1.59× faster |
| iterable | 3 elements | 74.5 | 46.7 | 1.59× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 217,066.7 | 136,166.7 | 1.59× faster |
| nvarray | 1,024 elements | 161.9 | 101.5 | 1.59× faster |
| signbit | 1,024 elements | 288.8 | 181.0 | 1.60× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 711.3 | 445.8 | 1.60× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 29,200.0 | 18,300.0 | 1.60× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 170,057.5 | 106,508.5 | 1.60× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 18,325.0 | 11,475.0 | 1.60× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 169,365.8 | 106,000.8 | 1.60× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 169,014.8 | 105,779.5 | 1.60× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 3,241.7 | 2,025.0 | 1.60× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,745.0 | 1,090.0 | 1.60× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 17,566.7 | 10,966.7 | 1.60× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 2,242.9 | 1,400.0 | 1.60× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 28,433.3 | 17,733.3 | 1.60× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 469.0 | 292.5 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 84,666.7 | 52,800.0 | 1.60× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 425.0 | 265.0 | 1.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,743.8 | 1,086.3 | 1.61× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 367.0 | 228.5 | 1.61× faster |
| empty | 1,024 elements | 114.4 | 71.2 | 1.61× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 429.7 | 267.2 | 1.61× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 27,233.3 | 16,933.3 | 1.61× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 16,566.7 | 10,300.0 | 1.61× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 55,566.7 | 34,533.3 | 1.61× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 488.5 | 303.5 | 1.61× faster |
| minimum | 1,024 elements | 412.6 | 256.2 | 1.61× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,450.0 | 900.0 | 1.61× faster |
| searchsorted | 1,024 elements | 7,714.3 | 4,786.8 | 1.61× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 55,633.3 | 34,500.0 | 1.61× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 469.8 | 291.3 | 1.61× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,550.0 | 1.61× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 19,780.0 | 12,260.0 | 1.61× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,454.5 | 4,609.1 | 1.62× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 434,333.3 | 268,400.0 | 1.62× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 3,162.5 | 1,954.2 | 1.62× faster |
| multiply | 1,024 elements | 376.6 | 232.7 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 406.8 | 251.0 | 1.62× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 1,800.0 | 1,110.0 | 1.62× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 730.0 | 450.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,719.5 | 1,058.6 | 1.62× faster |
| in-place multiply | 1,024 elements | 1,300.0 | 800.0 | 1.63× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 7,011.5 | 4,313.0 | 1.63× faster |
| integer maximum | 1,024 elements, int64 | 372.7 | 229.2 | 1.63× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 370.0 | 227.5 | 1.63× faster |
| subtract | 1,024 elements | 377.7 | 232.1 | 1.63× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 6,250.0 | 3,837.5 | 1.63× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 60,000.0 | 36,833.3 | 1.63× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 55,500.0 | 34,066.7 | 1.63× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 619.9 | 380.5 | 1.63× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 217,966.7 | 133,766.7 | 1.63× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 671.7 | 412.3 | 1.63× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 396.0 | 243.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,900.0 | 1.63× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 27,633.3 | 16,933.3 | 1.63× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 55,466.7 | 33,966.7 | 1.63× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 27,633.3 | 16,900.0 | 1.64× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 54,700.0 | 33,433.3 | 1.64× faster |
| in-place subtract | 3 elements | 900.0 | 550.0 | 1.64× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 550.0 | 1.64× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 550.0 | 1.64× faster |
| in-place add | 3 elements | 900.0 | 550.0 | 1.64× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 550.0 | 1.64× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 111,166.7 | 67,933.3 | 1.64× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 245.5 | 150.0 | 1.64× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 334.0 | 204.0 | 1.64× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 372.0 | 227.0 | 1.64× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 84,966.7 | 51,833.3 | 1.64× faster |
| integer operator.negative | 1,024 elements, int64 | 341.8 | 208.5 | 1.64× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 111,400.0 | 67,900.0 | 1.64× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,250.0 | 1,370.0 | 1.64× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 222,400.0 | 135,300.0 | 1.64× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 435,566.7 | 264,866.7 | 1.64× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 59,900.0 | 36,400.0 | 1.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 774.3 | 470.0 | 1.65× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 497.5 | 302.0 | 1.65× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,076.2 | 2,471.4 | 1.65× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 499.0 | 302.5 | 1.65× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 358.0 | 217.0 | 1.65× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 329.2 | 199.5 | 1.65× faster |
| add | 1,024 elements | 380.7 | 230.6 | 1.65× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 400.0 | 242.0 | 1.65× faster |
| arange: bool | 1 elements | 167.0 | 101.0 | 1.65× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 13,383.3 | 8,083.3 | 1.66× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 251.3 | 151.8 | 1.66× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 110,933.3 | 67,000.0 | 1.66× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 997.3 | 602.3 | 1.66× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 110,966.7 | 66,966.7 | 1.66× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 1,900.0 | 1.66× faster |
| Contour: isfinite all | 2,048 elements | 714.4 | 430.9 | 1.66× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 2,040.0 | 1,230.0 | 1.66× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,205.2 | 725.8 | 1.66× faster |
| integer minimum | 1,024 elements, int64 | 382.7 | 230.4 | 1.66× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 4,900.0 | 2,950.0 | 1.66× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 13,400.0 | 8,066.7 | 1.66× faster |
| full | 1,024 elements | 586.0 | 352.7 | 1.66× faster |
| invert | 1,024 elements | 379.8 | 228.3 | 1.66× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,503.1 | 903.1 | 1.66× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 379.0 | 227.5 | 1.67× faster |
| in-place true divide | 3 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 361.0 | 216.5 | 1.67× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 85,666.7 | 51,366.7 | 1.67× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 352.8 | 211.5 | 1.67× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 3,170.8 | 1,900.0 | 1.67× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,780.7 | 3,461.3 | 1.67× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 409.5 | 245.0 | 1.67× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 338.0 | 202.0 | 1.67× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 560.8 | 335.0 | 1.67× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 346.5 | 207.0 | 1.67× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,228.9 | 734.0 | 1.67× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 52,700.0 | 31,466.7 | 1.67× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 353.5 | 211.0 | 1.68× faster |
| Output reuse: sign **Below 2.0×** | 512 × 3, float64 | 757.7 | 452.3 | 1.68× faster |
| unravel index | 1,024 elements | 1,682.3 | 1,003.7 | 1.68× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 6,828.6 | 4,071.4 | 1.68× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 3,195.8 | 1,904.2 | 1.68× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 17,466.7 | 10,400.0 | 1.68× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 430.0 | 256.0 | 1.68× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,132.3 | 673.8 | 1.68× faster |
| Array method: astype | 3 elements | 171.8 | 102.2 | 1.68× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 380.0 | 226.0 | 1.68× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 2,641.7 | 1,570.8 | 1.68× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 529.0 | 314.5 | 1.68× faster |
| integer abs | 1,024 elements, int64 | 370.3 | 220.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,900.0 | 1.68× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 349.0 | 207.0 | 1.69× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 244.5 | 145.0 | 1.69× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 619.5 | 367.2 | 1.69× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 28,066.7 | 16,633.3 | 1.69× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 270.0 | 160.0 | 1.69× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 349.5 | 207.0 | 1.69× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 382.0 | 226.0 | 1.69× faster |
| Arguments: bincount minlength | 8 elements | 248.5 | 147.0 | 1.69× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 349.5 | 206.5 | 1.69× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 413.0 | 244.0 | 1.69× faster |
| variable-count repeat | 512 elements, float64, reversed | 8,300.0 | 4,900.0 | 1.69× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 351.5 | 207.5 | 1.69× faster |
| integer less equal | 1,024 elements, int64 | 332.7 | 196.4 | 1.69× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 11,157.1 | 6,585.7 | 1.69× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 350.0 | 206.5 | 1.69× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 84,566.7 | 49,866.7 | 1.70× faster |
| integer equal | 1,024 elements, int64 | 329.0 | 193.9 | 1.70× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 170,258.0 | 100,348.8 | 1.70× faster |
| integer less | 1,024 elements, int64 | 333.2 | 196.3 | 1.70× faster |
| integer absolute | 1,024 elements, int64 | 371.9 | 218.9 | 1.70× faster |
| greater | 1,024 elements | 338.8 | 199.2 | 1.70× faster |
| ptp | 1,024 elements | 1,296.0 | 761.8 | 1.70× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 244.0 | 143.3 | 1.70× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 416.0 | 244.0 | 1.70× faster |
| less | 1,024 elements | 340.4 | 199.6 | 1.71× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 388.0 | 227.5 | 1.71× faster |
| Contour: same column | 10,000 × 2, float64 | 145.0 | 85.0 | 1.71× faster |
| integer greater equal | 1,024 elements, int64 | 330.6 | 193.7 | 1.71× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 27,200.0 | 15,933.3 | 1.71× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 240.7 | 141.0 | 1.71× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 16,933.3 | 9,900.0 | 1.71× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 758.8 | 443.3 | 1.71× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 16,966.7 | 9,900.0 | 1.71× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 234.0 | 136.5 | 1.71× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 329.2 | 192.0 | 1.71× faster |
| arange: integer step float dtype | 576 elements | 424.5 | 247.5 | 1.72× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 169,988.8 | 99,096.3 | 1.72× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 11,285.7 | 6,571.4 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 17,066.7 | 9,933.3 | 1.72× faster |
| Array method: copy | 1,024 elements | 268.8 | 156.4 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 17,766.7 | 10,333.3 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 17,033.3 | 9,900.0 | 1.72× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 5,162.5 | 3,000.0 | 1.72× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 648.4 | 376.6 | 1.72× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,550.0 | 900.0 | 1.72× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.0 | 180.0 | 1.72× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,381.2 | 1,962.9 | 1.72× faster |
| Array protocol: unpickle | 1,024 int64 elements | 1,887.2 | 1,095.1 | 1.72× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,331.3 | 1,932.4 | 1.72× faster |
| sqrt out **Below 2.0×** | 8 elements | 250.0 | 145.0 | 1.72× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 169,653.0 | 98,341.0 | 1.73× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 169,016.8 | 97,969.3 | 1.73× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 252.8 | 146.5 | 1.73× faster |
| integer greater | 1,024 elements, int64 | 335.9 | 194.7 | 1.73× faster |
| less equal | 1,024 elements | 342.1 | 198.2 | 1.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 356.0 | 206.0 | 1.73× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 5,187.5 | 3,000.0 | 1.73× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 170,379.5 | 98,398.8 | 1.73× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 177.3 | 102.3 | 1.73× faster |
| right shift | 1,024 elements | 481.2 | 277.6 | 1.73× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 340.0 | 196.0 | 1.73× faster |
| true divide | 1,024 elements | 401.0 | 231.2 | 1.73× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 83,166.7 | 47,933.3 | 1.74× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,950.0 | 1,700.0 | 1.74× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 7,290.9 | 4,200.0 | 1.74× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 84,000.0 | 48,366.7 | 1.74× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 339.3 | 195.2 | 1.74× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 424.0 | 244.0 | 1.74× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 27,600.0 | 15,866.7 | 1.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 406.5 | 233.5 | 1.74× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 748.5 | 429.9 | 1.74× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 646.9 | 371.5 | 1.74× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 170,154.8 | 97,708.8 | 1.74× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 167,056.0 | 95,904.0 | 1.74× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 2,933.3 | 1,683.2 | 1.74× faster |
| left shift | 1,024 elements | 455.0 | 260.9 | 1.74× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 86,133.3 | 49,366.7 | 1.74× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 168,468.3 | 96,493.0 | 1.75× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 338.8 | 194.0 | 1.75× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 10,642.9 | 6,085.7 | 1.75× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 491.5 | 281.0 | 1.75× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 17,666.7 | 10,100.0 | 1.75× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 7,675.0 | 4,387.5 | 1.75× faster |
| greater equal | 1,024 elements | 342.2 | 195.5 | 1.75× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 331.8 | 189.5 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 704.0 | 402.0 | 1.75× faster |
| Array method: flatten | 1,024 elements | 275.3 | 157.2 | 1.75× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 170,580.8 | 97,384.0 | 1.75× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 16,116.7 | 9,200.0 | 1.75× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 368.0 | 210.0 | 1.75× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 169,705.3 | 96,799.0 | 1.75× faster |
| arange: bool | 2 elements | 176.5 | 100.5 | 1.76× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 27,066.7 | 15,400.0 | 1.76× faster |
| isnan | 1,024 elements | 314.2 | 178.8 | 1.76× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 27,133.3 | 15,433.3 | 1.76× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 151,156.0 | 85,966.0 | 1.76× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 379.0 | 215.5 | 1.76× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 470.5 | 267.5 | 1.76× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 10,671.4 | 6,057.1 | 1.76× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,590.0 | 1,470.0 | 1.76× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 369.5 | 209.5 | 1.76× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,285.0 | 1,862.3 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| ones | 1,024 elements | 614.0 | 347.8 | 1.77× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 10,871.4 | 6,157.1 | 1.77× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 10,800.0 | 6,114.3 | 1.77× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 6,075.0 | 3,437.5 | 1.77× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 17,866.7 | 10,100.0 | 1.77× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 94,518.0 | 53,384.0 | 1.77× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 86,766.7 | 49,000.0 | 1.77× faster |
| integer add | 1,024 elements, int64 | 405.3 | 228.8 | 1.77× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 16,133.3 | 9,100.0 | 1.77× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 442.5 | 249.5 | 1.77× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 461.0 | 259.5 | 1.78× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 153,648.0 | 86,414.0 | 1.78× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 328.2 | 184.5 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 256.2 | 144.0 | 1.78× faster |
| nvarray | 3 elements | 96.5 | 54.2 | 1.78× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 437.0 | 245.5 | 1.78× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 337.0 | 189.2 | 1.78× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 19,766.7 | 11,100.0 | 1.78× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 6,200.0 | 3,475.0 | 1.78× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,180.5 | 1,221.9 | 1.78× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 558.3 | 312.8 | 1.78× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 84,233.3 | 47,166.7 | 1.79× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 488.5 | 273.5 | 1.79× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 11,000.0 | 6,157.1 | 1.79× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 7,750.0 | 4,337.5 | 1.79× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 56,000.0 | 31,333.3 | 1.79× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 840.0 | 470.0 | 1.79× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 85,133.3 | 47,600.0 | 1.79× faster |
| Arguments: bincount weights | 8 elements | 271.5 | 151.5 | 1.79× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 294.0 | 164.0 | 1.79× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 248.7 | 138.7 | 1.79× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,193.0 | 1,222.8 | 1.79× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 5,112.5 | 2,850.0 | 1.79× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 349.0 | 194.5 | 1.79× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 5,137.5 | 2,862.5 | 1.79× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 351.0 | 195.5 | 1.80× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 170,314.0 | 94,846.0 | 1.80× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 31,366.7 | 17,466.7 | 1.80× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 169,839.5 | 94,543.8 | 1.80× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 331.0 | 184.2 | 1.80× faster |
| Arguments: ravel multi index modes | 512 elements | 1,995.0 | 1,110.0 | 1.80× faster |
| sort | 16 × 64, bool, strided axis 0 | 10,403.3 | 5,786.3 | 1.80× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 392.0 | 218.0 | 1.80× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 31,366.7 | 17,433.3 | 1.80× faster |
| in-place mod | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place bitwise and | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place right shift | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place bitwise xor | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place left shift | 3 elements | 900.0 | 500.0 | 1.80× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 355.0 | 197.0 | 1.80× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 5,137.5 | 2,850.0 | 1.80× faster |
| bitwise invert | 1,024 elements | 382.7 | 212.3 | 1.80× faster |
| bitwise not | 1,024 elements | 383.1 | 212.5 | 1.80× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 5,162.5 | 2,862.5 | 1.80× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 84,633.3 | 46,833.3 | 1.81× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 351.5 | 194.5 | 1.81× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,921.7 | 1,616.5 | 1.81× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,700.0 | 2,600.0 | 1.81× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 84,300.0 | 46,600.0 | 1.81× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 412.5 | 228.0 | 1.81× faster |
| divide | 1,024 elements | 403.9 | 223.1 | 1.81× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 442.0 | 244.0 | 1.81× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 265.0 | 146.2 | 1.81× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 352.5 | 194.5 | 1.81× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,275.4 | 1,254.4 | 1.81× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 6,971.4 | 3,842.9 | 1.81× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,217.5 | 671.1 | 1.81× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 434.5 | 239.5 | 1.81× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 406.5 | 224.0 | 1.81× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,357.1 | 2,400.0 | 1.82× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 397.3 | 218.8 | 1.82× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 370.5 | 204.0 | 1.82× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 7,057.1 | 3,885.7 | 1.82× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 7,085.7 | 3,900.0 | 1.82× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 148,186.5 | 81,545.0 | 1.82× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 1,696.5 | 933.3 | 1.82× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 410.0 | 225.5 | 1.82× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 385.5 | 212.0 | 1.82× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 1,895.8 | 1,041.7 | 1.82× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 148,308.5 | 81,452.8 | 1.82× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,066.7 | 2,233.3 | 1.82× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 360.0 | 197.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 147,686.3 | 80,961.5 | 1.82× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,886.0 | 1,581.5 | 1.82× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 730.0 | 400.0 | 1.82× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 85,266.7 | 46,700.0 | 1.83× faster |
| size | 3 elements | 123.7 | 67.7 | 1.83× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 355.5 | 194.5 | 1.83× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 479.0 | 262.0 | 1.83× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 298.5 | 163.2 | 1.83× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 2,048 × 3, float64 | 5,424.0 | 2,966.0 | 1.83× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 1,787.5 | 977.1 | 1.83× faster |
| Arguments: ones like shape | 512 × 3, float64 | 860.0 | 470.0 | 1.83× faster |
| size | 1,024 elements | 131.8 | 72.0 | 1.83× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 3,895.2 | 2,128.6 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 562.1 | 307.0 | 1.83× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 7,042.9 | 3,842.9 | 1.83× faster |
| argsort | 16 × 64, bool, strided axis 0 | 10,949.8 | 5,973.5 | 1.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 415.0 | 226.3 | 1.83× faster |
| operator.right shift | 1,024 elements | 501.1 | 273.2 | 1.83× faster |
| frombuffer.writable | 3 elements | 141.7 | 77.3 | 1.83× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 1,950.0 | 1,062.5 | 1.84× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,209.3 | 658.8 | 1.84× faster |
| zeros | 3 elements | 98.5 | 53.6 | 1.84× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 6,985.7 | 3,800.0 | 1.84× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 245.0 | 133.3 | 1.84× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 170,456.5 | 92,696.5 | 1.84× faster |
| Array protocol: unpickle | 3 int64 elements | 1,649.5 | 896.9 | 1.84× faster |
| arange: integer step float dtype | 10,000 elements | 3,132.8 | 1,702.7 | 1.84× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,300.0 | 1,250.0 | 1.84× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,753.2 | 952.7 | 1.84× faster |
| full like | 1,024 elements | 682.8 | 371.0 | 1.84× faster |
| Arguments: full like shape | 512 × 3, float64 | 865.0 | 470.0 | 1.84× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 382.0 | 207.5 | 1.84× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 6,971.4 | 3,785.7 | 1.84× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 11,028.6 | 5,985.7 | 1.84× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 8,112.5 | 4,400.0 | 1.84× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 3,541.7 | 1,920.8 | 1.84× faster |
| argmin | 1,024 elements | 766.0 | 415.3 | 1.84× faster |
| integer operator.equal | 1,024 elements, int64 | 347.1 | 188.1 | 1.84× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 5,854.5 | 3,172.7 | 1.85× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 288.0 | 156.0 | 1.85× faster |
| Column-major output: add | 16 × 8, float64, transposed | 258.5 | 140.0 | 1.85× faster |
| bitwise or | 1,024 elements | 416.3 | 225.4 | 1.85× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 362.0 | 196.0 | 1.85× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 362.0 | 196.0 | 1.85× faster |
| Output reuse: argmin **Below 2.0×** | 512 × 3, float64 | 1,842.3 | 997.2 | 1.85× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 129,233.3 | 69,866.7 | 1.85× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 11,185.7 | 6,042.9 | 1.85× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 573.4 | 309.8 | 1.85× faster |
| integer operator.less equal | 1,024 elements, int64 | 349.4 | 188.6 | 1.85× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 260.7 | 140.7 | 1.85× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 275.0 | 148.4 | 1.85× faster |
| integer not equal | 1,024 elements, int64 | 360.8 | 194.6 | 1.85× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 270.7 | 146.0 | 1.85× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 112,634.0 | 60,724.0 | 1.85× faster |
| integer operator.less | 1,024 elements, int64 | 347.7 | 187.4 | 1.86× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 359.0 | 193.5 | 1.86× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 425.0 | 229.0 | 1.86× faster |
| integer operator.absolute | 1,024 elements, int64 | 394.6 | 212.5 | 1.86× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 16,000.0 | 8,616.7 | 1.86× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,741.3 | 1,475.7 | 1.86× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 6,387.5 | 3,437.5 | 1.86× faster |
| integer operator.subtract | 1,024 elements, int64 | 412.9 | 222.2 | 1.86× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,818.2 | 3,127.3 | 1.86× faster |
| operator.left shift | 1,024 elements | 470.7 | 253.0 | 1.86× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,294.7 | 1,233.3 | 1.86× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 361.0 | 194.0 | 1.86× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 6,187.5 | 3,325.0 | 1.86× faster |
| bitwise and | 1,024 elements | 414.5 | 222.7 | 1.86× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 1,791.7 | 962.5 | 1.86× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 273.4 | 146.9 | 1.86× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 6,400.0 | 3,437.5 | 1.86× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 279.8 | 150.3 | 1.86× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 3,554.2 | 1,908.3 | 1.86× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 366.0 | 196.5 | 1.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 422.5 | 226.5 | 1.87× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 119,266.7 | 63,933.3 | 1.87× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 10,389.3 | 5,566.5 | 1.87× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 127,933.3 | 68,533.3 | 1.87× faster |
| Arguments: astype dtype | 8 × 3, float64 | 169.0 | 90.5 | 1.87× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 56,300.0 | 30,133.3 | 1.87× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,809.1 | 3,109.1 | 1.87× faster |
| integer operator.greater | 1,024 elements, int64 | 351.0 | 187.8 | 1.87× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 5,592.0 | 2,992.0 | 1.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 476.7 | 255.0 | 1.87× faster |
| integer operator.greater equal | 1,024 elements, int64 | 349.5 | 186.9 | 1.87× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 3,654.2 | 1,954.2 | 1.87× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 16,116.7 | 8,616.7 | 1.87× faster |
| Column-major output: square | 16 × 8, float64, transposed | 282.0 | 150.8 | 1.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,730.0 | 6,270.0 | 1.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 412.5 | 220.2 | 1.87× faster |
| integer operator.add | 1,024 elements, int64 | 413.3 | 220.5 | 1.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 423.7 | 226.0 | 1.88× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 281.8 | 150.3 | 1.88× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 447.3 | 238.5 | 1.88× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 4, float64 | 95,928.0 | 51,154.0 | 1.88× faster |
| bitwise xor | 1,024 elements | 475.7 | 253.6 | 1.88× faster |
| Column-major output: add | 16 × 8, int64, transposed | 303.5 | 161.8 | 1.88× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,014.3 | 2,138.1 | 1.88× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 230.0 | 122.5 | 1.88× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 140,933.3 | 75,000.0 | 1.88× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 8,200.0 | 4,362.5 | 1.88× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 6,250.0 | 3,325.0 | 1.88× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 68,740.0 | 36,560.0 | 1.88× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 119,366.7 | 63,466.7 | 1.88× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 3,637.5 | 1,933.3 | 1.88× faster |
| Arguments: transpose axes | 512 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| arange: fractional step | 10,000 elements | 3,141.0 | 1,667.5 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 590.2 | 313.3 | 1.88× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 255.5 | 135.5 | 1.89× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 301.3 | 159.8 | 1.89× faster |
| sign | 1,024 elements | 621.3 | 329.4 | 1.89× faster |
| sinh | 3 elements | 213.8 | 113.2 | 1.89× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 3,845.5 | 2,036.4 | 1.89× faster |
| not equal | 1,024 elements | 371.0 | 196.3 | 1.89× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 3,679.2 | 1,945.8 | 1.89× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 384.0 | 203.0 | 1.89× faster |
| isfinite | 3 elements | 196.7 | 104.0 | 1.89× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 243.3 | 128.5 | 1.89× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 280.2 | 148.0 | 1.89× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 425,820.0 | 224,700.0 | 1.90× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,580.0 | 6,110.0 | 1.90× faster |
| Array protocol: contains | 1,024 int64 elements | 904.5 | 477.2 | 1.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 417.5 | 220.2 | 1.90× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 27,200.0 | 14,333.3 | 1.90× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,520.0 | 6,070.0 | 1.90× faster |
| arange: float stop | 576 elements | 401.3 | 211.3 | 1.90× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 760.0 | 400.0 | 1.90× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 302.2 | 159.0 | 1.90× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 28,833.3 | 15,166.7 | 1.90× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 30,300.0 | 15,933.3 | 1.90× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 231.7 | 121.7 | 1.90× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 436.0 | 229.0 | 1.90× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 358.0 | 188.0 | 1.90× faster |
| variable-count repeat | 512 elements, float64, contiguous | 8,000.0 | 4,200.0 | 1.90× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,000.0 | 4,200.0 | 1.90× faster |
| frombuffer | 1,024 elements | 136.3 | 71.5 | 1.91× faster |
| arange: descending float | 10,000 elements | 3,119.7 | 1,636.0 | 1.91× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 249.0 | 130.5 | 1.91× faster |
| squared length | 128 values, stepped bool | 151.8 | 79.5 | 1.91× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 140,633.3 | 73,666.7 | 1.91× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 3, float64 | 88,890.0 | 46,558.0 | 1.91× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 447.8 | 234.5 | 1.91× faster |
| Array protocol: iter | 1,024 int64 elements | 16,136.0 | 8,439.3 | 1.91× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 537.1 | 280.9 | 1.91× faster |
| integer operator.invert | 1,024 elements, int64 | 397.7 | 207.8 | 1.91× faster |
| frombuffer.writable | 1,024 elements | 145.0 | 75.7 | 1.91× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 218.2 | 114.0 | 1.91× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 6,437.5 | 3,362.5 | 1.91× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 357.3 | 186.5 | 1.92× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 600.0 | 1.92× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 600.0 | 1.92× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 600.0 | 1.92× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 151,333.3 | 78,933.3 | 1.92× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 243.5 | 127.0 | 1.92× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 253,400.0 | 132,066.7 | 1.92× faster |
| operator.xor | 1,024 elements | 423.8 | 220.8 | 1.92× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 6,072.7 | 3,163.6 | 1.92× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 12,100.0 | 6,300.0 | 1.92× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,400.0 | 3,845.5 | 1.92× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 271.0 | 140.7 | 1.93× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 1,659.6 | 861.4 | 1.93× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,836.4 | 1,990.9 | 1.93× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,946.0 | 1,528.3 | 1.93× faster |
| Output reuse: divide: rank 3, column divisor, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 250,216.0 | 129,712.0 | 1.93× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 298.4 | 154.7 | 1.93× faster |
| Arguments: empty like shape | 8 × 3, float64 | 232.0 | 120.3 | 1.93× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 410.0 | 212.5 | 1.93× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 23,780.0 | 12,320.0 | 1.93× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 561.3 | 290.8 | 1.93× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 155,300.0 | 80,433.3 | 1.93× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 545.3 | 282.4 | 1.93× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 1,787.5 | 925.0 | 1.93× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 1,671.9 | 864.9 | 1.93× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 92,733.3 | 47,966.7 | 1.93× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 469.5 | 242.8 | 1.93× faster |
| Array protocol: reversed | 1,024 int64 elements | 16,403.5 | 8,480.8 | 1.93× faster |
| arange: float stop | 10,000 elements | 3,135.3 | 1,620.5 | 1.93× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 255.0 | 131.8 | 1.94× faster |
| integer operator.positive | 1,024 elements, int64 | 392.9 | 202.9 | 1.94× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 217.0 | 112.0 | 1.94× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 213,820.0 | 110,280.0 | 1.94× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,234.3 | 2,182.8 | 1.94× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 246.5 | 127.0 | 1.94× faster |
| Column-major output: add | 15 × 9, float64, transposed | 287.8 | 148.3 | 1.94× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,263.2 | 1,164.9 | 1.94× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 255,064.0 | 131,250.0 | 1.94× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 706.0 | 363.2 | 1.94× faster |
| Output reuse: round **Below 2.0×** | 512 × 3, float64 | 650.3 | 334.5 | 1.94× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 239.8 | 123.2 | 1.95× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 232.0 | 119.3 | 1.95× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,028.8 | 1,556.3 | 1.95× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 739,140.0 | 379,760.0 | 1.95× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 267.3 | 137.2 | 1.95× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 428.3 | 219.9 | 1.95× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,119.0 | 2,114.3 | 1.95× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 100,000 × 3, float64 | 252,822.0 | 129,706.0 | 1.95× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 253,366.7 | 129,900.0 | 1.95× faster |
| empty | 3 elements | 103.4 | 53.0 | 1.95× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 384.5 | 197.0 | 1.95× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 202,760.0 | 103,880.0 | 1.95× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 7, float64 | 132,576.0 | 67,890.0 | 1.95× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 7,700.0 | 3,942.9 | 1.95× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 252,944.0 | 129,476.0 | 1.95× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 30,933.3 | 15,833.3 | 1.95× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 385.0 | 197.0 | 1.95× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,909.1 | 2,000.0 | 1.95× faster |
| Column-major output: add | 15 × 9, int64, transposed | 288.0 | 147.2 | 1.96× faster |
| arcsin | 3 elements | 203.5 | 104.0 | 1.96× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 254.5 | 130.0 | 1.96× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 204,200.0 | 104,300.0 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 585.9 | 299.2 | 1.96× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 88,133.3 | 45,000.0 | 1.96× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 275.8 | 140.7 | 1.96× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 303.1 | 154.7 | 1.96× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 303.1 | 154.7 | 1.96× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 31,066.7 | 15,833.3 | 1.96× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 154,207.5 | 78,592.0 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 570.3 | 290.6 | 1.96× faster |
| around.decimals | 1,024 elements | 1,759.0 | 896.0 | 1.96× faster |
| frombuffer | 3 elements | 135.5 | 69.0 | 1.96× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 577.0 | 293.7 | 1.96× faster |
| Arguments: sort axis | 8 × 3, float64 | 590.3 | 300.3 | 1.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 445.0 | 226.2 | 1.97× faster |
| minimum | 512 × 1, float64 | 364.5 | 185.3 | 1.97× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 200,140.0 | 101,700.0 | 1.97× faster |
| Output reuse: concatenate **Below 2.0×** | 8 × 3, float64 | 384.8 | 195.5 | 1.97× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 324.3 | 164.7 | 1.97× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 220.5 | 112.0 | 1.97× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,679.5 | 1,361.0 | 1.97× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 301.2 | 153.0 | 1.97× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 394.0 | 200.0 | 1.97× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 283.7 | 144.0 | 1.97× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 93,200.0 | 47,288.0 | 1.97× faster |
| Contour: fill rows | 40 × 2, float64 | 373.5 | 189.5 | 1.97× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 3,768.0 | 1,911.5 | 1.97× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 328.7 | 166.8 | 1.97× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 30,833.3 | 15,633.3 | 1.97× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 278.8 | 141.2 | 1.97× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 27,433.3 | 13,900.0 | 1.97× faster |
| ndim | 3 elements | 94.7 | 48.0 | 1.97× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,456.8 | 1,243.3 | 1.98× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 434.2 | 219.7 | 1.98× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 12,200.0 | 6,171.4 | 1.98× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,045.5 | 2,045.5 | 1.98× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 275.5 | 139.3 | 1.98× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 1,983.2 | 1,001.7 | 1.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 377.5 | 190.5 | 1.98× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 253,233.3 | 127,733.3 | 1.98× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 284.5 | 143.5 | 1.98× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,361.9 | 2,200.0 | 1.98× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 491.7 | 248.0 | 1.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 379.8 | 191.5 | 1.98× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 269.7 | 136.0 | 1.98× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,141.5 | 1,583.7 | 1.98× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 281.8 | 142.0 | 1.98× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 397.0 | 200.0 | 1.99× faster |
| Contour: same column | 40 × 2, float64 | 133.0 | 67.0 | 1.99× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 133,096.0 | 67,034.0 | 1.99× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,096.5 | 5,083.5 | 1.99× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 249,666.7 | 125,700.0 | 1.99× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,196.0 | 5,125.0 | 1.99× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,818.2 | 6,936.4 | 1.99× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,324.6 | 1,166.7 | 1.99× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,504.2 | 1,256.2 | 1.99× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 756.8 | 379.5 | 1.99× faster |
| Arguments: unravel index order | 8 coordinates, F order | 585.0 | 293.3 | 1.99× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,803.5 | 1,404.0 | 2.00× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,333.3 | 1,168.4 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,800.0 | 4,900.0 | 2.00× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,276.2 | 2,138.1 | 2.00× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 11,490.9 | 5,745.5 | 2.00× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 288.0 | 144.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 296.9 | 148.4 | 2.00× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 141,572.0 | 70,762.0 | 2.00× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 348.3 | 174.0 | 2.00× faster |
| integer positive | 1,024 elements, int64 | 415.9 | 207.6 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,308.6 | 653.1 | 2.00× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 343.8 | 171.5 | 2.00× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 302.0 | 150.5 | 2.01× faster |
| Output reuse: divide | 15 × 9, float64, column-major input and output | 283.0 | 141.0 | 2.01× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 440.0 | 219.0 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 568.8 | 282.8 | 2.01× faster |
| Output reuse: fmax | 512 × 3, float64 | 647.0 | 321.5 | 2.01× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 443.8 | 220.5 | 2.01× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 264,648.0 | 131,472.0 | 2.01× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,913.5 | 1,446.3 | 2.01× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 11,371.4 | 5,642.9 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 559.8 | 277.7 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,318.0 | 653.9 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,500.0 | 744.1 | 2.02× faster |
| arange: float dtype | 10,000 elements | 3,167.0 | 1,570.5 | 2.02× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 326.2 | 161.7 | 2.02× faster |
| integer pow | 3 elements, int64 | 194.1 | 96.2 | 2.02× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,509.2 | 747.7 | 2.02× faster |
| Output reuse: power | 8 × 3, float64 | 424.0 | 210.0 | 2.02× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 3,819.5 | 1,891.5 | 2.02× faster |
| equal | 1,024 elements | 380.0 | 188.1 | 2.02× faster |
| integer operator.not equal | 1,024 elements, int64 | 378.4 | 187.2 | 2.02× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 284.2 | 140.5 | 2.02× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 320.8 | 158.5 | 2.02× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,812.7 | 1,389.5 | 2.02× faster |
| Output reuse: multiply | 15 × 9, float64, column-major input and output | 284.0 | 140.2 | 2.02× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 229,799.8 | 113,400.0 | 2.03× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 11,727.3 | 5,781.8 | 2.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,395.2 | 2,166.7 | 2.03× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 11,542.9 | 5,685.7 | 2.03× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,512.5 | 1,237.3 | 2.03× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 286.0 | 140.7 | 2.03× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 285.5 | 140.5 | 2.03× faster |
| arctan | 3 elements | 204.7 | 100.8 | 2.03× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 334.5 | 164.5 | 2.03× faster |
| integer power | 3 elements, int64 | 194.2 | 95.4 | 2.04× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 338.0 | 166.0 | 2.04× faster |
| ndim | 1,024 elements | 111.0 | 54.5 | 2.04× faster |
| Column-major output: less | 16 × 8, float64, transposed | 299.5 | 147.0 | 2.04× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 402.5 | 197.5 | 2.04× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,890.7 | 1,416.8 | 2.04× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,909.7 | 1,426.0 | 2.04× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 911,100.0 | 446,419.8 | 2.04× faster |
| squared length | 16,384 values, stepped bool | 4,298.2 | 2,106.0 | 2.04× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 82,133.3 | 40,233.3 | 2.04× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,286.0 | 1,119.3 | 2.04× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 299.2 | 146.5 | 2.04× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 285.5 | 139.8 | 2.04× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,410.0 | 690.0 | 2.04× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,087.7 | 1,021.3 | 2.04× faster |
| round.decimals | 1,024 elements | 1,786.8 | 874.0 | 2.04× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 265,272.0 | 129,454.0 | 2.05× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 300.3 | 146.5 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,458.6 | 711.3 | 2.05× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 211.8 | 103.3 | 2.05× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 3,658.3 | 1,783.3 | 2.05× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 88,566.7 | 43,100.0 | 2.05× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 279.2 | 135.7 | 2.06× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 303.5 | 147.5 | 2.06× faster |
| Output reuse: exp | 8 × 3, float64 | 272.3 | 132.2 | 2.06× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 81,684.0 | 39,672.0 | 2.06× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,220.6 | 592.8 | 2.06× faster |
| squeeze | 1 × 16 × 64 | 190.5 | 92.5 | 2.06× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 221,060.0 | 107,320.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,290.6 | 626.6 | 2.06× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 280.3 | 136.0 | 2.06× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 462.1 | 224.2 | 2.06× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 404.0 | 196.0 | 2.06× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 94,730.0 | 45,900.0 | 2.06× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,321.1 | 1,124.6 | 2.06× faster |
| Column-major output: square | 15 × 9, float64, transposed | 314.0 | 152.0 | 2.07× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 258.3 | 125.0 | 2.07× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 1,859.5 | 900.0 | 2.07× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 304.2 | 147.3 | 2.07× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 5,796.0 | 2,802.0 | 2.07× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 299.5 | 144.8 | 2.07× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 222.0 | 107.2 | 2.07× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 12,100.0 | 5,845.5 | 2.07× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 82,340.0 | 39,744.0 | 2.07× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,913.0 | 1,404.0 | 2.07× faster |
| concatenate | 1,024 elements | 619.3 | 298.3 | 2.08× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 476.0 | 229.3 | 2.08× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,371.4 | 5,957.1 | 2.08× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,905.0 | 1,398.0 | 2.08× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 12,354.5 | 5,945.5 | 2.08× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 2,661.9 | 1,281.0 | 2.08× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 5,952.0 | 2,864.0 | 2.08× faster |
| power | 3 elements | 216.2 | 104.0 | 2.08× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 289.0 | 139.0 | 2.08× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 103,004.0 | 49,536.0 | 2.08× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 266,070.0 | 127,818.0 | 2.08× faster |
| log10 | 3 elements | 233.7 | 112.3 | 2.08× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 266,846.0 | 128,118.0 | 2.08× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,087.8 | 46,587.8 | 2.08× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 82,866.7 | 39,733.3 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,482.0 | 710.5 | 2.09× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 96,792.0 | 46,389.3 | 2.09× faster |
| vector norm: ord=1, axis=0 | 512 elements | 982.0 | 470.5 | 2.09× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 151,250.0 | 72,396.0 | 2.09× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 95,540.5 | 45,713.0 | 2.09× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 2,740.0 | 1,310.0 | 2.09× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 11,928.6 | 5,700.0 | 2.09× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,527.7 | 729.2 | 2.09× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 1,600.0 | 763.6 | 2.10× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 301.2 | 143.7 | 2.10× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,038.3 | 46,283.5 | 2.10× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 231,440.0 | 110,280.0 | 2.10× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,923.5 | 1,392.8 | 2.10× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 11,457.1 | 5,457.1 | 2.10× faster |
| in-place mod | 1,024 elements | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 3,291.7 | 1,566.7 | 2.10× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,280.2 | 46,300.3 | 2.10× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 3,258.3 | 1,550.0 | 2.10× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 77,666.7 | 36,933.3 | 2.10× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,719.8 | 817.0 | 2.10× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,490.7 | 1,183.0 | 2.11× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,602.3 | 761.0 | 2.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 3,890.5 | 1,847.6 | 2.11× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 192.3 | 91.2 | 2.11× faster |
| arcsinh | 3 elements | 201.3 | 95.5 | 2.11× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 154,426.0 | 73,270.0 | 2.11× faster |
| arange: fractional step | 576 elements | 433.3 | 205.5 | 2.11× faster |
| pow | 3 elements | 219.7 | 104.1 | 2.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,390.5 | 2,078.0 | 2.11× faster |
| arange: descending float | 576 elements | 432.8 | 204.8 | 2.11× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 96,750.0 | 45,685.8 | 2.12× faster |
| Output reuse: less | 512 × 3, float64 | 434.5 | 204.8 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 588.7 | 277.3 | 2.12× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,133.8 | 533.8 | 2.12× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,866,060.0 | 878,560.0 | 2.12× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,093.0 | 45,711.3 | 2.12× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,714.5 | 807.0 | 2.12× faster |
| Output reuse: equal | 512 × 3, float64 | 434.5 | 204.5 | 2.12× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,700.0 | 800.0 | 2.13× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 96,553.2 | 45,429.3 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,428.5 | 671.9 | 2.13× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,480.5 | 2,107.0 | 2.13× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 267.5 | 125.8 | 2.13× faster |
| arctan2 | 3 elements | 211.8 | 99.5 | 2.13× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 3,895.2 | 1,828.6 | 2.13× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,795,979.8 | 1,781,839.8 | 2.13× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 232.2 | 109.0 | 2.13× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,070.8 | 45,484.0 | 2.13× faster |
| Contour: readonly view | 1,000 × 2, float64 | 143.0 | 67.0 | 2.13× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,499.3 | 45,609.5 | 2.14× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,157.1 | 1,942.9 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,552.3 | 725.4 | 2.14× faster |
| log1p | 3 elements | 202.3 | 94.5 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,711.7 | 1,732.8 | 2.14× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 3,081.0 | 1,438.1 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,711.7 | 1,732.0 | 2.14× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 163,758.0 | 76,368.0 | 2.14× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 2,685.7 | 1,252.4 | 2.14× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 267.0 | 124.5 | 2.14× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,736.3 | 809.2 | 2.15× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 312.3 | 145.5 | 2.15× faster |
| Output reuse: greater | 512 × 3, float64 | 440.5 | 205.3 | 2.15× faster |
| ones like | 1,024 elements | 778.0 | 362.5 | 2.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,465.2 | 1,146.9 | 2.15× faster |
| unravel index | 3 elements | 441.2 | 205.2 | 2.15× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 602.0 | 279.5 | 2.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 743.0 | 344.9 | 2.15× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 348.7 | 161.8 | 2.16× faster |
| expm1 | 3 elements | 201.7 | 93.5 | 2.16× faster |
| Array method: flatten | 3 elements | 132.8 | 61.5 | 2.16× faster |
| Output reuse: greater equal | 512 × 3, float64 | 441.5 | 204.5 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,034.4 | 941.8 | 2.16× faster |
| Output reuse: less equal | 512 × 3, float64 | 441.8 | 204.5 | 2.16× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 605.0 | 280.0 | 2.16× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 290.2 | 134.2 | 2.16× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 30,166.7 | 13,933.3 | 2.17× faster |
| Output reuse: right shift | 512 × 3, int64 | 604.2 | 279.0 | 2.17× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,048.0 | 944.9 | 2.17× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 1,693.0 | 780.7 | 2.17× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 61,983.5 | 28,573.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,044.1 | 941.8 | 2.17× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 100,010.3 | 46,066.2 | 2.17× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,650.0 | 760.0 | 2.17× faster |
| Contour: readonly view | 100 × 2, float64 | 145.5 | 67.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 2,700.0 | 1,243.0 | 2.17× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 612.2 | 281.7 | 2.17× faster |
| Array method: copy | 3 elements | 130.8 | 60.2 | 2.17× faster |
| Output reuse: left shift | 512 × 3, int64 | 606.5 | 279.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,475.8 | 1,138.3 | 2.18× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 86,382.0 | 39,712.0 | 2.18× faster |
| ravel multi index | 1,024 elements | 3,520.5 | 1,615.7 | 2.18× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 928.5 | 426.0 | 2.18× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,877.7 | 1,320.0 | 2.18× faster |
| Arguments: reshape copy | 512 × 3, float64 | 785.0 | 360.0 | 2.18× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 31,133.3 | 14,266.7 | 2.18× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 250,840.0 | 114,940.0 | 2.18× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 288.8 | 132.3 | 2.18× faster |
| Column-major output: less | 15 × 9, float64, transposed | 285.5 | 130.8 | 2.18× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 273.0 | 125.0 | 2.18× faster |
| Output reuse: minimum | 512 × 3, float64 | 653.2 | 299.0 | 2.18× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 288.5 | 132.0 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,039.8 | 933.2 | 2.19× faster |
| Contour: flatnonzero sparse | 16,384 elements | 2,716.7 | 1,241.7 | 2.19× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 219,740.0 | 100,420.0 | 2.19× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 2,657.1 | 1,214.3 | 2.19× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 375,200.0 | 171,420.0 | 2.19× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,409.5 | 2,014.3 | 2.19× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 288.8 | 131.7 | 2.19× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 3,429.2 | 1,562.5 | 2.19× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 293.7 | 133.8 | 2.20× faster |
| Contour: same column | 1,000 × 2, float64 | 127.5 | 58.0 | 2.20× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 138,592.0 | 63,038.0 | 2.20× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,751.5 | 796.2 | 2.20× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 466.4 | 211.7 | 2.20× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,858.8 | 2,658.5 | 2.20× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 293.8 | 133.2 | 2.20× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 291.0 | 132.0 | 2.20× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 361.0 | 163.8 | 2.20× faster |
| count nonzero | 3 elements | 158.7 | 72.0 | 2.20× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,749.3 | 793.2 | 2.21× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 21,823.2 | 9,891.3 | 2.21× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,715.0 | 777.3 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,160.9 | 978.9 | 2.21× faster |
| 2D tile | 48 × 64, reps (2, 3) | 4,861.3 | 2,202.0 | 2.21× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 292.0 | 132.3 | 2.21× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 79,133.3 | 35,833.3 | 2.21× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 223,940.0 | 101,380.0 | 2.21× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 521.0 | 235.5 | 2.21× faster |
| amin | 1,024 elements | 782.8 | 353.6 | 2.21× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,650.0 | 2,100.0 | 2.21× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 23,537.5 | 10,625.0 | 2.22× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,750.7 | 790.2 | 2.22× faster |
| count nonzero | 1,024 elements | 389.0 | 175.5 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,067.2 | 932.0 | 2.22× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 338.3 | 152.5 | 2.22× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 441.0 | 198.5 | 2.22× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 648.7 | 291.8 | 2.22× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 86,839.5 | 39,033.8 | 2.22× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,100.0 | 1,842.9 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 457.8 | 205.5 | 2.23× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 253.5 | 113.7 | 2.23× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 131,294.0 | 58,898.0 | 2.23× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,869.7 | 838.8 | 2.23× faster |
| log2 | 3 elements | 195.2 | 87.5 | 2.23× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,752.4 | 1,233.3 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,166.4 | 970.7 | 2.23× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 293.5 | 131.5 | 2.23× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,036.8 | 912.3 | 2.23× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 10,626.5 | 4,757.0 | 2.23× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 2,723.8 | 1,219.0 | 2.23× faster |
| amax | 1,024 elements | 777.4 | 347.8 | 2.24× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 850.0 | 2.24× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 760.0 | 340.0 | 2.24× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 517.5 | 231.5 | 2.24× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 293.0 | 131.0 | 2.24× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,403.0 | 10,003.5 | 2.24× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,760.0 | 785.8 | 2.24× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 132,308.0 | 59,042.0 | 2.24× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,091.3 | 41,529.8 | 2.24× faster |
| empty like | 3 elements | 150.2 | 67.0 | 2.24× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 32,316.5 | 14,407.0 | 2.24× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,341.8 | 597.8 | 2.24× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 2,704.8 | 1,204.8 | 2.25× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,897.3 | 1,288.0 | 2.25× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 2,785.7 | 1,238.1 | 2.25× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 201.8 | 89.5 | 2.25× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 232,860.0 | 103,300.0 | 2.25× faster |
| Arguments: fromiter count | 8 Python integers | 371.5 | 164.8 | 2.25× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 2,685.7 | 1,190.5 | 2.26× faster |
| log | 3 elements | 198.0 | 87.8 | 2.26× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 338.5 | 150.0 | 2.26× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,214.4 | 538.1 | 2.26× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 12,681.8 | 5,618.2 | 2.26× faster |
| Arguments: full array fill | 8 × 3, float64 | 328.0 | 145.3 | 2.26× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 15,609.0 | 6,911.0 | 2.26× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 24,112.5 | 10,675.0 | 2.26× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,208.2 | 534.0 | 2.26× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 232,500.0 | 102,740.0 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 555.9 | 245.3 | 2.27× faster |
| copysign | 1,024 elements | 651.5 | 287.5 | 2.27× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 458.6 | 202.3 | 2.27× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,732.8 | 4,733.0 | 2.27× faster |
| integer operator.power | 3 elements, int64 | 210.7 | 92.9 | 2.27× faster |
| Output reuse: maximum | 512 × 3, float64 | 679.2 | 299.5 | 2.27× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 341.5 | 150.5 | 2.27× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 2,647.6 | 1,166.7 | 2.27× faster |
| Array protocol: pickle | 1,024 int64 elements | 2,639.7 | 1,163.1 | 2.27× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 4,379.0 | 1,929.0 | 2.27× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 457.8 | 201.6 | 2.27× faster |
| array | 3 elements | 173.0 | 76.1 | 2.27× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 295.0 | 129.8 | 2.27× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 31,533.3 | 13,866.7 | 2.27× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,231.2 | 979.7 | 2.28× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 303.0 | 133.0 | 2.28× faster |
| Arguments: transpose axes | 8 × 3, float64 | 284.2 | 124.7 | 2.28× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,410.3 | 618.6 | 2.28× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 264.5 | 116.0 | 2.28× faster |
| signbit | 3 elements | 191.0 | 83.8 | 2.28× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 319.8 | 140.0 | 2.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 298.5 | 130.5 | 2.29× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 472.5 | 206.5 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 322.7 | 141.0 | 2.29× faster |
| Output reuse: positive | 512 × 3, float64 | 620.7 | 271.3 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 588.7 | 257.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,567.2 | 1,120.7 | 2.29× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 24,525.0 | 10,700.0 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 322.7 | 140.6 | 2.29× faster |
| frombuffer.offset | 1,024 elements | 258.7 | 112.7 | 2.29× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 2,666.7 | 1,161.9 | 2.30× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,149.2 | 936.3 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,189.8 | 953.1 | 2.30× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 369.5 | 160.7 | 2.30× faster |
| fromiter | 3 elements | 274.7 | 119.5 | 2.30× faster |
| exp | 3 elements | 197.8 | 86.0 | 2.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 2,704.8 | 1,176.2 | 2.30× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| Contour: readonly view | 36 × 2, float64 | 137.0 | 59.5 | 2.30× faster |
| Arguments: diag offset | 512 × 3, float64 | 530.0 | 230.0 | 2.30× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 2,776.2 | 1,204.8 | 2.30× faster |
| where(condition): 1d | 512 elements | 945.0 | 410.0 | 2.30× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,625.5 | 705.0 | 2.31× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 90,366.7 | 39,166.7 | 2.31× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 316.3 | 137.0 | 2.31× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,254.5 | 1,842.5 | 2.31× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 268.0 | 116.0 | 2.31× faster |
| Array method: readonly_view | 1,024 elements | 127.8 | 55.2 | 2.31× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 14,452.1 | 6,249.7 | 2.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 2,790.5 | 1,204.8 | 2.32× faster |
| squared length | 128 values, packed bool | 133.3 | 57.5 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,160.9 | 932.4 | 2.32× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,214.4 | 523.7 | 2.32× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,226.8 | 528.9 | 2.32× faster |
| Array method: readonly_view | 3 elements | 128.3 | 55.2 | 2.32× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 11,545.5 | 4,972.7 | 2.32× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 14,527.2 | 6,254.8 | 2.32× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,950.0 | 1,700.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,950.0 | 1,700.0 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,214.8 | 952.3 | 2.33× faster |
| count nonzero | 128 values, packed bool | 126.8 | 54.5 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,294.9 | 986.7 | 2.33× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 14,525.2 | 6,241.2 | 2.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,418.8 | 1,038.3 | 2.33× faster |
| shape | 1,024 elements | 113.0 | 48.5 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| shape | 3 elements | 113.2 | 48.5 | 2.34× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,745.5 | 747.5 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,225.8 | 953.1 | 2.34× faster |
| where(condition): 2d | 512 × 2 | 3,505.0 | 1,500.0 | 2.34× faster |
| cos | 3 elements | 184.9 | 79.1 | 2.34× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,812.5 | 775.0 | 2.34× faster |
| fmin | 3 elements | 243.2 | 104.0 | 2.34× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,210.9 | 944.9 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 455.5 | 194.5 | 2.34× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,464.7 | 1,906.0 | 2.34× faster |
| arccos | 3 elements | 179.5 | 76.6 | 2.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,727.7 | 1,163.3 | 2.34× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 14,376.3 | 6,127.7 | 2.35× faster |
| fabs | 3 elements | 189.0 | 80.5 | 2.35× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,300.0 | 1,830.0 | 2.35× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 74,800.0 | 31,833.3 | 2.35× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,291,919.8 | 1,825,279.8 | 2.35× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,137,699.8 | 908,840.0 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 294.1 | 125.0 | 2.35× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 569.9 | 242.2 | 2.35× faster |
| bincount | 3 elements | 236.0 | 100.2 | 2.35× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 2,714.3 | 1,152.4 | 2.36× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 356.2 | 151.3 | 2.36× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,762.5 | 748.2 | 2.36× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,650.0 | 700.0 | 2.36× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,650.0 | 700.0 | 2.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,650.0 | 700.0 | 2.36× faster |
| Output reuse: sqrt | 8 × 3, float64 | 169.8 | 72.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,219.5 | 941.0 | 2.36× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,800.0 | 5,000.0 | 2.36× faster |
| sin | 3 elements | 186.5 | 79.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,566.4 | 1,087.1 | 2.36× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,760.0 | 745.0 | 2.36× faster |
| Output reuse: trunc | 8 × 3, float64 | 190.3 | 80.5 | 2.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 457.0 | 193.4 | 2.36× faster |
| Output reuse: isfinite | 8 × 3, float64 | 194.5 | 82.3 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 547.7 | 231.2 | 2.37× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 350.0 | 147.8 | 2.37× faster |
| Arguments: argsort axis | 8 × 3, float64 | 725.3 | 306.0 | 2.37× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 14,428.1 | 6,086.0 | 2.37× faster |
| square | 3 elements | 195.0 | 82.3 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 296.5 | 125.0 | 2.37× faster |
| nonzero | 3 elements | 302.5 | 127.5 | 2.37× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,452.4 | 1,876.2 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 490.0 | 206.3 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,218.4 | 933.6 | 2.38× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,046,879.8 | 1,702,679.8 | 2.38× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 76,000.0 | 31,933.3 | 2.38× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 14,520.7 | 6,097.3 | 2.38× faster |
| tan | 3 elements | 200.8 | 84.3 | 2.38× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 305.5 | 128.2 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 756.6 | 317.6 | 2.38× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,787.5 | 750.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 552.3 | 231.6 | 2.38× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,748.0 | 732.8 | 2.39× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,350.5 | 984.5 | 2.39× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 323.0 | 135.2 | 2.39× faster |
| Output reuse: clip | 512 × 3, float64 | 1,444.5 | 604.5 | 2.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 545.3 | 228.1 | 2.39× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 97,144.5 | 40,614.0 | 2.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 798.0 | 333.6 | 2.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,281.6 | 953.5 | 2.39× faster |
| Output reuse: square | 8 × 3, float64 | 187.2 | 78.3 | 2.39× faster |
| positive | 1,024 elements | 511.2 | 213.6 | 2.39× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 594.9 | 248.4 | 2.39× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,750.0 | 4,900.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 754.3 | 314.5 | 2.40× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 2,802.7 | 1,168.2 | 2.40× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,202.0 | 917.6 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| Arguments: tile reps | 512 × 3, float64 | 7,200.0 | 3,000.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,023,639.8 | 843,180.0 | 2.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 618.8 | 257.4 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 1,999.2 | 831.6 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 2,719.9 | 1,131.2 | 2.40× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 76,500.0 | 31,800.0 | 2.41× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 97,003.5 | 40,298.5 | 2.41× faster |
| Output reuse: not equal | 512 × 3, float64 | 492.5 | 204.5 | 2.41× faster |
| concatenate | 3 elements | 322.3 | 133.8 | 2.41× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 14,723.9 | 6,107.9 | 2.41× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,153.5 | 1,722.5 | 2.41× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 70,819.0 | 29,348.5 | 2.41× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,181.6 | 903.5 | 2.41× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 25,850.0 | 10,700.0 | 2.42× faster |
| Arguments: array dtype | 512 × 3, int64 | 69,540.0 | 28,780.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 544.9 | 225.4 | 2.42× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 2,890.5 | 1,195.2 | 2.42× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 96,855.7 | 40,050.5 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 465.2 | 192.2 | 2.42× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,672.0 | 689.7 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,219.1 | 914.1 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 553.9 | 228.1 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 442.2 | 182.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 439.1 | 180.5 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,136.3 | 877.7 | 2.43× faster |
| atleast 1d | 3 elements | 141.2 | 58.0 | 2.44× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 14,778.0 | 6,067.4 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 580.5 | 238.3 | 2.44× faster |
| isinf | 3 elements | 195.5 | 80.3 | 2.44× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 448.8 | 184.0 | 2.44× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,459.6 | 598.2 | 2.44× faster |
| Output reuse: signbit | 8 × 3, float64 | 174.5 | 71.5 | 2.44× faster |
| remainder | 3 elements | 205.4 | 84.1 | 2.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 445.3 | 182.4 | 2.44× faster |
| isscalar | 1,024 elements | 349.3 | 143.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,050.0 | 1,246.5 | 2.45× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 97,475.5 | 39,835.7 | 2.45× faster |
| arange: integer step | 576 elements | 435.2 | 177.8 | 2.45× faster |
| floor divide | 3 elements | 205.2 | 83.7 | 2.45× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 13,699.0 | 5,590.0 | 2.45× faster |
| mod | 3 elements | 205.0 | 83.7 | 2.45× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 445.3 | 181.6 | 2.45× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 544.9 | 222.3 | 2.45× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,281.0 | 27,438.5 | 2.45× faster |
| isscalar | 3 elements | 349.0 | 142.3 | 2.45× faster |
| deg2rad | 3 elements | 176.5 | 71.9 | 2.45× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,459.7 | 5,073.7 | 2.46× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 443.4 | 180.5 | 2.46× faster |
| radians | 3 elements | 177.0 | 72.1 | 2.46× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 1,795.0 | 730.5 | 2.46× faster |
| copysign | 3 elements | 245.8 | 100.0 | 2.46× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 700,066.7 | 284,866.7 | 2.46× faster |
| empty like | 1,024 elements | 180.7 | 73.5 | 2.46× faster |
| Output reuse: rint | 8 × 3, float64 | 169.7 | 69.0 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 557.4 | 226.6 | 2.46× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,934.5 | 2,005.5 | 2.46× faster |
| integer remainder | 3 elements, int64 | 196.9 | 80.0 | 2.46× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 448.0 | 182.0 | 2.46× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 453.9 | 184.4 | 2.46× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,000.0 | 812.3 | 2.46× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 149,874.3 | 60,855.0 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 657.7 | 267.0 | 2.46× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 307.4 | 124.7 | 2.47× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 610.3 | 247.5 | 2.47× faster |
| Output reuse: invert | 8 × 3, int64 | 172.0 | 69.8 | 2.47× faster |
| integer mod | 3 elements, int64 | 197.2 | 79.9 | 2.47× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,014.0 | 3,247.4 | 2.47× faster |
| fmax | 3 elements | 247.0 | 100.0 | 2.47× faster |
| transpose | 16 × 64 | 232.2 | 94.0 | 2.47× faster |
| hypot | 3 elements | 203.6 | 82.4 | 2.47× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,017.5 | 815.8 | 2.47× faster |
| Array protocol: pickle | 3 int64 elements | 2,323.0 | 939.1 | 2.47× faster |
| integer floor divide | 3 elements, int64 | 197.8 | 79.9 | 2.48× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,012.5 | 2,024.5 | 2.48× faster |
| Contour: readonly view | 12 × 2, float64 | 147.5 | 59.5 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 585.9 | 236.3 | 2.48× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,717.7 | 692.8 | 2.48× faster |
| arange: float dtype | 576 elements | 431.5 | 174.0 | 2.48× faster |
| Output reuse: degrees | 8 × 3, float64 | 188.5 | 76.0 | 2.48× faster |
| Arguments: index tuple | 8 × 3, float64 | 719.5 | 290.0 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 566.0 | 228.1 | 2.48× faster |
| Contour: flatnonzero sparse | 10,000 elements | 1,725.0 | 695.0 | 2.48× faster |
| rad2deg | 3 elements | 178.3 | 71.8 | 2.48× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 90,427.3 | 36,427.3 | 2.48× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,536.4 | 618.2 | 2.49× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 90,167.5 | 36,279.8 | 2.49× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,240.2 | 900.4 | 2.49× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 451.2 | 181.3 | 2.49× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 89,200.0 | 35,833.3 | 2.49× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 449.6 | 180.5 | 2.49× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,268,560.0 | 509,020.0 | 2.49× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 90,726.5 | 36,387.8 | 2.49× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 150,141.1 | 60,202.5 | 2.49× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,230.9 | 893.8 | 2.50× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,228,339.8 | 492,060.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,338.3 | 936.3 | 2.50× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 25,599,465.7 | 10,240,649.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 700.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,750.0 | 700.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,750.0 | 700.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,750.0 | 700.0 | 2.50× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,400.0 | 960.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,750.0 | 700.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 700.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,750.0 | 700.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,750.0 | 700.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,750.0 | 700.0 | 2.50× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,323.5 | 94,526.3 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 553.9 | 221.5 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 582.4 | 232.8 | 2.50× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,699.2 | 1,478.0 | 2.50× faster |
| random.rand | 1,024 elements | 3,541.7 | 1,414.7 | 2.50× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,200.0 | 4,872.7 | 2.50× faster |
| reshape | 1,024 elements | 375.0 | 149.7 | 2.50× faster |
| result type | 3 elements | 105.7 | 42.2 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 2,717.6 | 1,085.2 | 2.50× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,365.7 | 2,937.8 | 2.51× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 78,566.7 | 31,333.3 | 2.51× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,609.5 | 1,838.1 | 2.51× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 84,933.3 | 33,866.7 | 2.51× faster |
| degrees | 3 elements | 185.8 | 74.1 | 2.51× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,363.6 | 4,927.3 | 2.51× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 90,385.8 | 36,008.0 | 2.51× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 8,484.5 | 3,376.5 | 2.51× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,828.5 | 13,855.5 | 2.51× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,571.7 | 625.0 | 2.51× faster |
| result type | 1,024 elements | 105.6 | 42.0 | 2.52× faster |
| Output reuse: assign int to bool | 576 elements | 268.0 | 106.5 | 2.52× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 442.6 | 175.8 | 2.52× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,212.8 | 93,790.0 | 2.52× faster |
| Output reuse: radians | 8 × 3, float64 | 208.5 | 82.7 | 2.52× faster |
| Output reuse: abs | 8 × 3, float64 | 176.5 | 70.0 | 2.52× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 78,933.3 | 31,300.0 | 2.52× faster |
| Output reuse: logical not | 8 × 3, float64 | 178.0 | 70.5 | 2.52× faster |
| isnan | 3 elements | 200.7 | 79.5 | 2.53× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 444.1 | 175.8 | 2.53× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 444.1 | 175.8 | 2.53× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,053.0 | 14,653.0 | 2.53× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 78,633.3 | 31,066.7 | 2.53× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,726.2 | 682.0 | 2.53× faster |
| Output reuse: sign | 8 × 3, float64 | 182.3 | 72.0 | 2.53× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 443.0 | 175.0 | 2.53× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 461.3 | 182.0 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,253.5 | 888.3 | 2.54× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 442.2 | 174.2 | 2.54× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 545.3 | 214.8 | 2.54× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,650.0 | 650.0 | 2.54× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,095.3 | 430.8 | 2.54× faster |
| transpose | 1 × 3 | 230.7 | 90.8 | 2.54× faster |
| Output reuse: negative | 8 × 3, float64 | 176.8 | 69.5 | 2.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 449.2 | 176.6 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 562.1 | 220.7 | 2.55× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 77,233.3 | 30,300.0 | 2.55× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,447.0 | 1,744.5 | 2.55× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,190.0 | 1,250.0 | 2.55× faster |
| Output reuse: isnan | 8 × 3, float64 | 181.2 | 71.0 | 2.55× faster |
| Output reuse: assign bool to bool | 576 elements | 271.5 | 106.2 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 449.2 | 175.8 | 2.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,394.7 | 936.8 | 2.56× faster |
| logical or | 1,024 elements | 657.3 | 256.9 | 2.56× faster |
| Output reuse: positive | 8 × 3, float64 | 179.7 | 70.2 | 2.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,350.0 | 1,700.0 | 2.56× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 241,722.3 | 94,376.8 | 2.56× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 80,666.7 | 31,433.3 | 2.57× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 392.0 | 152.7 | 2.57× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 242,153.0 | 94,304.3 | 2.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| rint | 3 elements | 214.8 | 83.5 | 2.57× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,412.0 | 549.0 | 2.57× faster |
| copy | 1,024 elements | 386.5 | 150.2 | 2.57× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,463,400.0 | 568,560.0 | 2.57× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 727,520.0 | 282,480.0 | 2.58× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 529.3 | 205.5 | 2.58× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 77,900.0 | 30,233.3 | 2.58× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,679.5 | 651.5 | 2.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,410.9 | 935.2 | 2.58× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 9,305.5 | 3,609.0 | 2.58× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,453.0 | 1,727.0 | 2.58× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,527.0 | 592.0 | 2.58× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 626.2 | 242.6 | 2.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,404.7 | 931.3 | 2.58× faster |
| Output reuse: floor | 8 × 3, float64 | 191.8 | 74.3 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,157.4 | 835.2 | 2.58× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 393.2 | 152.0 | 2.59× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 462.5 | 178.5 | 2.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,627.3 | 4,872.7 | 2.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,413.3 | 931.3 | 2.59× faster |
| divmod | 1,024 elements | 7,604.5 | 2,934.0 | 2.59× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,166.0 | 1,607.0 | 2.59× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 528.9 | 203.9 | 2.59× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,286.0 | 880.7 | 2.60× faster |
| atleast 2d | 1,024 elements | 291.5 | 112.3 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,196.5 | 845.7 | 2.60× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 13,663.6 | 5,254.5 | 2.60× faster |
| frombuffer.offset | 3 elements | 249.0 | 95.7 | 2.60× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,707.2 | 656.5 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 449.2 | 172.7 | 2.60× faster |
| clip | 1,024 elements | 1,342.4 | 515.8 | 2.60× faster |
| sqrt | 3 elements | 173.1 | 66.5 | 2.60× faster |
| fromiter | 1,024 elements | 13,056.3 | 5,010.8 | 2.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 565.6 | 216.8 | 2.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 560.5 | 214.8 | 2.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 555.5 | 212.9 | 2.61× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 167.2 | 64.1 | 2.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,496.5 | 1,722.7 | 2.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 453.1 | 173.4 | 2.61× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,471.9 | 563.2 | 2.61× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 650.0 | 2.62× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,700.0 | 650.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 650.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,700.0 | 650.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| Arguments: sort axis | 512 × 3, float64 | 22,120.0 | 8,450.0 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,505.5 | 1,720.3 | 2.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 470.7 | 179.7 | 2.62× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 458.6 | 175.0 | 2.62× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 545,000.0 | 207,820.0 | 2.62× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 8,989.0 | 3,427.5 | 2.62× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 445.7 | 169.9 | 2.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 455.1 | 173.4 | 2.62× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 164.1 | 62.5 | 2.62× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,527.3 | 581.8 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.63× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,814.5 | 1,452.7 | 2.63× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 455.5 | 173.4 | 2.63× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 373.0 | 142.0 | 2.63× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 444.5 | 169.1 | 2.63× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 302.0 | 114.8 | 2.63× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 460.2 | 175.0 | 2.63× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 300.5 | 114.3 | 2.63× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 456.3 | 173.4 | 2.63× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 333.5 | 126.8 | 2.63× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,346.9 | 891.8 | 2.63× faster |
| column stack | 1,024 elements | 1,484.5 | 564.0 | 2.63× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,215.4 | 461.5 | 2.63× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,809.1 | 4,863.6 | 2.63× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,732.4 | 1,037.5 | 2.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,136.8 | 810.5 | 2.64× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 360.5 | 136.7 | 2.64× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 13,090.9 | 4,963.6 | 2.64× faster |
| bitwise and | 3 elements | 184.5 | 69.9 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 546.1 | 206.6 | 2.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| floor | 3 elements | 171.4 | 64.7 | 2.65× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 315.0 | 119.0 | 2.65× faster |
| Arguments: eye dtype | 8 × 3, int64 | 633.0 | 239.0 | 2.65× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 273,468.7 | 103,233.7 | 2.65× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 165.6 | 62.5 | 2.65× faster |
| arange | 3 elements | 205.2 | 77.4 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 556.2 | 209.8 | 2.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 2,887.1 | 1,088.3 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,334.8 | 879.7 | 2.65× faster |
| Arguments: repeat counts | 8 × 3, float64 | 468.8 | 176.5 | 2.66× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,329.7 | 877.0 | 2.66× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 363.3 | 136.7 | 2.66× faster |
| integer multiply | 3 elements, int64 | 187.3 | 70.5 | 2.66× faster |
| logical not | 3 elements | 174.3 | 65.6 | 2.66× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 97,232,292.3 | 36,560,103.5 | 2.66× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,581.6 | 970.3 | 2.66× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 523.8 | 196.9 | 2.66× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 274,565.0 | 103,124.3 | 2.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,295.3 | 861.7 | 2.66× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,336.2 | 1,627.3 | 2.66× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 408.5 | 153.3 | 2.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,421.8 | 533.3 | 2.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 546.9 | 205.1 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,246.5 | 842.2 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 496.1 | 185.9 | 2.67× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,315.2 | 1,617.2 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,341.0 | 877.3 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 466.0 | 174.6 | 2.67× faster |
| Output reuse: isinf | 8 × 3, float64 | 200.2 | 75.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 452.7 | 169.5 | 2.67× faster |
| Output reuse: copysign | 512 × 3, float64 | 869.5 | 325.5 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 450.8 | 168.7 | 2.67× faster |
| Output reuse: ceil | 8 × 3, float64 | 185.0 | 69.3 | 2.67× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 273,759.0 | 102,449.2 | 2.67× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,105.8 | 787.2 | 2.67× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,860.0 | 1,441.8 | 2.68× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 163.3 | 60.9 | 2.68× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,334.8 | 1,617.5 | 2.68× faster |
| reshape | 3 elements | 383.3 | 143.0 | 2.68× faster |
| Output reuse: assign float to bool | 576 elements | 283.5 | 105.8 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 561.3 | 209.4 | 2.68× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 462.9 | 172.7 | 2.68× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,464.0 | 546.0 | 2.68× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 13,090.9 | 4,881.8 | 2.68× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,777.5 | 662.7 | 2.68× faster |
| add | 3 elements | 187.1 | 69.7 | 2.68× faster |
| round | 1,024 elements | 638.7 | 238.0 | 2.68× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,611.5 | 1,717.0 | 2.69× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,876.3 | 1,442.7 | 2.69× faster |
| Arguments: interp boundaries | 8 elements | 778.8 | 289.8 | 2.69× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 456.3 | 169.5 | 2.69× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 273,966.2 | 101,725.7 | 2.69× faster |
| invert | 3 elements | 176.0 | 65.3 | 2.70× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 14,145.5 | 5,245.5 | 2.70× faster |
| logical xor | 3 elements | 198.0 | 73.4 | 2.70× faster |
| around | 1,024 elements | 659.7 | 244.5 | 2.70× faster |
| true divide | 3 elements | 195.0 | 72.2 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,570.7 | 952.3 | 2.70× faster |
| bitwise not | 3 elements | 177.5 | 65.8 | 2.70× faster |
| atleast 1d | 1,024 elements | 157.2 | 58.2 | 2.70× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 168.7 | 62.5 | 2.70× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 449.6 | 166.4 | 2.70× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,181.0 | 437.0 | 2.70× faster |
| bitwise invert | 3 elements | 176.1 | 65.1 | 2.70× faster |
| logical or | 3 elements | 197.6 | 73.1 | 2.70× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 443.8 | 164.1 | 2.70× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 443.8 | 164.1 | 2.70× faster |
| positive | 3 elements | 180.1 | 66.6 | 2.71× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 340.0 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 493.7 | 182.4 | 2.71× faster |
| Arguments: index memoryview | 8 × 3, float64 | 725.5 | 268.0 | 2.71× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 1,974.0 | 729.0 | 2.71× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 550.8 | 203.3 | 2.71× faster |
| trunc | 3 elements | 217.5 | 80.2 | 2.71× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 446.9 | 164.8 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 446.9 | 164.8 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,580.9 | 951.6 | 2.71× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,424.0 | 525.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 8,805.8 | 3,243.1 | 2.72× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 617.8 | 227.5 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 563.3 | 207.4 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 650.8 | 239.5 | 2.72× faster |
| absolute | 3 elements | 174.3 | 64.1 | 2.72× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 450.8 | 165.6 | 2.72× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 26,233.3 | 9,633.3 | 2.72× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 410.0 | 150.5 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 464.1 | 170.3 | 2.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,267.2 | 831.6 | 2.73× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 18,942.3 | 6,945.0 | 2.73× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 77,933.3 | 28,566.7 | 2.73× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,273.7 | 833.3 | 2.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 528.9 | 193.7 | 2.73× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,100.0 | 769.3 | 2.73× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 27,666.7 | 10,133.3 | 2.73× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,371.8 | 1,601.0 | 2.73× faster |
| integer positive | 3 elements, int64 | 183.4 | 67.1 | 2.73× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 449.2 | 164.5 | 2.73× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,595.8 | 950.0 | 2.73× faster |
| diagonal | 32 × 32 | 380.5 | 139.3 | 2.73× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 26,233.3 | 9,600.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 750.0 | 2.73× faster |
| Arguments: reshape copy | 8 × 3, float64 | 551.5 | 201.7 | 2.73× faster |
| Arguments: full array fill | 512 × 3, float64 | 1,670.0 | 610.0 | 2.74× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 451.6 | 164.8 | 2.74× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 27,966.7 | 10,200.0 | 2.74× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 464.7 | 169.5 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,722.3 | 991.8 | 2.74× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,608.3 | 950.0 | 2.75× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 582.8 | 212.1 | 2.75× faster |
| integer add | 3 elements, int64 | 195.7 | 71.2 | 2.75× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 815.0 | 296.5 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,850.0 | 1,400.0 | 2.75× faster |
| Arguments: searchsorted right | 512 elements | 550.0 | 200.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 530.9 | 193.0 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.3 | 209.8 | 2.75× faster |
| bitwise or | 3 elements | 195.7 | 71.1 | 2.75× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,609.1 | 4,572.7 | 2.76× faster |
| Arguments: eye dtype | 512 × 3, int64 | 910.0 | 330.0 | 2.76× faster |
| multiply | 3 elements | 196.8 | 71.4 | 2.76× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 482.0 | 174.6 | 2.76× faster |
| around.decimals | 3 elements | 1,179.2 | 427.0 | 2.76× faster |
| logical and | 3 elements | 203.2 | 73.6 | 2.76× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 492.2 | 178.1 | 2.76× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,275.4 | 461.5 | 2.76× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 582.0 | 210.5 | 2.76× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,604.2 | 941.7 | 2.77× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 28,033.3 | 10,133.3 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 538.3 | 194.5 | 2.77× faster |
| integer abs | 3 elements, int64 | 180.3 | 65.1 | 2.77× faster |
| operator.floordiv | 3 elements | 208.6 | 75.4 | 2.77× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 452.3 | 163.3 | 2.77× faster |
| integer subtract | 3 elements, int64 | 198.4 | 71.6 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 565.2 | 203.9 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 457.0 | 164.8 | 2.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,283.6 | 823.4 | 2.77× faster |
| integer absolute | 3 elements, int64 | 181.5 | 65.5 | 2.77× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 473.2 | 170.5 | 2.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,047.4 | 736.8 | 2.78× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 503.9 | 181.3 | 2.78× faster |
| subtract | 3 elements | 200.5 | 72.1 | 2.78× faster |
| abs | 3 elements | 181.3 | 65.2 | 2.78× faster |
| maximum | 3 elements | 202.1 | 72.6 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 452.7 | 162.5 | 2.79× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,461.0 | 524.0 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 453.1 | 162.5 | 2.79× faster |
| minimum | 3 elements | 201.3 | 72.2 | 2.79× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 279.3 | 100.0 | 2.79× faster |
| Arguments: fromiter count | 512 Python integers | 6,535.0 | 2,340.0 | 2.79× faster |
| integer minimum | 3 elements, int64 | 200.5 | 71.8 | 2.79× faster |
| right shift | 3 elements | 195.2 | 69.9 | 2.79× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 19,108.0 | 6,839.3 | 2.79× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,261.4 | 808.8 | 2.80× faster |
| negative | 3 elements | 182.0 | 65.1 | 2.80× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 25,904.5 | 9,257.0 | 2.80× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 4,730.0 | 1,690.0 | 2.80× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,309.2 | 467.7 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 750.0 | 2.80× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 68,800.0 | 24,566.7 | 2.80× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,860.8 | 42,773.5 | 2.80× faster |
| integer maximum | 3 elements, int64 | 201.5 | 71.9 | 2.80× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,010.0 | 360.0 | 2.81× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,355,680.0 | 483,060.0 | 2.81× faster |
| sign | 3 elements | 185.3 | 66.0 | 2.81× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 2,198.2 | 782.5 | 2.81× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 1,090.0 | 387.5 | 2.81× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,608.3 | 925.0 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,494.5 | 884.4 | 2.82× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,466.7 | 46,536.7 | 2.83× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 608.5 | 215.3 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 539.1 | 190.6 | 2.83× faster |
| integer operator.remainder | 3 elements, int64 | 212.5 | 75.1 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 497.3 | 175.8 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 495.3 | 175.0 | 2.83× faster |
| bitwise xor | 3 elements | 214.2 | 75.7 | 2.83× faster |
| logical and | 1,024 elements | 726.2 | 256.5 | 2.83× faster |
| integer negative | 3 elements, int64 | 185.1 | 65.4 | 2.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,316.9 | 464.6 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 510.5 | 180.1 | 2.84× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,557.0 | 95,061.0 | 2.84× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,383.1 | 487.7 | 2.84× faster |
| diagonal | 1 × 3 | 376.5 | 132.8 | 2.84× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 268,952.0 | 94,735.7 | 2.84× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 11,442.9 | 4,028.6 | 2.84× faster |
| left shift | 3 elements | 198.7 | 69.9 | 2.84× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 120,326.8 | 42,343.3 | 2.84× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 506.3 | 178.1 | 2.84× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,522.7 | 887.1 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 591.0 | 207.8 | 2.84× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 536.7 | 188.7 | 2.84× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 650.0 | 2.85× faster |
| ceil | 3 elements | 183.5 | 64.5 | 2.85× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 187.3 | 65.8 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 539.1 | 189.1 | 2.85× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 118,747.8 | 41,632.0 | 2.85× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,853.0 | 2,750.0 | 2.86× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,401.5 | 490.8 | 2.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,709.0 | 1,648.0 | 2.86× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 174.2 | 60.9 | 2.86× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,242.1 | 784.2 | 2.86× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 13,463.6 | 4,709.1 | 2.86× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 502.7 | 175.8 | 2.86× faster |
| arange: integer step | 10,000 elements | 2,824.3 | 985.5 | 2.87× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 225.0 | 78.5 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,708.6 | 944.9 | 2.87× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,604.2 | 908.3 | 2.87× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,595.8 | 904.2 | 2.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,900.0 | 3,100.0 | 2.87× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 13,654.5 | 4,754.5 | 2.87× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 520.7 | 181.3 | 2.87× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 84,033.3 | 29,233.3 | 2.87× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 1,650.9 | 573.7 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 654.3 | 227.3 | 2.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 223.2 | 77.5 | 2.88× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,616.7 | 908.3 | 2.88× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 482.0 | 167.2 | 2.88× faster |
| Arguments: take clip | 8 × 3, float64 | 533.5 | 185.0 | 2.88× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 23,466.7 | 8,133.3 | 2.89× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 118,840.8 | 41,184.3 | 2.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 519.9 | 180.1 | 2.89× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 3,423.8 | 1,185.7 | 2.89× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 23,500.0 | 8,133.3 | 2.89× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 820,766.7 | 283,966.7 | 2.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 582.8 | 201.6 | 2.89× faster |
| Arguments: take wrap | 8 × 3, float64 | 519.8 | 179.7 | 2.89× faster |
| Output reuse: hypot | 8 × 3, float64 | 377.5 | 130.2 | 2.90× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,313.3 | 1,487.2 | 2.90× faster |
| integer equal | 3 elements, int64 | 192.5 | 66.3 | 2.90× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 13,617.8 | 4,692.7 | 2.90× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 84,166.7 | 29,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,000.0 | 3,100.0 | 2.90× faster |
| Array method: prod | 3 elements | 384.0 | 132.2 | 2.90× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,449.0 | 499.0 | 2.90× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 508.2 | 175.0 | 2.90× faster |
| squeeze | 1 × 3 | 182.3 | 62.8 | 2.90× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 17,767.3 | 6,115.6 | 2.91× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 584.8 | 201.2 | 2.91× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 17,720.5 | 6,093.7 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,707.4 | 930.9 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 3,381.0 | 1,161.9 | 2.91× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,282.5 | 784.2 | 2.91× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,155.0 | 396.5 | 2.91× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,473.7 | 849.1 | 2.91× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 9,157.1 | 3,142.9 | 2.91× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 23,287.5 | 7,987.5 | 2.92× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 17,773.1 | 6,095.0 | 2.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,709.0 | 928.9 | 2.92× faster |
| Arguments: full like array fill | 512 × 3, float64 | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,310.8 | 1,477.8 | 2.92× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,057.5 | 1,390.0 | 2.92× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,158.7 | 739.2 | 2.92× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,353.8 | 463.1 | 2.92× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 17,765.5 | 6,075.2 | 2.92× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,527.0 | 522.0 | 2.93× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 582.8 | 199.2 | 2.93× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 491.4 | 168.0 | 2.93× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 522.3 | 178.5 | 2.93× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.9 | 214.8 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 536.3 | 183.2 | 2.93× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 2,301.8 | 786.0 | 2.93× faster |
| Arguments: diag offset | 8 × 3, float64 | 533.0 | 182.0 | 2.93× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 85,100.0 | 29,033.3 | 2.93× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,850.0 | 3,700.0 | 2.93× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,258.3 | 1,451.2 | 2.93× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 24,066.7 | 8,200.0 | 2.93× faster |
| arange | 1,024 elements | 493.7 | 168.1 | 2.94× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,375.0 | 5,235.3 | 2.94× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 3,984.0 | 1,356.0 | 2.94× faster |
| squared distance | 1,024 elements | 1,053.0 | 358.4 | 2.94× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 501.6 | 170.7 | 2.94× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,167.0 | 737.5 | 2.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 3,428.6 | 1,166.7 | 2.94× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,160.5 | 394.8 | 2.94× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,164.3 | 395.7 | 2.94× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 23,950.0 | 8,137.5 | 2.94× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 18,137.5 | 6,162.5 | 2.94× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,376.9 | 467.7 | 2.94× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,747.0 | 4,668.5 | 2.94× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,149.8 | 730.0 | 2.94× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 80,533.3 | 27,333.3 | 2.95× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.9 | 213.3 | 2.95× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 39,781.3 | 13,490.5 | 2.95× faster |
| integer less equal | 3 elements, int64 | 200.2 | 67.9 | 2.95× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,729.2 | 925.0 | 2.95× faster |
| atleast 2d | 3 elements | 283.5 | 96.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,100.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,100.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,100.0 | 2.95× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,277.3 | 1,447.5 | 2.95× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 3,447.6 | 1,166.7 | 2.96× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 84,433.0 | 28,566.7 | 2.96× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,478.9 | 838.6 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 524.6 | 177.3 | 2.96× faster |
| integer not equal | 3 elements, int64 | 197.8 | 66.9 | 2.96× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 24,066.7 | 8,133.3 | 2.96× faster |
| integer less | 3 elements, int64 | 198.1 | 67.0 | 2.96× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 1,678.9 | 566.7 | 2.96× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 523.4 | 176.6 | 2.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,200.0 | 3,100.0 | 2.97× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 7,461.9 | 2,514.3 | 2.97× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 525.4 | 177.0 | 2.97× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,287.0 | 770.3 | 2.97× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,438.1 | 2,504.8 | 2.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,800.0 | 3,300.0 | 2.97× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,100.0 | 27,300.0 | 2.97× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 52,433.3 | 17,633.3 | 2.97× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 10,757.1 | 3,614.3 | 2.98× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 505.9 | 169.9 | 2.98× faster |
| integer greater | 3 elements, int64 | 199.7 | 67.0 | 2.98× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,014.3 | 1,347.6 | 2.98× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 629.7 | 211.3 | 2.98× faster |
| logical xor | 1,024 elements | 766.6 | 257.3 | 2.98× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 537.9 | 180.5 | 2.98× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,683.2 | 900.0 | 2.98× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 1,935.5 | 648.8 | 2.98× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 84,633.3 | 28,366.7 | 2.98× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 354.3 | 118.7 | 2.98× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 18,500.0 | 6,187.5 | 2.99× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 493.0 | 164.8 | 2.99× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 525.8 | 175.8 | 2.99× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 763.3 | 255.0 | 2.99× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 11,225.0 | 3,750.0 | 2.99× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 217,100.0 | 72,500.0 | 2.99× faster |
| not equal | 3 elements | 202.5 | 67.6 | 3.00× faster |
| random.uniform | 1,024 elements | 4,513.7 | 1,505.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,300.0 | 3,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 388.5 | 129.5 | 3.00× faster |
| Arguments: full like array fill | 8 × 3, float64 | 400.5 | 133.5 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 274,696.9 | 91,535.2 | 3.00× faster |
| equal | 3 elements | 199.5 | 66.4 | 3.00× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 129,867.0 | 43,194.5 | 3.01× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,329.0 | 1,438.7 | 3.01× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,535.0 | 510.0 | 3.01× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,955.0 | 1,646.0 | 3.01× faster |
| bool | scalar 3 | 137.7 | 45.7 | 3.01× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,055.0 | 1,346.5 | 3.01× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 10,628.6 | 3,528.6 | 3.01× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,265.0 | 1,415.5 | 3.01× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 219,680.0 | 72,900.0 | 3.01× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 494.5 | 164.1 | 3.01× faster |
| fmin.different | 3 elements | 249.5 | 82.7 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 618.4 | 205.1 | 3.02× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 503.8 | 167.0 | 3.02× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 84,166.7 | 27,900.0 | 3.02× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,178.5 | 1,384.8 | 3.02× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 497.7 | 164.8 | 3.02× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 613.3 | 203.1 | 3.02× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,353.2 | 1,440.0 | 3.02× faster |
| greater equal | 3 elements | 202.9 | 67.1 | 3.02× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 543.4 | 179.7 | 3.02× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 217,620.0 | 71,899.8 | 3.03× faster |
| divmod | 3 elements | 468.3 | 154.5 | 3.03× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 530.5 | 175.0 | 3.03× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 523.8 | 172.7 | 3.03× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,245.0 | 1,399.0 | 3.03× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 501.6 | 165.2 | 3.04× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 503.1 | 165.6 | 3.04× faster |
| Output reuse: logical not | 512 × 3, float64 | 771.2 | 253.7 | 3.04× faster |
| greater | 3 elements | 201.6 | 66.3 | 3.04× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 9,571.4 | 3,142.9 | 3.05× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 521.1 | 171.1 | 3.05× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 544.9 | 178.9 | 3.05× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 516.8 | 169.5 | 3.05× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 553.1 | 181.2 | 3.05× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,677.7 | 877.3 | 3.05× faster |
| less equal | 3 elements | 205.4 | 67.3 | 3.05× faster |
| bool | scalar 1,024 | 141.2 | 46.2 | 3.05× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 274,781.5 | 89,953.0 | 3.05× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 273,957.4 | 89,616.7 | 3.06× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 274,083.7 | 89,619.0 | 3.06× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,324.2 | 1,413.0 | 3.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,100.0 | 3,300.0 | 3.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,100.0 | 3,300.0 | 3.06× faster |
| diag | 3 elements | 593.2 | 193.7 | 3.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,800.0 | 3,200.0 | 3.06× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 273,628.2 | 89,247.5 | 3.07× faster |
| less | 3 elements | 204.3 | 66.6 | 3.07× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 517.6 | 168.7 | 3.07× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,041.7 | 339.6 | 3.07× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,337.0 | 1,413.7 | 3.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,150.0 | 700.0 | 3.07× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 657.8 | 214.1 | 3.07× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 10,714.3 | 3,485.7 | 3.07× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 3,984.7 | 1,295.8 | 3.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 800.0 | 260.0 | 3.08× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 274,764.7 | 89,277.0 | 3.08× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,157.1 | 2,323.8 | 3.08× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 656.3 | 212.9 | 3.08× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 72,566.7 | 23,533.3 | 3.08× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 9,700.0 | 3,142.9 | 3.09× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,319.5 | 1,399.5 | 3.09× faster |
| copy | 3 elements | 238.5 | 77.2 | 3.09× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 366.8 | 118.8 | 3.09× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 568.4 | 184.0 | 3.09× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 274,739.2 | 88,832.0 | 3.09× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 568.0 | 183.6 | 3.09× faster |
| diff | 1,024 elements | 1,176.8 | 380.2 | 3.09× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 11,100.0 | 3,585.7 | 3.10× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 3,941.2 | 1,273.0 | 3.10× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 275,898.2 | 89,098.5 | 3.10× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 53,900.0 | 17,400.0 | 3.10× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,390.0 | 1,417.0 | 3.10× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 575.0 | 185.5 | 3.10× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 893,666.7 | 288,300.0 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 3,752.5 | 1,210.2 | 3.10× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 622.7 | 200.8 | 3.10× faster |
| fliplr | 1,024 elements | 225.7 | 72.7 | 3.10× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 568.8 | 183.2 | 3.10× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 630.9 | 203.1 | 3.11× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,567.0 | 504.0 | 3.11× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 25,037.5 | 8,050.0 | 3.11× faster |
| divide | 3 elements | 211.3 | 67.9 | 3.11× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,549.1 | 819.3 | 3.11× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 556.6 | 178.9 | 3.11× faster |
| round.decimals | 3 elements | 1,216.8 | 391.0 | 3.11× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,125.7 | 1,325.8 | 3.11× faster |
| integer greater equal | 3 elements, int64 | 201.5 | 64.7 | 3.11× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 657.0 | 210.9 | 3.11× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,350.0 | 433.3 | 3.12× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,161.7 | 1,335.5 | 3.12× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 18,075.0 | 5,800.0 | 3.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,323.2 | 1,387.2 | 3.12× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 275,894.0 | 88,493.7 | 3.12× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 565.2 | 181.3 | 3.12× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,944.0 | 1,585.0 | 3.12× faster |
| 2D vector negation | pre-existing rows | 189.1 | 60.5 | 3.12× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 518.0 | 165.6 | 3.13× faster |
| Arguments: randint dtype | 512 Boolean elements | 2,520.0 | 805.0 | 3.13× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,981.8 | 1,590.9 | 3.13× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 274,005.5 | 87,481.8 | 3.13× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 336.8 | 107.5 | 3.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 1,925.0 | 614.5 | 3.13× faster |
| interp.periodic | 1,024 elements | 26,963.3 | 8,603.3 | 3.13× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 274,270.7 | 87,495.5 | 3.13× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 568.4 | 181.3 | 3.14× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 240,860.0 | 76,780.0 | 3.14× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 633.6 | 202.0 | 3.14× faster |
| Arguments: argsort axis | 512 × 3, float64 | 25,105.0 | 8,000.0 | 3.14× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 11,342.9 | 3,614.3 | 3.14× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 260,186.5 | 82,887.2 | 3.14× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,846.3 | 588.0 | 3.14× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,253.5 | 1,353.7 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 700.0 | 3.14× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 3,500.0 | 3.14× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 261,040.2 | 83,041.0 | 3.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,941.4 | 935.5 | 3.14× faster |
| array equal | 1,024 elements | 897.7 | 285.5 | 3.14× faster |
| sort | 3 elements, non-monotonic | 445.7 | 141.7 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,974.2 | 945.7 | 3.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 567.6 | 180.5 | 3.15× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 523.4 | 166.4 | 3.15× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 87,500.0 | 27,766.7 | 3.15× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,949.6 | 935.2 | 3.15× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 54,300.0 | 17,200.0 | 3.16× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,936.4 | 1,563.6 | 3.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,427.3 | 768.7 | 3.16× faster |
| operator.divmod | 3 elements | 477.8 | 151.3 | 3.16× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 261,139.0 | 82,679.5 | 3.16× faster |
| 3D vector component-wise multiplication | pre-existing rows | 204.0 | 64.6 | 3.16× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,330.0 | 1,370.0 | 3.16× faster |
| unique: return index | 512 elements | 7,145.0 | 2,260.0 | 3.16× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 283,320.0 | 89,580.0 | 3.16× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 274,736.7 | 86,864.2 | 3.16× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,948.0 | 932.0 | 3.16× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 17,600.0 | 5,562.5 | 3.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 544.5 | 171.9 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 533.6 | 168.4 | 3.17× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,322.0 | 417.0 | 3.17× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 290,580.0 | 91,580.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.4 | 180.5 | 3.18× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 541.4 | 170.3 | 3.18× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 5,795.0 | 1,820.0 | 3.18× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 547.7 | 171.9 | 3.19× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,377.0 | 431.7 | 3.19× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,112.8 | 1,289.0 | 3.19× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 218,680.0 | 68,520.0 | 3.19× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 28,100.0 | 8,800.0 | 3.19× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,736.8 | 543.9 | 3.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,986.3 | 934.4 | 3.20× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 652.3 | 203.9 | 3.20× faster |
| cumprod | 1,024 elements | 3,530.7 | 1,103.4 | 3.20× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 42,430.5 | 13,241.8 | 3.20× faster |
| integer operator.invert | 3 elements, int64 | 192.5 | 60.1 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 555.9 | 173.4 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 528.5 | 164.8 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,006.2 | 937.5 | 3.21× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 294,360.0 | 91,740.0 | 3.21× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 10,085.7 | 3,142.9 | 3.21× faster |
| fliplr | 3 elements | 221.5 | 69.0 | 3.21× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 253,546.8 | 78,969.0 | 3.21× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,250.0 | 700.0 | 3.21× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 262,193.7 | 81,498.2 | 3.22× faster |
| 3D vector absolute value | pre-existing rows | 199.0 | 61.8 | 3.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 548.0 | 170.3 | 3.22× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 251,484.0 | 78,146.0 | 3.22× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,242.1 | 696.5 | 3.22× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 18,037.5 | 5,600.0 | 3.22× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 25,087.5 | 7,787.5 | 3.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 538.7 | 167.2 | 3.22× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 584.0 | 181.3 | 3.22× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 252,276.2 | 78,249.3 | 3.22× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,070.0 | 1,262.0 | 3.23× faster |
| Array method: sum | 1,024 elements | 432.3 | 133.9 | 3.23× faster |
| flip | 3 elements | 260.0 | 80.5 | 3.23× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 560.9 | 173.4 | 3.23× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 716.7 | 221.5 | 3.24× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 28,266.7 | 8,733.3 | 3.24× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 2,752.3 | 849.2 | 3.24× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 254,202.8 | 78,318.0 | 3.25× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,312.5 | 5,950.0 | 3.25× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 86,133.3 | 26,533.3 | 3.25× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 301,980.0 | 93,020.0 | 3.25× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 18,837.5 | 5,800.0 | 3.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 653.1 | 200.8 | 3.25× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 11,942.9 | 3,671.4 | 3.25× faster |
| vector norm: ord=3, axis=0 | 8 elements | 1,790.0 | 550.0 | 3.25× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 13,605.0 | 4,180.0 | 3.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 658.6 | 202.3 | 3.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 588.7 | 180.9 | 3.25× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,329.2 | 408.3 | 3.26× faster |
| integer operator.absolute | 3 elements, int64 | 196.1 | 60.2 | 3.26× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 880.0 | 270.0 | 3.26× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 18,012.5 | 5,525.0 | 3.26× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 690,939.8 | 211,920.0 | 3.26× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 75,666.7 | 23,200.0 | 3.26× faster |
| 3D vector component-wise division | pre-existing rows | 211.4 | 64.7 | 3.27× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,320.8 | 404.2 | 3.27× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 13,181.8 | 4,027.3 | 3.27× faster |
| 3D vector unary plus | pre-existing rows | 192.8 | 58.9 | 3.28× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 28,766.7 | 8,766.7 | 3.28× faster |
| 2D vector component-wise division | pre-existing rows | 211.4 | 64.4 | 3.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 568.0 | 173.0 | 3.28× faster |
| operator.xor | 3 elements | 216.2 | 65.9 | 3.28× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,141.7 | 1,261.3 | 3.28× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 6,947.6 | 2,114.3 | 3.29× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 18,287.5 | 5,562.5 | 3.29× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 11,557.1 | 3,514.3 | 3.29× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 6,895.2 | 2,095.2 | 3.29× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 3,981.0 | 1,209.5 | 3.29× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,163.5 | 353.5 | 3.29× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,412.0 | 429.0 | 3.29× faster |
| 2D vector unary plus | pre-existing rows | 191.4 | 58.1 | 3.29× faster |
| operator.right shift | 3 elements | 215.1 | 65.3 | 3.30× faster |
| integer divmod | 3 elements, int64 | 460.1 | 139.5 | 3.30× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 52,100.0 | 15,800.0 | 3.30× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 13,400.0 | 4,063.6 | 3.30× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,689.5 | 512.3 | 3.30× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 683.0 | 207.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,467.0 | 444.0 | 3.30× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,319.3 | 701.8 | 3.31× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,134.8 | 1,250.3 | 3.31× faster |
| operator.left shift | 3 elements | 216.0 | 65.3 | 3.31× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,434.5 | 1,340.0 | 3.31× faster |
| integer operator.bitwise and | 3 elements, int64 | 215.6 | 65.1 | 3.31× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 548.8 | 165.6 | 3.31× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 17,400.0 | 5,250.0 | 3.31× faster |
| integer operator.subtract | 3 elements, int64 | 216.1 | 65.2 | 3.32× faster |
| integer operator.negative | 3 elements, int64 | 197.6 | 59.6 | 3.32× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 18,412.5 | 5,550.0 | 3.32× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 7,161.9 | 2,157.1 | 3.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,143.2 | 945.7 | 3.32× faster |
| 2D vector subtraction | pre-existing rows | 213.5 | 64.2 | 3.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 262,821.2 | 79,057.5 | 3.32× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 11,818.2 | 3,554.5 | 3.32× faster |
| Output reuse: argmin | 8 × 3, float64 | 458.0 | 137.5 | 3.33× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,496.0 | 449.0 | 3.33× faster |
| integer operator.positive | 3 elements, int64 | 198.0 | 59.4 | 3.33× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 664.0 | 199.0 | 3.34× faster |
| 3D vector negation | pre-existing rows | 195.2 | 58.5 | 3.34× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 29,166.7 | 8,733.3 | 3.34× faster |
| integer operator.bitwise or | 3 elements, int64 | 217.7 | 65.2 | 3.34× faster |
| 3D vector subtraction | pre-existing rows | 216.4 | 64.8 | 3.34× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 74,433.3 | 22,266.7 | 3.34× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 78,033.3 | 23,333.3 | 3.34× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,321.0 | 395.0 | 3.34× faster |
| integer operator.add | 3 elements, int64 | 216.7 | 64.8 | 3.35× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,691.2 | 505.3 | 3.35× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,416.8 | 423.2 | 3.35× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 2,941.5 | 878.5 | 3.35× faster |
| intp | scalar 1,024 | 163.3 | 48.8 | 3.35× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 52,800.0 | 15,766.7 | 3.35× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,110.0 | 630.0 | 3.35× faster |
| integer operator.multiply | 3 elements, int64 | 217.2 | 64.8 | 3.35× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,124.5 | 932.5 | 3.35× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 53,166.7 | 15,866.7 | 3.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 565.6 | 168.8 | 3.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,287.9 | 682.0 | 3.35× faster |
| flip | 1,024 elements | 276.8 | 82.5 | 3.35× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,287.2 | 681.5 | 3.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,350.0 | 700.0 | 3.36× faster |
| trace | 32 × 32 | 597.5 | 177.8 | 3.36× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,275.0 | 379.2 | 3.36× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 241,240.0 | 71,720.0 | 3.36× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 17,149.5 | 5,094.3 | 3.37× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 29,300.0 | 8,700.0 | 3.37× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,444.2 | 1,319.2 | 3.37× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 260,965.0 | 77,441.5 | 3.37× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,237.0 | 2,442.7 | 3.37× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 53,400.0 | 15,833.3 | 3.37× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 2,853.8 | 846.2 | 3.37× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,813,220.2 | 537,440.0 | 3.37× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 261,694.2 | 77,541.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.37× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 638.0 | 189.0 | 3.38× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,098.5 | 1,213.7 | 3.38× faster |
| trace | 1 × 3 | 603.2 | 178.5 | 3.38× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 661.0 | 195.5 | 3.38× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,378.9 | 703.5 | 3.38× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,496.0 | 442.0 | 3.38× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,838,560.0 | 543,160.0 | 3.38× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,660,799.8 | 1,079,900.0 | 3.39× faster |
| ix | 1,024 elements | 1,097.4 | 323.5 | 3.39× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,208.8 | 356.1 | 3.39× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 573.4 | 168.7 | 3.40× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,347.6 | 2,161.9 | 3.40× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,460.0 | 1,312.0 | 3.40× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,131.3 | 921.0 | 3.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 850.0 | 250.0 | 3.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,820.0 | 829.2 | 3.40× faster |
| vecdot | 1,024 elements | 726.8 | 213.5 | 3.40× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,108.3 | 1,206.2 | 3.41× faster |
| diag | 32 elements | 855.2 | 251.0 | 3.41× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 750.0 | 220.0 | 3.41× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,242.9 | 1,242.9 | 3.41× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,832,320.0 | 536,659.8 | 3.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 18,012.5 | 5,275.0 | 3.41× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 662.5 | 194.0 | 3.41× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,325.0 | 388.0 | 3.41× faster |
| rollaxis | 16 × 64 | 341.8 | 100.0 | 3.42× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,281.0 | 2,128.6 | 3.42× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,396.0 | 408.0 | 3.42× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 54,166.7 | 15,800.0 | 3.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 700.0 | 3.43× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 700.0 | 3.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 700.0 | 3.43× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 700.0 | 3.43× faster |
| hstack | 1,024 elements | 1,028.9 | 300.1 | 3.43× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 51,900.0 | 15,133.3 | 3.43× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 2,938.0 | 855.7 | 3.43× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 652.5 | 190.0 | 3.43× faster |
| Output reuse: argmax | 8 × 3, float64 | 426.0 | 124.0 | 3.44× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,100.0 | 3,518.2 | 3.44× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,151.8 | 1,206.7 | 3.44× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 695.0 | 202.0 | 3.44× faster |
| Array protocol: iter | 3 int64 elements | 284.0 | 82.5 | 3.44× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,151.5 | 1,206.0 | 3.44× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 2,898.5 | 841.5 | 3.44× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 60,485.5 | 17,558.5 | 3.44× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,125.0 | 5,550.0 | 3.45× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 625.5 | 181.5 | 3.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,199.5 | 1,217.8 | 3.45× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,276.2 | 2,109.5 | 3.45× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 261,822.5 | 75,851.0 | 3.45× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 262,644.2 | 76,082.5 | 3.45× faster |
| array equiv | 1,024 elements | 1,011.0 | 292.7 | 3.45× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 263,104.9 | 76,141.2 | 3.46× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 296,100.0 | 85,640.0 | 3.46× faster |
| Output reuse: take | 8 × 3, float64 | 769.5 | 222.5 | 3.46× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 619.5 | 179.0 | 3.46× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 923,980.0 | 266,960.0 | 3.46× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,074.5 | 888.2 | 3.46× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 261,485.5 | 75,517.5 | 3.46× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,339.3 | 386.7 | 3.46× faster |
| Contour: assign row | 40 × 2, float64 | 144.0 | 41.5 | 3.47× faster |
| Contour: add row in-place | 32 × 3, float64 | 439.0 | 126.5 | 3.47× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,073.0 | 1,173.0 | 3.47× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 922,800.0 | 265,340.0 | 3.48× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,426.0 | 410.0 | 3.48× faster |
| random.rand | 3 elements | 345.3 | 99.2 | 3.48× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,143.7 | 1,190.8 | 3.48× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,459.6 | 705.3 | 3.49× faster |
| where | 3 elements | 408.5 | 117.1 | 3.49× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 528.9 | 151.6 | 3.49× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 612.5 | 175.5 | 3.49× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 793.0 | 227.0 | 3.49× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 523.0 | 149.6 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 528.9 | 151.2 | 3.50× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,066.0 | 1,162.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 493.7 | 141.0 | 3.50× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,093.0 | 1,168.5 | 3.50× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,107.0 | 601.0 | 3.51× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 24,336.0 | 6,937.5 | 3.51× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,642.5 | 752.5 | 3.51× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 442.5 | 126.0 | 3.51× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 81,500.0 | 23,200.0 | 3.51× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 1,979.3 | 563.3 | 3.51× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 7,447.6 | 2,119.0 | 3.51× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 387,960.0 | 110,360.0 | 3.52× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,740.0 | 1,348.0 | 3.52× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 81,366.7 | 23,133.3 | 3.52× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 54,166.7 | 15,400.0 | 3.52× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 31,523.0 | 8,958.5 | 3.52× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 261,693.7 | 74,369.2 | 3.52× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 18,550.0 | 5,262.5 | 3.52× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 2,880.0 | 816.9 | 3.53× faster |
| Contour: column slice add | 40 × 2, float64 | 455.0 | 129.0 | 3.53× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 375,336.8 | 106,393.3 | 3.53× faster |
| Array method: all | 1,024 elements | 631.2 | 178.9 | 3.53× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 23,800.0 | 6,737.5 | 3.53× faster |
| Output reuse: logical xor | 512 × 3, float64 | 922.8 | 261.0 | 3.54× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,345.5 | 3,490.9 | 3.54× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,305.0 | 369.0 | 3.54× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,100.0 | 6,812.5 | 3.54× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 53,900.0 | 15,233.3 | 3.54× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 297,280.0 | 84,000.0 | 3.54× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 833.0 | 235.2 | 3.54× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 357.0 | 100.8 | 3.54× faster |
| Arguments: full dtype | 8 × 3, int64 | 502.0 | 141.5 | 3.55× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 611.2 | 172.3 | 3.55× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,527.3 | 3,527.3 | 3.55× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,057.0 | 579.0 | 3.55× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 262,193.2 | 73,743.7 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 14,700.0 | 4,133.3 | 3.56× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,270.0 | 1,200.0 | 3.56× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,463.0 | 411.0 | 3.56× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,418.2 | 3,481.8 | 3.57× faster |
| ix | 3 elements | 1,085.7 | 304.2 | 3.57× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 261,851.2 | 73,245.5 | 3.57× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 70,666.7 | 19,766.7 | 3.58× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,257.1 | 1,190.5 | 3.58× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 418,880.0 | 117,120.0 | 3.58× faster |
| broadcast arrays | 3 elements | 686.0 | 191.8 | 3.58× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,463.6 | 3,481.8 | 3.58× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 737.5 | 206.0 | 3.58× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,200.5 | 893.8 | 3.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,274.6 | 635.2 | 3.58× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 277,533.0 | 77,426.3 | 3.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,087.5 | 5,325.0 | 3.58× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 791,359.8 | 220,720.0 | 3.59× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,338.1 | 1,209.5 | 3.59× faster |
| Output reuse: any | 512 × 3, float64 | 4,174.8 | 1,162.7 | 3.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,557.1 | 2,104.8 | 3.59× faster |
| eye | 32 × 32 | 833.0 | 232.0 | 3.59× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,024.0 | 841.7 | 3.59× faster |
| logical not | 1,024 elements | 588.8 | 163.8 | 3.60× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 39,119.3 | 10,871.2 | 3.60× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 790.5 | 219.5 | 3.60× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,228.6 | 1,171.4 | 3.61× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,169.2 | 877.7 | 3.61× faster |
| integer operator.equal | 3 elements, int64 | 213.7 | 59.2 | 3.61× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 632.0 | 175.0 | 3.61× faster |
| integer operator.less | 3 elements, int64 | 213.9 | 59.2 | 3.61× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 817.5 | 226.0 | 3.62× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 592.5 | 163.7 | 3.62× faster |
| integer operator.less equal | 3 elements, int64 | 214.5 | 59.3 | 3.62× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 7,566.7 | 2,090.5 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 506.2 | 139.8 | 3.62× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 50,700.0 | 14,000.0 | 3.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,884.4 | 520.3 | 3.62× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 30,566.0 | 8,436.0 | 3.62× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,529.0 | 4,276.3 | 3.63× faster |
| int64 | scalar 1,024 | 165.2 | 45.5 | 3.63× faster |
| Contour: add row in-place | 31 × 3, float64 | 454.0 | 125.0 | 3.63× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,238.1 | 1,166.7 | 3.63× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,305.1 | 634.4 | 3.63× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 543.8 | 149.6 | 3.63× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 389,700.0 | 107,200.0 | 3.64× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,382.0 | 380.0 | 3.64× faster |
| broadcast arrays | 1,024 elements | 692.0 | 190.3 | 3.64× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 262,607.7 | 72,192.2 | 3.64× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 1,034,433.3 | 284,366.7 | 3.64× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 808.0 | 222.0 | 3.64× faster |
| integer operator.greater | 3 elements, int64 | 215.5 | 59.2 | 3.64× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 261,473.5 | 71,792.7 | 3.64× faster |
| int64 | scalar 3 | 163.0 | 44.8 | 3.64× faster |
| distance | 1,024 elements | 1,374.3 | 377.2 | 3.64× faster |
| rollaxis | 1 × 3 | 358.0 | 98.3 | 3.64× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,825.0 | 6,812.5 | 3.64× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,451.5 | 946.5 | 3.65× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 84,633.3 | 23,200.0 | 3.65× faster |
| nonzero | 1,024 elements | 1,879.8 | 515.2 | 3.65× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,837.5 | 6,800.0 | 3.65× faster |
| Arguments: full like dtype | 8 × 3, int64 | 625.0 | 171.0 | 3.65× faster |
| integer operator.not equal | 3 elements, int64 | 216.5 | 59.2 | 3.66× faster |
| Output reuse: floor divide | 8 × 3, float64 | 434.5 | 118.8 | 3.66× faster |
| intp | scalar 3 | 166.5 | 45.5 | 3.66× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 1,881.6 | 514.1 | 3.66× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 276,160.0 | 75,440.0 | 3.66× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,400.0 | 15,133.3 | 3.66× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 24,950.0 | 6,812.5 | 3.66× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 2,687.7 | 733.8 | 3.66× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 24,687.5 | 6,737.5 | 3.66× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 1,884.8 | 514.1 | 3.67× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,132.2 | 854.3 | 3.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,500.0 | 3.67× faster |
| vstack | 1,024 elements | 1,349.8 | 368.0 | 3.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 475.8 | 129.7 | 3.67× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 2,800.0 | 763.1 | 3.67× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,042.9 | 1,919.0 | 3.67× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 48,339.8 | 13,166.3 | 3.67× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 24,925.0 | 6,787.5 | 3.67× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 2,650.8 | 721.5 | 3.67× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 834.0 | 227.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 1,892.2 | 514.8 | 3.68× faster |
| Output reuse: divide | 8 × 3, float64 | 292.2 | 79.5 | 3.68× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,862.5 | 6,762.5 | 3.68× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,150.0 | 1,400.0 | 3.68× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 31,025.0 | 8,429.5 | 3.68× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,190.8 | 866.7 | 3.68× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,701,839.8 | 462,240.0 | 3.68× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 24,975.0 | 6,775.0 | 3.69× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,704,140.0 | 462,260.0 | 3.69× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 1,973.5 | 535.3 | 3.69× faster |
| zeros like: dtype=int | 8 elements | 590.0 | 160.0 | 3.69× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,427.5 | 387.0 | 3.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,894.9 | 513.3 | 3.69× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 2,698.5 | 730.8 | 3.69× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 275,040.0 | 74,400.0 | 3.70× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,652.0 | 52,911.5 | 3.70× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 194,609.2 | 52,495.5 | 3.71× faster |
| Output reuse: round | 8 × 3, float64 | 483.2 | 130.2 | 3.71× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 14,600.0 | 3,933.3 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 2,920.0 | 786.2 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D vector component-wise multiplication | pre-existing rows | 238.0 | 64.1 | 3.71× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 618.5 | 166.5 | 3.71× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,158.0 | 849.8 | 3.72× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,599.5 | 968.0 | 3.72× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 2,878.5 | 773.8 | 3.72× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 620.0 | 166.5 | 3.72× faster |
| Output reuse: remainder | 8 × 3, float64 | 433.0 | 116.2 | 3.72× faster |
| Contour: flatnonzero sparse | 2,048 elements | 799.0 | 214.4 | 3.73× faster |
| Output reuse: add | 8 × 3, float64 | 293.5 | 78.8 | 3.73× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,690.8 | 721.5 | 3.73× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 843.5 | 226.0 | 3.73× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 1,958.6 | 524.6 | 3.73× faster |
| Output reuse: subtract | 8 × 3, float64 | 295.0 | 79.0 | 3.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,916.8 | 513.3 | 3.73× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 4,381.0 | 1,171.4 | 3.74× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 5,783.3 | 1,543.0 | 3.75× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,259.5 | 336.0 | 3.75× faster |
| zeros like: dtype=bool | 8 elements | 600.0 | 160.0 | 3.75× faster |
| zeros like: dtype=float | 8 elements | 600.0 | 160.0 | 3.75× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,049.5 | 812.7 | 3.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 2,973.0 | 791.8 | 3.75× faster |
| Arguments: ones dtype | 8 × 3, int64 | 482.8 | 128.5 | 3.76× faster |
| 3D vector addition | pre-existing rows | 239.7 | 63.7 | 3.76× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,250.0 | 1,130.0 | 3.76× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 24,937.5 | 6,625.0 | 3.76× faster |
| zeros like: dtype=bool | 512 elements | 640.0 | 170.0 | 3.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 1,921.5 | 510.2 | 3.77× faster |
| dot | 1,024 elements | 628.3 | 166.8 | 3.77× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 980.0 | 260.0 | 3.77× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,019.2 | 535.5 | 3.77× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,042.0 | 541.5 | 3.77× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 2,949.2 | 781.5 | 3.77× faster |
| Output reuse: maximum | 8 × 3, float64 | 296.3 | 78.5 | 3.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,090.0 | 552.2 | 3.78× faster |
| Output reuse: fmax | 8 × 3, float64 | 299.0 | 79.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 550.4 | 145.3 | 3.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,612.9 | 689.8 | 3.79× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 2,451.0 | 647.0 | 3.79× faster |
| Output reuse: all | 512 × 3, float64 | 4,399.0 | 1,160.2 | 3.79× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 910.0 | 240.0 | 3.79× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 477.0 | 125.8 | 3.79× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 57,766.7 | 15,233.3 | 3.79× faster |
| 2D vector addition | pre-existing rows | 239.7 | 63.2 | 3.79× faster |
| Array protocol: repr | 1,024 int64 elements | 12,254.0 | 3,228.0 | 3.80× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,039.0 | 800.0 | 3.80× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,657.5 | 1,752.5 | 3.80× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,163.0 | 832.0 | 3.80× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,821.1 | 478.9 | 3.80× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 362.5 | 95.3 | 3.80× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 196,123.5 | 51,539.7 | 3.81× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 314,076.3 | 82,514.0 | 3.81× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,095.2 | 812.8 | 3.81× faster |
| vector norm: ord=1, axis=0 | 8 elements | 800.0 | 210.0 | 3.81× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 360.2 | 94.5 | 3.81× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,093.3 | 811.0 | 3.81× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,629.0 | 4,359.5 | 3.81× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 554.3 | 145.3 | 3.81× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,046.8 | 798.5 | 3.82× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 194,775.2 | 50,989.0 | 3.82× faster |
| Output reuse: minimum | 8 × 3, float64 | 299.0 | 78.3 | 3.82× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,742.0 | 979.0 | 3.82× faster |
| Output reuse: multiply | 8 × 3, float64 | 303.0 | 79.3 | 3.82× faster |
| Arguments: diff order axis | 8 × 3, float64 | 1,879.2 | 490.2 | 3.83× faster |
| Contour: add row in-place | 40 × 2, float64 | 485.0 | 126.5 | 3.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 1,971.9 | 514.1 | 3.84× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,690.0 | 440.0 | 3.84× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 360.2 | 93.7 | 3.84× faster |
| eye | 2 × 2 | 592.8 | 154.2 | 3.84× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 488.7 | 127.0 | 3.85× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 2,855.4 | 741.5 | 3.85× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 306,880.0 | 79,680.0 | 3.85× faster |
| Contour: multiply row | 31 × 3, float64 | 511.5 | 132.5 | 3.86× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 849,540.0 | 219,900.0 | 3.86× faster |
| Contour: add row in-place | 36 × 2, float64 | 449.5 | 116.0 | 3.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: argsort descending | 8 × 3, float64 | 927.2 | 239.0 | 3.88× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 54,866.7 | 14,133.3 | 3.88× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 360.9 | 93.0 | 3.88× faster |
| Arguments: searchsorted right | 8 elements | 501.0 | 129.0 | 3.88× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,816.0 | 980.8 | 3.89× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,069.0 | 788.7 | 3.89× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 2,965.0 | 761.0 | 3.90× faster |
| Contour: add row in-place | 47 × 2, float64 | 481.5 | 123.5 | 3.90× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 481.6 | 123.4 | 3.90× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,288.5 | 3,404.5 | 3.90× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,445.0 | 370.0 | 3.91× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 2,981.7 | 763.3 | 3.91× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 18,825.0 | 4,812.5 | 3.91× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 360.9 | 92.2 | 3.92× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 6,941.0 | 1,772.5 | 3.92× faster |
| diff | 3 elements | 963.5 | 246.0 | 3.92× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 14,729.5 | 3,759.5 | 3.92× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,860.0 | 1,240.0 | 3.92× faster |
| flatnonzero | 3 elements | 567.5 | 144.8 | 3.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,455.0 | 370.0 | 3.93× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,044.5 | 773.3 | 3.94× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,816.4 | 460.9 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 900.0 | 3.94× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,062.7 | 522.8 | 3.95× faster |
| unique: return counts | 512 elements | 5,655.0 | 1,430.0 | 3.95× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 488.3 | 123.4 | 3.96× faster |
| Output reuse: prod | 512 × 3, float64 | 3,741.5 | 945.2 | 3.96× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,504.0 | 5,180.0 | 3.96× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,302.8 | 833.8 | 3.96× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 121,792.2 | 30,727.2 | 3.96× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 878,040.2 | 221,520.0 | 3.96× faster |
| Contour: multiply row | 40 × 2, float64 | 517.5 | 130.5 | 3.97× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 196,001.7 | 49,420.2 | 3.97× faster |
| Contour: multiply row | 47 × 2, float64 | 527.5 | 133.0 | 3.97× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 195,387.0 | 49,260.2 | 3.97× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 12,765.6 | 3,217.2 | 3.97× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,884.8 | 726.7 | 3.97× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 1,826.6 | 460.2 | 3.97× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 1,821.1 | 458.6 | 3.97× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,822.7 | 458.6 | 3.97× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,710.0 | 430.0 | 3.98× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,044.8 | 765.5 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 484.8 | 121.9 | 3.98× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,883.3 | 724.5 | 3.98× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 2,885.7 | 725.0 | 3.98× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 12,702.6 | 3,186.7 | 3.99× faster |
| Arguments: ones like shape | 8 × 3, float64 | 616.0 | 154.5 | 3.99× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,819.5 | 456.3 | 3.99× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,010.2 | 503.7 | 3.99× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 9,665.0 | 2,420.0 | 3.99× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 426.8 | 106.8 | 4.00× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 287,580.0 | 71,960.0 | 4.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 1,876.6 | 469.5 | 4.00× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 304,420.0 | 76,140.0 | 4.00× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,209.0 | 802.5 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 56,133.3 | 14,033.3 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,400.0 | 3,100.0 | 4.00× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 1,889.0 | 472.2 | 4.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,760.0 | 440.0 | 4.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,000.0 | 2,500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 414,440.0 | 103,600.0 | 4.00× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 195,620.0 | 48,889.5 | 4.00× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,565.0 | 391.0 | 4.00× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 12,623.3 | 3,153.3 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 483.6 | 120.7 | 4.01× faster |
| Contour: multiply row | 32 × 3, float64 | 539.0 | 134.5 | 4.01× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 121,677.2 | 30,350.7 | 4.01× faster |
| Output reuse: copysign | 8 × 3, float64 | 316.7 | 79.0 | 4.01× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,826.5 | 1,702.5 | 4.01× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,809.3 | 949.5 | 4.01× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,047.5 | 1,756.5 | 4.01× faster |
| Arguments: full like shape | 8 × 3, float64 | 628.0 | 156.5 | 4.01× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 195,622.2 | 48,713.2 | 4.02× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 1,957.8 | 487.5 | 4.02× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,452.0 | 361.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 485.5 | 120.7 | 4.02× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,946.0 | 4,212.5 | 4.02× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 15,228.8 | 3,785.2 | 4.02× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,865.2 | 710.7 | 4.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,500.0 | 3,100.0 | 4.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,050.0 | 1,500.0 | 4.03× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 548.4 | 135.9 | 4.03× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 1,872.3 | 464.1 | 4.03× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,337.0 | 5,035.5 | 4.04× faster |
| identity | 32 × 32 | 1,088.5 | 269.5 | 4.04× faster |
| Contour: add row in-place | 48 × 2, float64 | 501.0 | 124.0 | 4.04× faster |
| Array method: max | 3 elements | 295.8 | 73.2 | 4.04× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,309.0 | 7,250.0 | 4.04× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,859.7 | 707.3 | 4.04× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 401,108.3 | 99,144.0 | 4.05× faster |
| integer operator.greater equal | 3 elements, int64 | 232.1 | 57.4 | 4.05× faster |
| repeat | 1,024 elements | 1,509.2 | 373.0 | 4.05× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,443.8 | 850.5 | 4.05× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,992.2 | 491.8 | 4.05× faster |
| vecdot | 3 elements | 395.0 | 97.5 | 4.05× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 242,515.0 | 59,848.0 | 4.05× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 2,955.4 | 729.2 | 4.05× faster |
| normalize | 1,024 elements | 1,478.4 | 364.8 | 4.05× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,301.8 | 321.1 | 4.05× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 12,841.7 | 3,164.9 | 4.06× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,024.3 | 745.3 | 4.06× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,465.0 | 361.0 | 4.06× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 17,005.5 | 4,189.5 | 4.06× faster |
| Array method: min | 3 elements | 294.9 | 72.6 | 4.06× faster |
| Output reuse: greater | 8 × 3, float64 | 311.8 | 76.7 | 4.06× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 1,878.1 | 462.1 | 4.06× faster |
| Contour: multiply row | 36 × 2, float64 | 522.5 | 128.5 | 4.07× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 479.7 | 118.0 | 4.07× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,790.0 | 440.0 | 4.07× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,025.0 | 497.8 | 4.07× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,862.9 | 457.8 | 4.07× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,166.5 | 1,761.0 | 4.07× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,044.0 | 747.5 | 4.07× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 446.5 | 109.6 | 4.07× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 490.6 | 120.3 | 4.08× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 7,385.7 | 1,809.5 | 4.08× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,000.0 | 2,450.0 | 4.08× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,470.0 | 360.0 | 4.08× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 243,112.5 | 59,527.3 | 4.08× faster |
| Output reuse: fmin | 8 × 3, float64 | 327.8 | 80.3 | 4.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 1,966.0 | 481.2 | 4.09× faster |
| Arguments: isclose atol | 512 × 3, float64 | 8,460.0 | 2,070.0 | 4.09× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 438.1 | 107.2 | 4.09× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 243,254.3 | 59,508.2 | 4.09× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 176,055.7 | 43,066.0 | 4.09× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 446.4 | 109.1 | 4.09× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,113.6 | 271.8 | 4.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,700.0 | 3,100.0 | 4.10× faster |
| Arguments: identity dtype | 8 × 8, int64 | 918.0 | 224.0 | 4.10× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,425.0 | 7,171.5 | 4.10× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 8,495.0 | 2,070.0 | 4.10× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,651,199.8 | 402,160.0 | 4.11× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,053.8 | 743.8 | 4.11× faster |
| 3D vector addition | indexed row, tuple as left operand | 446.2 | 108.5 | 4.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,750.0 | 3,100.0 | 4.11× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 436.4 | 106.1 | 4.11× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 8,360.0 | 2,029.5 | 4.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,300.0 | 2,500.0 | 4.12× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 285,400.0 | 69,260.0 | 4.12× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 7,126.0 | 1,728.5 | 4.12× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 51,537.5 | 12,495.2 | 4.12× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 436.6 | 105.8 | 4.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.13× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 120,992.5 | 29,318.5 | 4.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 1,916.0 | 463.3 | 4.14× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 453.5 | 109.6 | 4.14× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,704.8 | 1,861.9 | 4.14× faster |
| zeros like: dtype=int | 512 elements | 745.0 | 180.0 | 4.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 1,894.5 | 457.4 | 4.14× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 451.7 | 109.0 | 4.14× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,072.3 | 741.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,026.0 | 727.0 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,154.7 | 277.3 | 4.16× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,000.0 | 2,400.0 | 4.17× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,000.0 | 2,400.0 | 4.17× faster |
| 2D vector addition | indexed row, tuple as left operand | 427.8 | 102.6 | 4.17× faster |
| zeros like: dtype=float | 512 elements | 730.0 | 175.0 | 4.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 1,907.0 | 457.0 | 4.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 1,912.5 | 457.8 | 4.18× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,918.0 | 698.2 | 4.18× faster |
| 3D vector addition | indexed row, tuple as right operand | 455.7 | 109.0 | 4.18× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 453.2 | 108.3 | 4.19× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,111.5 | 742.5 | 4.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,510.0 | 360.0 | 4.19× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,271.0 | 303.0 | 4.19× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 442.3 | 105.4 | 4.20× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,435.7 | 46,539.2 | 4.20× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 443.3 | 105.6 | 4.20× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,050.0 | 250.0 | 4.20× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,935.2 | 698.8 | 4.20× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,927.0 | 933.8 | 4.21× faster |
| 2D vector cross product | pre-existing rows | 245.0 | 58.2 | 4.21× faster |
| 2D vector addition | indexed row, tuple as right operand | 446.0 | 106.0 | 4.21× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,210.5 | 287.7 | 4.21× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,604.2 | 46,485.0 | 4.21× faster |
| Contour: multiply row | 48 × 2, float64 | 566.0 | 134.5 | 4.21× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 5,800.7 | 1,378.0 | 4.21× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 196,313.0 | 46,624.7 | 4.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 950.0 | 4.21× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,533.0 | 364.0 | 4.21× faster |
| flatnonzero | 1,024 elements | 2,203.8 | 523.0 | 4.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,691.5 | 46,419.7 | 4.22× faster |
| array equal | 3 elements | 662.0 | 157.0 | 4.22× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,261.2 | 46,305.2 | 4.22× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,473.0 | 349.0 | 4.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,193.4 | 519.5 | 4.22× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,495.0 | 354.0 | 4.22× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,055.5 | 722.8 | 4.23× faster |
| cumsum | 1,024 elements | 3,560.7 | 842.3 | 4.23× faster |
| squared length | 1,024 elements | 662.3 | 156.7 | 4.23× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,808.7 | 46,300.2 | 4.23× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 1,894.7 | 448.0 | 4.23× faster |
| interp.unordered | 3 elements | 482.3 | 114.0 | 4.23× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 311,500.0 | 73,620.0 | 4.23× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 264,420.0 | 62,480.0 | 4.23× faster |
| argsort | 3 elements, non-monotonic | 566.2 | 133.8 | 4.23× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 10,590.0 | 2,500.0 | 4.24× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,505.7 | 46,127.7 | 4.24× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,739,780.0 | 410,080.0 | 4.24× faster |
| Output reuse: greater equal | 8 × 3, float64 | 301.2 | 71.0 | 4.24× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,563.0 | 368.0 | 4.25× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 459.2 | 108.1 | 4.25× faster |
| sum method: out | 8 × 4 × 3, float64 | 850.0 | 200.0 | 4.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,200.0 | 2,400.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,043.7 | 716.0 | 4.25× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,322.7 | 45,944.0 | 4.25× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,120.3 | 2,849.2 | 4.25× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,581.0 | 1,781.0 | 4.26× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 3,512.5 | 825.0 | 4.26× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,405.0 | 330.0 | 4.26× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 239,738.5 | 56,256.5 | 4.26× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 684.8 | 160.5 | 4.27× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 122,006.2 | 28,573.0 | 4.27× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,875.7 | 439.2 | 4.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,250.0 | 2,400.0 | 4.27× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,004.2 | 703.0 | 4.27× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,156.3 | 2,844.5 | 4.27× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 121,557.7 | 28,435.2 | 4.27× faster |
| inner | 1,024 elements | 737.5 | 172.5 | 4.28× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,131.2 | 2,833.6 | 4.28× faster |
| integer true divide | 1,024 elements, int64 | 1,064.1 | 248.5 | 4.28× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,151.8 | 269.0 | 4.28× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 11,998.0 | 2,802.0 | 4.28× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 174,746.1 | 40,755.8 | 4.29× faster |
| Array method: sum | 3 elements | 299.7 | 69.9 | 4.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,300.0 | 2,400.0 | 4.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 1,780.5 | 414.8 | 4.29× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,378.2 | 43,401.8 | 4.29× faster |
| Output reuse: less equal | 8 × 3, float64 | 306.0 | 71.2 | 4.29× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 1,962.9 | 457.0 | 4.29× faster |
| stack | 1,024 elements | 1,414.1 | 329.2 | 4.30× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 122,266.7 | 28,461.0 | 4.30× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 212,860.0 | 49,540.0 | 4.30× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 856,180.0 | 199,260.0 | 4.30× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 882,859.8 | 205,460.0 | 4.30× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 1,958.2 | 455.5 | 4.30× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,575.0 | 366.0 | 4.30× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,567.0 | 364.0 | 4.30× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,546.0 | 359.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 769.5 | 178.5 | 4.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 11,992.6 | 2,780.9 | 4.31× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,877.0 | 667.0 | 4.31× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,566.0 | 363.0 | 4.31× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,368,120.0 | 548,420.0 | 4.32× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 2,827.3 | 654.5 | 4.32× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,279.0 | 759.0 | 4.32× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 24,750.0 | 5,725.0 | 4.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,166.0 | 500.8 | 4.33× faster |
| Arguments: index range | 512 × 3, float64 | 15,555.0 | 3,595.0 | 4.33× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,332,779.8 | 538,840.0 | 4.33× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,442.0 | 333.0 | 4.33× faster |
| matmul | 1,024 elements | 726.0 | 167.6 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 690.6 | 159.4 | 4.33× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,777.3 | 409.8 | 4.34× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,653.5 | 43,031.2 | 4.34× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,701.7 | 43,270.7 | 4.34× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,099.8 | 253.5 | 4.34× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,524.5 | 351.0 | 4.34× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,390.0 | 320.0 | 4.34× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 1,999.2 | 460.2 | 4.34× faster |
| Arguments: allclose atol | 512 × 3, float64 | 9,395.0 | 2,160.0 | 4.35× faster |
| repeat | 3 elements | 481.7 | 110.7 | 4.35× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,610.0 | 370.0 | 4.35× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,225.2 | 43,022.2 | 4.35× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 413,827.5 | 95,089.8 | 4.35× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,379.0 | 43,269.5 | 4.35× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,922.5 | 441.5 | 4.35× faster |
| logical and: int64 / float scalar first | 10,000 elements | 5,858.5 | 1,344.5 | 4.36× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 12,005.1 | 2,755.1 | 4.36× faster |
| identity | 2 × 2 | 871.5 | 200.0 | 4.36× faster |
| Array method: any | 3 elements | 577.8 | 132.5 | 4.36× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 5,681.2 | 1,302.5 | 4.36× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 5,889.0 | 1,350.0 | 4.36× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,892.0 | 6,851.5 | 4.36× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 174,926.8 | 40,090.0 | 4.36× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 1,892.0 | 433.5 | 4.36× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,542.2 | 42,968.0 | 4.36× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 122,469.5 | 28,056.7 | 4.37× faster |
| logical and: int64 / float scalar | 10,000 elements | 5,892.5 | 1,348.2 | 4.37× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,947.8 | 674.0 | 4.37× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,223.2 | 42,796.0 | 4.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,028.1 | 463.3 | 4.38× faster |
| Output reuse: equal | 8 × 3, float64 | 310.0 | 70.8 | 4.38× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 203,800.0 | 46,440.0 | 4.39× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,813,379.8 | 413,060.0 | 4.39× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 352.5 | 80.2 | 4.39× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 940.2 | 214.0 | 4.39× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,963.8 | 674.0 | 4.40× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,010.5 | 684.3 | 4.40× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,585.0 | 360.0 | 4.40× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 85,850.8 | 19,496.0 | 4.40× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,140.0 | 940.0 | 4.40× faster |
| Output reuse: less | 8 × 3, float64 | 313.0 | 71.0 | 4.41× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 122,046.2 | 27,665.7 | 4.41× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 30,151.0 | 6,833.0 | 4.41× faster |
| interp | 3 elements | 465.7 | 105.5 | 4.41× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,572.0 | 356.0 | 4.42× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 44,600.0 | 10,100.0 | 4.42× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 2,991.5 | 677.0 | 4.42× faster |
| indices | 32 × 32 | 1,996.3 | 451.7 | 4.42× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,558.0 | 1,484.0 | 4.42× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,680.0 | 380.0 | 4.42× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 1,919.0 | 434.0 | 4.42× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,117.0 | 478.7 | 4.42× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 686.3 | 155.1 | 4.43× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 9,560.0 | 2,160.0 | 4.43× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,994.2 | 676.5 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: not equal | 8 × 3, float64 | 314.5 | 71.0 | 4.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,862.1 | 420.3 | 4.43× faster |
| Output reuse: left shift | 8 × 3, int64 | 354.5 | 80.0 | 4.43× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,069.2 | 241.3 | 4.43× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,029.3 | 457.8 | 4.43× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 5,830.0 | 1,314.7 | 4.43× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 113,660.0 | 25,620.0 | 4.44× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,489.1 | 2,814.8 | 4.44× faster |
| take | 3 elements | 488.5 | 110.0 | 4.44× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,909.0 | 655.0 | 4.44× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,992.7 | 673.5 | 4.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 359.0 | 80.8 | 4.45× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,515.2 | 2,810.2 | 4.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,200.4 | 943.0 | 4.45× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 5,894.2 | 1,322.0 | 4.46× faster |
| radians | 1,024 elements | 996.8 | 223.5 | 4.46× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,494.7 | 335.1 | 4.46× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 357.3 | 80.0 | 4.47× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,518.0 | 2,800.4 | 4.47× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 2,676.9 | 598.5 | 4.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,913.5 | 651.3 | 4.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,868.0 | 417.2 | 4.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,223.0 | 496.1 | 4.48× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 703.9 | 157.0 | 4.48× faster |
| deg2rad | 1,024 elements | 996.7 | 222.2 | 4.49× faster |
| rad2deg | 1,024 elements | 998.4 | 222.4 | 4.49× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,846.0 | 1,525.0 | 4.49× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 186,349.0 | 41,497.8 | 4.49× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 1,982.7 | 441.5 | 4.49× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,492.0 | 41,743.5 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,285.0 | 730.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| Output reuse: right shift | 8 × 3, int64 | 352.5 | 78.3 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 723.8 | 160.5 | 4.51× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,910.2 | 422.7 | 4.52× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,833.5 | 3,502.0 | 4.52× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,872.7 | 414.1 | 4.52× faster |
| vector norm: ord=2, axis=0 | 8 elements | 950.0 | 210.0 | 4.52× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,180,379.8 | 260,660.0 | 4.53× faster |
| logical and: int64 / int scalar first | 10,000 elements | 5,859.0 | 1,293.5 | 4.53× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,015.5 | 665.3 | 4.53× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,077.0 | 237.5 | 4.53× faster |
| logical and: int64 / int scalar | 10,000 elements | 5,848.7 | 1,289.7 | 4.53× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 27,580.5 | 6,081.3 | 4.54× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,680.0 | 370.0 | 4.54× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 727.3 | 160.2 | 4.54× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,884.8 | 414.8 | 4.54× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 1,871.9 | 411.7 | 4.55× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,183,700.0 | 260,280.0 | 4.55× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 3,525.0 | 775.0 | 4.55× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,353.9 | 517.2 | 4.55× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,940.0 | 3,493.0 | 4.56× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,612.0 | 791.2 | 4.56× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,454.0 | 318.3 | 4.57× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 22,053.8 | 4,827.0 | 4.57× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 1,896.1 | 414.8 | 4.57× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,605.5 | 1,444.5 | 4.57× faster |
| inner | 3 elements | 396.0 | 86.5 | 4.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,909.8 | 416.8 | 4.58× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,907.8 | 416.0 | 4.59× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 191,500.0 | 41,720.0 | 4.59× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 174,362.5 | 37,871.7 | 4.60× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,134.3 | 463.5 | 4.60× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,385.3 | 300.3 | 4.61× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,540.4 | 333.3 | 4.62× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,329.0 | 1,586.0 | 4.62× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 174,991.5 | 37,795.2 | 4.63× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 39,425.8 | 8,512.0 | 4.63× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,372.7 | 511.3 | 4.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 6,965.5 | 1,499.5 | 4.65× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 25,612.5 | 5,512.5 | 4.65× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 6,765.0 | 1,453.0 | 4.66× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,231.0 | 264.0 | 4.66× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,257.5 | 3,484.5 | 4.67× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,867.5 | 400.2 | 4.67× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,763.2 | 592.0 | 4.67× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 39,159.0 | 8,386.5 | 4.67× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,368.0 | 3,505.0 | 4.67× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,927.8 | 626.8 | 4.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 346.4 | 74.1 | 4.67× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 175,939.7 | 37,623.2 | 4.68× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 1,989.0 | 425.0 | 4.68× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 4,775.0 | 1,020.0 | 4.68× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,399.2 | 512.5 | 4.68× faster |
| outer | 1,024 elements | 5,917.0 | 1,263.0 | 4.68× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 1,933.3 | 412.5 | 4.69× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 185,239.8 | 39,517.2 | 4.69× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 185,785.3 | 39,592.3 | 4.69× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 22,236.0 | 4,736.0 | 4.70× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 184,307.8 | 39,232.7 | 4.70× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,786.5 | 39,947.2 | 4.70× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 39,036.5 | 8,300.5 | 4.70× faster |
| Arguments: flip axis | 512 × 3, float64 | 800.0 | 170.0 | 4.71× faster |
| array equiv | 3 elements | 805.3 | 171.0 | 4.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| column stack | 3 elements | 932.5 | 197.8 | 4.72× faster |
| linspace: dtype=int64 | 512 samples | 3,165.0 | 670.0 | 4.72× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 3,309.1 | 700.0 | 4.73× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 17,325.0 | 3,662.5 | 4.73× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,576.9 | 544.6 | 4.73× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,657.2 | 39,645.7 | 4.73× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,353.7 | 39,546.2 | 4.74× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,123.0 | 39,479.7 | 4.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,214.5 | 467.2 | 4.74× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 7,210.5 | 1,518.0 | 4.75× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,292.0 | 39,396.2 | 4.75× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 17,537.5 | 3,687.5 | 4.76× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 26,012.5 | 5,462.5 | 4.76× faster |
| array | 1,024 elements | 16,252.0 | 3,411.9 | 4.76× faster |
| moveaxis | 16 × 64 | 1,283.0 | 269.2 | 4.77× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,100.5 | 39,253.0 | 4.77× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 206,000.0 | 43,200.0 | 4.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,948.8 | 408.6 | 4.77× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,016.5 | 1,261.0 | 4.77× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,972.5 | 623.0 | 4.77× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 17,475.0 | 3,662.5 | 4.77× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 369.1 | 77.3 | 4.77× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 448.8 | 94.0 | 4.77× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 26,137.5 | 5,475.0 | 4.77× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,962.5 | 620.5 | 4.77× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,378.0 | 39,449.2 | 4.78× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 352.7 | 73.8 | 4.78× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,583.1 | 540.0 | 4.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,701.8 | 982.5 | 4.79× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,982.7 | 623.2 | 4.79× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,584.6 | 540.0 | 4.79× faster |
| operator.matmul | 1,024 elements | 732.3 | 152.7 | 4.79× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,786.0 | 998.2 | 4.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,193.0 | 457.0 | 4.80× faster |
| moveaxis | 1 × 3 | 1,272.7 | 265.3 | 4.80× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 826,880.0 | 172,200.0 | 4.80× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,254.0 | 261.0 | 4.80× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 398,799.8 | 83,000.0 | 4.80× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 369.0 | 76.7 | 4.81× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,749.2 | 39,042.2 | 4.81× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,208.0 | 666.0 | 4.82× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,456.1 | 924.6 | 4.82× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 26,087.5 | 5,412.5 | 4.82× faster |
| full like | 3 elements | 459.2 | 95.2 | 4.82× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,508.8 | 935.1 | 4.82× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,630.8 | 544.6 | 4.83× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,341.0 | 277.5 | 4.83× faster |
| meshgrid | two 32-element vectors | 6,138.0 | 1,267.2 | 4.84× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,222.7 | 457.8 | 4.85× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,098.0 | 638.0 | 4.86× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,913.0 | 4,303.5 | 4.86× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,707.0 | 968.4 | 4.86× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 2,050.0 | 420.8 | 4.87× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 114,309.2 | 23,448.2 | 4.87× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 1,794.0 | 368.0 | 4.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 230,240.0 | 47,220.0 | 4.88× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 219,960.0 | 45,040.0 | 4.88× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,700.0 | 961.4 | 4.89× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,303.0 | 266.5 | 4.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,245.7 | 458.6 | 4.90× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,789.0 | 365.2 | 4.90× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,241.8 | 457.4 | 4.90× faster |
| Arguments: index range | 8 × 3, float64 | 992.5 | 202.5 | 4.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,273.0 | 463.7 | 4.90× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,261.0 | 257.0 | 4.91× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,688.5 | 751.5 | 4.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,250.4 | 457.8 | 4.92× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 10,443.5 | 2,124.3 | 4.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,632.4 | 535.2 | 4.92× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 357.8 | 72.7 | 4.92× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,586.0 | 931.6 | 4.92× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 2,621.5 | 532.3 | 4.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,850.0 | 2,000.0 | 4.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,219.8 | 653.7 | 4.93× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 2,766.2 | 561.5 | 4.93× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,628.5 | 330.5 | 4.93× faster |
| full | 3 elements | 369.8 | 75.0 | 4.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,900.0 | 2,000.0 | 4.95× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 29,364.8 | 5,926.0 | 4.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,224.0 | 650.5 | 4.96× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 375.3 | 75.7 | 4.96× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 2,601.5 | 524.6 | 4.96× faster |
| ptp | 3 elements | 1,091.0 | 220.0 | 4.96× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,290.0 | 260.0 | 4.96× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 609.5 | 122.7 | 4.97× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 114,306.7 | 23,007.0 | 4.97× faster |
| 2D vector addition | existing row, tuple as left operand | 367.4 | 73.9 | 4.97× faster |
| Output reuse: radians | 512 × 3, float64 | 1,371.5 | 276.0 | 4.97× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,450.0 | 1,700.0 | 4.97× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,370.8 | 275.8 | 4.97× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,580.0 | 720.0 | 4.97× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,165.0 | 234.0 | 4.98× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,345.0 | 270.0 | 4.98× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,370.0 | 275.0 | 4.98× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 2,676.9 | 536.9 | 4.99× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,761.2 | 353.2 | 4.99× faster |
| 3D vector addition | existing row, tuple as left operand | 383.5 | 76.8 | 4.99× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,271,520.0 | 254,760.0 | 4.99× faster |
| interp.unordered | 1,024 elements | 32,806.8 | 6,571.3 | 4.99× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 25,350.0 | 5,075.0 | 5.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,500.0 | 1,700.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 650.0 | 5.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,000.0 | 1,600.0 | 5.00× faster |
| 3D vector addition | existing row, tuple as right operand | 376.7 | 75.3 | 5.00× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 1,798.0 | 359.5 | 5.00× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 231,080.0 | 46,140.0 | 5.01× faster |
| 2D vector addition | existing row, tuple as right operand | 366.4 | 73.1 | 5.01× faster |
| 2D vector subtraction | existing row, tuple as right operand | 364.7 | 72.7 | 5.01× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,033.0 | 206.0 | 5.01× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 366.8 | 73.1 | 5.01× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,333.6 | 464.1 | 5.03× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,177.0 | 234.0 | 5.03× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,166.7 | 35,016.0 | 5.03× faster |
| floor divide | 1,024 elements | 7,286.7 | 1,448.2 | 5.03× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,582.5 | 910.5 | 5.03× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,306.0 | 34,997.7 | 5.04× faster |
| integer divide | 1,024 elements, int64 | 1,191.1 | 236.4 | 5.04× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,288.5 | 255.5 | 5.04× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 175,155.7 | 34,723.5 | 5.04× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,194.3 | 236.5 | 5.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,100.0 | 2,000.0 | 5.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 382.1 | 75.6 | 5.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 4,775.8 | 945.3 | 5.05× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 179,834.0 | 35,573.0 | 5.06× faster |
| 3D vector subtraction | existing row, tuple as right operand | 381.7 | 75.4 | 5.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 750.0 | 5.07× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,855.0 | 5,685.0 | 5.08× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,096.0 | 34,691.7 | 5.08× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,228.6 | 1,423.8 | 5.08× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 21,228.5 | 4,180.0 | 5.08× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,052.6 | 994.7 | 5.08× faster |
| remainder | 1,024 elements | 7,278.8 | 1,432.3 | 5.08× faster |
| mod | 1,024 elements | 7,276.1 | 1,430.9 | 5.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,328.5 | 457.8 | 5.09× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 179,829.0 | 35,344.8 | 5.09× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,324.0 | 260.0 | 5.09× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,967.5 | 1,564.0 | 5.09× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 180,551.2 | 35,403.0 | 5.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,200.0 | 2,000.0 | 5.10× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 180,918.2 | 35,469.7 | 5.10× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,380.0 | 270.0 | 5.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,700.0 | 1,700.0 | 5.12× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,700.0 | 1,700.0 | 5.12× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 52,300.0 | 10,200.0 | 5.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,345.0 | 652.0 | 5.13× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 21,200.0 | 4,131.0 | 5.13× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 2,724.6 | 530.8 | 5.13× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,857.8 | 361.7 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 12,250.0 | 2,382.0 | 5.14× faster |
| Arguments: flip axis | 8 × 3, float64 | 730.7 | 142.0 | 5.15× faster |
| around | 3 elements | 534.3 | 103.8 | 5.15× faster |
| searchsorted | 3 elements | 444.5 | 86.2 | 5.15× faster |
| Arguments: unique options | 512 elements | 13,195.0 | 2,560.0 | 5.15× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 2,713.8 | 526.2 | 5.16× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 216,240.0 | 41,900.0 | 5.16× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,470.0 | 284.7 | 5.16× faster |
| isneginf | 1,024 elements | 936.5 | 181.0 | 5.17× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,001.0 | 580.0 | 5.17× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,355.5 | 1,227.0 | 5.18× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,651.5 | 1,283.5 | 5.18× faster |
| vstack | 3 elements | 980.0 | 189.0 | 5.19× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 12,243.8 | 2,360.9 | 5.19× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 115,056.3 | 22,148.5 | 5.19× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 192,220.0 | 37,000.0 | 5.20× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 12,269.5 | 2,360.3 | 5.20× faster |
| coplanar: integer points | 10,000 elements | 64,087.0 | 12,328.0 | 5.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,500.0 | 2,400.0 | 5.21× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 24,800.0 | 4,760.0 | 5.21× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,215.2 | 1,000.7 | 5.21× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,344.5 | 641.7 | 5.21× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,535.0 | 870.0 | 5.21× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 2,898.5 | 555.4 | 5.22× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 12,225.4 | 2,341.4 | 5.22× faster |
| degrees | 1,024 elements | 1,167.9 | 223.4 | 5.23× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 12,228.1 | 2,335.5 | 5.24× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 12,292.2 | 2,346.1 | 5.24× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,431.6 | 845.6 | 5.24× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,829.0 | 1,302.0 | 5.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,600.0 | 2,400.0 | 5.25× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 191,479.8 | 36,420.0 | 5.26× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 7,319.0 | 1,390.5 | 5.26× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,250.0 | 237.0 | 5.27× faster |
| round | 3 elements | 465.9 | 88.3 | 5.27× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,960.5 | 371.2 | 5.28× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 12,212.9 | 2,311.3 | 5.28× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 190,900.0 | 36,120.0 | 5.29× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,248.0 | 236.0 | 5.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,700.0 | 2,400.0 | 5.29× faster |
| Output reuse: floor divide | 512 × 3, float64 | 10,903.8 | 2,060.5 | 5.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,355.3 | 631.5 | 5.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 12,516.8 | 2,354.3 | 5.32× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 12,527.0 | 2,351.6 | 5.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,800.0 | 2,400.0 | 5.33× faster |
| unique: return index, return counts, return inverse | 512 elements | 13,420.0 | 2,510.0 | 5.35× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 113,794.0 | 21,272.5 | 5.35× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 192,320.0 | 35,940.0 | 5.35× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,772.8 | 704.8 | 5.35× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 12,516.0 | 2,337.9 | 5.35× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 115,125.8 | 21,488.5 | 5.36× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 114,344.5 | 21,312.2 | 5.37× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 29,175.0 | 5,437.5 | 5.37× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,510.5 | 840.4 | 5.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 10,950.3 | 2,038.2 | 5.37× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 4,703.5 | 875.4 | 5.37× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 6,909.5 | 1,285.7 | 5.37× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,392.0 | 259.0 | 5.37× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 115,535.0 | 21,490.7 | 5.38× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 113,324.2 | 21,037.2 | 5.39× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 114,278.0 | 21,213.7 | 5.39× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,277.0 | 237.0 | 5.39× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,690.0 | 870.0 | 5.39× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,405.0 | 260.0 | 5.40× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,570.2 | 845.6 | 5.40× faster |
| Contour: bound column add | 40 × 2, float64 | 287.5 | 53.0 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,124.7 | 32,435.5 | 5.43× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 4,659.6 | 857.9 | 5.43× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,866.7 | 343.3 | 5.44× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,689.5 | 861.4 | 5.44× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 18,450.0 | 3,387.5 | 5.45× faster |
| mean: empty rows | 576 elements | 3,265.2 | 599.3 | 5.45× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 175,886.2 | 32,224.7 | 5.46× faster |
| Output reuse: clip | 8 × 3, float64 | 1,035.7 | 189.7 | 5.46× faster |
| argwhere | 1,024 elements | 2,659.6 | 486.5 | 5.47× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 177,092.7 | 32,372.7 | 5.47× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 830,631.5 | 151,782.7 | 5.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,440.0 | 32,228.7 | 5.47× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,637.2 | 32,252.7 | 5.48× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 175,595.5 | 32,061.2 | 5.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,417.5 | 622.7 | 5.49× faster |
| 3D vector subtraction | existing row, tuple as left operand | 420.9 | 76.6 | 5.49× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,326.0 | 241.0 | 5.50× faster |
| 2D vector subtraction | existing row, tuple as left operand | 406.3 | 73.8 | 5.51× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 175,988.5 | 31,905.3 | 5.52× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,559.5 | 644.5 | 5.52× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 17,412.5 | 3,150.0 | 5.53× faster |
| Arguments: interp period | 512 elements | 9,290.0 | 1,680.0 | 5.53× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,751.0 | 678.0 | 5.53× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 1,684.8 | 303.9 | 5.54× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,341.0 | 31,809.0 | 5.54× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,100.0 | 1,100.0 | 5.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,495.2 | 1,347.6 | 5.56× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,327.0 | 238.0 | 5.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 17,437.5 | 3,125.0 | 5.58× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 1,667.2 | 298.5 | 5.59× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,618,999.8 | 468,780.0 | 5.59× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,607.0 | 824.6 | 5.59× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,252.0 | 224.0 | 5.59× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,020.0 | 540.0 | 5.59× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 6,719.0 | 1,200.0 | 5.60× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,405,179.8 | 429,280.0 | 5.60× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,451.5 | 2,750.5 | 5.62× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 6,719.0 | 1,195.2 | 5.62× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 6,723.8 | 1,195.2 | 5.63× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,232.2 | 219.0 | 5.63× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,610,620.0 | 463,860.0 | 5.63× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,409,199.8 | 427,540.0 | 5.64× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 1,100.0 | 5.64× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 202,600.0 | 35,920.0 | 5.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,900.0 | 1,400.0 | 5.64× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 203,260.0 | 36,000.0 | 5.65× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,207,859.8 | 213,500.0 | 5.66× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,514.0 | 267.5 | 5.66× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 50,633.0 | 8,933.3 | 5.67× faster |
| integer operator.matmul | 3 elements, int64 | 378.9 | 66.8 | 5.67× faster |
| Array method: any | 1,024 elements | 748.8 | 132.0 | 5.67× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,358.0 | 239.0 | 5.68× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 53,566.7 | 9,400.0 | 5.70× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,370.0 | 240.0 | 5.71× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,583.5 | 627.5 | 5.71× faster |
| linspace: dtype=bool | 512 samples | 2,800.0 | 490.0 | 5.71× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 203,040.0 | 35,460.0 | 5.73× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 6,847.6 | 1,195.2 | 5.73× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 10,459.3 | 1,825.5 | 5.73× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,794.7 | 836.8 | 5.73× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,359.0 | 237.0 | 5.73× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 1,837.5 | 319.7 | 5.75× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,050.0 | 1,400.0 | 5.75× faster |
| cross | 1,024 × 3 | 12,708.0 | 2,209.7 | 5.75× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,198,080.0 | 207,900.0 | 5.76× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 40,653.0 | 7,047.0 | 5.77× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 393,960.0 | 68,260.0 | 5.77× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,318.0 | 748.0 | 5.77× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 271,064.0 | 46,833.7 | 5.79× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 40,646.0 | 7,021.5 | 5.79× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,333.5 | 748.5 | 5.79× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 51,666.7 | 8,900.0 | 5.81× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 18,150.0 | 3,125.0 | 5.81× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,617.2 | 794.7 | 5.81× faster |
| unique: return index | 8 elements | 2,270.0 | 390.0 | 5.82× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 5,384.0 | 924.5 | 5.82× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 112,368.5 | 19,251.0 | 5.84× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,107.0 | 702.5 | 5.85× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,200.0 | 1,400.0 | 5.86× faster |
| tile | 1,024 elements | 1,654.7 | 281.8 | 5.87× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 203,720.0 | 34,680.0 | 5.87× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,868.4 | 828.1 | 5.88× faster |
| all | 1,024 elements | 1,004.8 | 170.9 | 5.88× faster |
| linalg.norm | 1,024 elements | 898.4 | 152.5 | 5.89× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 170,364.7 | 28,916.8 | 5.89× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 4,829.8 | 819.3 | 5.90× faster |
| outer | 3 elements | 839.0 | 142.2 | 5.90× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,303,059.8 | 220,640.0 | 5.91× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 53,433.3 | 9,033.3 | 5.92× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 43,386.0 | 7,332.0 | 5.92× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,300.0 | 1,400.0 | 5.93× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,300.0 | 1,400.0 | 5.93× faster |
| Arguments: split axis | 512 × 3, float64 | 2,880.0 | 485.0 | 5.94× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 4,822.5 | 811.5 | 5.94× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 171,010.5 | 28,774.3 | 5.94× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 112,078.5 | 18,835.8 | 5.95× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 169,971.0 | 28,524.0 | 5.96× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 21,570.5 | 3,616.0 | 5.97× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,003.0 | 168.0 | 5.97× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,714.5 | 622.0 | 5.97× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,445.2 | 242.0 | 5.97× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 171,166.2 | 28,659.0 | 5.97× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,302,640.0 | 218,020.0 | 5.97× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,649.1 | 777.2 | 5.98× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 3,895.0 | 650.0 | 5.99× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,185.0 | 2,200.0 | 5.99× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 53,566.7 | 8,933.3 | 6.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,600.0 | 1,100.0 | 6.00× faster |
| integer divide | 3 elements, int64 | 450.8 | 75.1 | 6.00× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 18,787.5 | 3,125.0 | 6.01× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 28,620.0 | 4,760.0 | 6.01× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 159,261.0 | 26,458.0 | 6.02× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 26,237.5 | 4,350.0 | 6.03× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,510.0 | 250.0 | 6.04× faster |
| Arguments: std correction | 512 × 3, float64 | 13,350.0 | 2,210.0 | 6.04× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,733.3 | 782.5 | 6.05× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,766.7 | 786.0 | 6.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,100.0 | 1,500.0 | 6.07× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,480.0 | 2,220.0 | 6.07× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 21,684.5 | 3,569.0 | 6.08× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 200,480.0 | 32,980.0 | 6.08× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 84,340.0 | 13,860.0 | 6.09× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 200,960.0 | 32,980.0 | 6.09× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,280.0 | 210.0 | 6.10× faster |
| isclose | 1,024 elements | 8,500.0 | 1,393.7 | 6.10× faster |
| Output reuse: sum | 512 × 3, float64 | 4,587.0 | 751.7 | 6.10× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 43,418.0 | 7,113.0 | 6.10× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,791.2 | 784.2 | 6.11× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,624.6 | 756.1 | 6.12× faster |
| integer true divide | 3 elements, int64 | 438.1 | 71.6 | 6.12× faster |
| matmul | 3 elements | 372.8 | 60.8 | 6.13× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,200.0 | 1,500.0 | 6.13× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,200.0 | 1,500.0 | 6.13× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,214.3 | 1,176.2 | 6.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,000.0 | 1,300.0 | 6.15× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,778.9 | 775.4 | 6.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,360.5 | 220.7 | 6.16× faster |
| Output reuse: std | 512 × 3, float64 | 13,854.5 | 2,246.0 | 6.17× faster |
| Arguments: var correction | 512 × 3, float64 | 12,795.0 | 2,070.0 | 6.18× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,800.0 | 1,100.0 | 6.18× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 54,000.0 | 8,733.3 | 6.18× faster |
| allclose | 1,024 elements | 9,444.5 | 1,527.0 | 6.19× faster |
| random.randint | 1,024 elements | 7,545.2 | 1,219.2 | 6.19× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,747.4 | 766.7 | 6.19× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 465,660.0 | 75,160.0 | 6.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,376.2 | 221.9 | 6.20× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,198.0 | 354.0 | 6.21× faster |
| Output reuse: mean | 512 × 3, float64 | 5,564.5 | 895.8 | 6.21× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 7,428.6 | 1,195.2 | 6.22× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,142.1 | 826.3 | 6.22× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 17,037.5 | 2,737.5 | 6.22× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 17,037.5 | 2,737.5 | 6.22× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,045.0 | 2,095.0 | 6.23× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,810.0 | 611.0 | 6.24× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 29,175.0 | 4,675.0 | 6.24× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,250.0 | 360.0 | 6.25× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,286.5 | 205.8 | 6.25× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 17,125.0 | 2,737.5 | 6.26× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 17,050.0 | 2,725.0 | 6.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,400.0 | 1,500.0 | 6.27× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 1,902.3 | 303.5 | 6.27× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,930.0 | 2,060.0 | 6.28× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,780.0 | 598.0 | 6.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,500.0 | 1,500.0 | 6.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,500.0 | 1,500.0 | 6.33× faster |
| Output reuse: var | 512 × 3, float64 | 13,302.5 | 2,100.3 | 6.33× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 869.3 | 137.0 | 6.34× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 4,190.0 | 660.0 | 6.35× faster |
| ones like | 3 elements | 559.3 | 88.0 | 6.36× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 7,557.1 | 1,185.7 | 6.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,100.0 | 800.0 | 6.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 934.0 | 146.5 | 6.38× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,327.0 | 208.0 | 6.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,300.0 | 1,300.0 | 6.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,869.3 | 605.8 | 6.39× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 50,100.0 | 7,833.3 | 6.40× faster |
| linspace: dtype=int64 | 8 samples | 2,565.0 | 400.0 | 6.41× faster |
| linspace: subnormal scalar endpoints | 512 samples | 2,950.0 | 460.0 | 6.41× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 353.2 | 55.0 | 6.42× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,693.0 | 730.0 | 6.43× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 352.3 | 54.8 | 6.43× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,061.5 | 164.8 | 6.44× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 5,581.5 | 865.0 | 6.45× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 5,683.5 | 880.0 | 6.46× faster |
| Output reuse: stack | 512 × 3, float64 | 4,237.5 | 656.0 | 6.46× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 50,200.0 | 7,766.7 | 6.46× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 50,066.7 | 7,733.3 | 6.47× faster |
| Arguments: array split axis | 512 × 3, float64 | 2,655.0 | 410.0 | 6.48× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 50,100.0 | 7,733.3 | 6.48× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 5,796.0 | 894.5 | 6.48× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,100.0 | 1,400.0 | 6.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 800.0 | 6.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,200.0 | 800.0 | 6.50× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,771.4 | 1,195.2 | 6.50× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,417.7 | 218.0 | 6.50× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 5,920.0 | 910.0 | 6.51× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 942.0 | 144.7 | 6.51× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,666.7 | 8,700.0 | 6.51× faster |
| operator.matmul | 3 elements | 372.8 | 57.0 | 6.54× faster |
| isposinf | 1,024 elements | 1,182.3 | 180.7 | 6.54× faster |
| broadcast shapes | 3 elements | 705.0 | 107.7 | 6.54× faster |
| Output reuse: stack | 8 × 3, float64 | 1,174.3 | 179.3 | 6.55× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,037.5 | 158.2 | 6.56× faster |
| logical and: int64 / float scalar | 576 elements | 873.8 | 133.2 | 6.56× faster |
| hstack | 3 elements | 701.6 | 106.7 | 6.57× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 8,036.0 | 1,222.0 | 6.58× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,250.0 | 190.0 | 6.58× faster |
| logical and: int64 / float scalar first | 576 elements | 864.2 | 131.0 | 6.60× faster |
| zeros like | 1,024 elements | 692.4 | 104.6 | 6.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,300.0 | 800.0 | 6.63× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,015.2 | 153.1 | 6.63× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,052.5 | 611.0 | 6.63× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 23,223.5 | 3,497.0 | 6.64× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 107,756.5 | 16,225.3 | 6.64× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,112.1 | 318.0 | 6.64× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 23,499.5 | 3,525.5 | 6.67× faster |
| nanmin | 1,024 elements, finite/NaN | 1,554.7 | 233.3 | 6.67× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,473.5 | 220.5 | 6.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,350.0 | 800.0 | 6.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,000.4 | 298.8 | 6.69× faster |
| ones | 3 elements | 426.8 | 63.7 | 6.70× faster |
| Array method: mean | 1,024 elements | 1,253.2 | 187.0 | 6.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,400.0 | 1,400.0 | 6.71× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,716.0 | 700.5 | 6.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 980.5 | 145.3 | 6.75× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 1,948.5 | 288.3 | 6.76× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 25,025.3 | 3,688.5 | 6.78× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,355.0 | 1,230.0 | 6.79× faster |
| linspace: dtype=bool | 8 samples | 2,380.0 | 350.0 | 6.80× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,046.9 | 153.9 | 6.80× faster |
| broadcast shapes | 1,024 elements | 731.3 | 107.5 | 6.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,450.0 | 800.0 | 6.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,450.0 | 800.0 | 6.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,450.0 | 800.0 | 6.81× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,428.8 | 501.5 | 6.84× faster |
| Arguments: split axis | 8 × 3, float64 | 2,780.5 | 406.5 | 6.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 800.0 | 6.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 800.0 | 6.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,540.3 | 222.7 | 6.91× faster |
| broadcast to | 3 elements | 1,223.8 | 176.8 | 6.92× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 105,751.7 | 15,263.7 | 6.93× faster |
| sum | 1,024 elements | 861.0 | 124.1 | 6.94× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 746.0 | 107.3 | 6.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,210.0 | 1,180.0 | 6.96× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,297.0 | 617.5 | 6.96× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,810.0 | 260.0 | 6.96× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,220.0 | 1,180.0 | 6.97× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,174.0 | 599.0 | 6.97× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 105,075.0 | 15,073.7 | 6.97× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,023.4 | 146.5 | 6.99× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 800.0 | 7.00× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,235.7 | 462.0 | 7.00× faster |
| Arguments: tile reps | 8 × 3, float64 | 1,629.0 | 232.5 | 7.01× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,525.0 | 360.0 | 7.01× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 3,385.7 | 481.0 | 7.04× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 781.8 | 111.0 | 7.04× faster |
| argmax | 3 elements | 527.0 | 74.8 | 7.05× faster |
| linspace: endpoint=False | 512 samples | 2,260.0 | 320.0 | 7.06× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,019.5 | 569.0 | 7.06× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,002.7 | 141.8 | 7.07× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 1,910.0 | 270.0 | 7.07× faster |
| integer operator.true divide | 3 elements, int64 | 465.4 | 65.7 | 7.09× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,193.2 | 450.5 | 7.09× faster |
| logical and: int64 / int scalar | 576 elements | 925.0 | 130.3 | 7.10× faster |
| expand dims | 1,024 elements | 822.0 | 115.5 | 7.12× faster |
| linspace: retstep=True | 512 samples | 2,420.0 | 340.0 | 7.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,700.0 | 800.0 | 7.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,700.0 | 800.0 | 7.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,700.0 | 800.0 | 7.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,700.0 | 800.0 | 7.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,700.0 | 800.0 | 7.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,700.0 | 800.0 | 7.13× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,704.2 | 517.5 | 7.16× faster |
| 2D vector absolute value | pre-existing rows | 477.1 | 66.5 | 7.18× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 237,220.0 | 33,040.0 | 7.18× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 1,872.7 | 259.8 | 7.21× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,619.7 | 501.7 | 7.21× faster |
| logical and: int64 / int scalar first | 576 elements | 942.0 | 130.5 | 7.22× faster |
| broadcast to | 1,024 elements | 1,252.5 | 173.5 | 7.22× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,294.3 | 456.2 | 7.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,800.0 | 800.0 | 7.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,800.0 | 800.0 | 7.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 800.0 | 7.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,800.0 | 800.0 | 7.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,800.0 | 800.0 | 7.25× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,673.5 | 506.2 | 7.26× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,492.7 | 205.5 | 7.26× faster |
| meshgrid | two 3-element vectors | 5,528.0 | 759.5 | 7.28× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 700.0 | 7.29× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,232.0 | 579.0 | 7.31× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 3,376.2 | 461.9 | 7.31× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,868.0 | 392.2 | 7.31× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 9,410.0 | 1,282.5 | 7.34× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,113.3 | 151.6 | 7.35× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,027.3 | 139.8 | 7.35× faster |
| Output reuse: isneginf | 8 × 3, float64 | 623.3 | 84.7 | 7.35× faster |
| clip | 3 elements | 1,055.8 | 143.5 | 7.36× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,416.3 | 328.3 | 7.36× faster |
| Output reuse: all | 8 × 3, float64 | 875.0 | 118.7 | 7.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,900.0 | 800.0 | 7.37× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 1,877.3 | 254.3 | 7.38× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,253.5 | 440.5 | 7.39× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,319.9 | 3,290.0 | 7.39× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 116,046.5 | 15,682.0 | 7.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 942.6 | 127.3 | 7.40× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,087.9 | 146.9 | 7.41× faster |
| cumsum | 3 elements | 736.5 | 99.2 | 7.42× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,333.2 | 179.5 | 7.43× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,550.0 | 3,300.0 | 7.44× faster |
| dot | 3 elements | 280.4 | 37.6 | 7.45× faster |
| Array method: all | 3 elements | 497.7 | 66.7 | 7.46× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,346.7 | 448.3 | 7.47× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,830.0 | 245.0 | 7.47× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,465.7 | 196.0 | 7.48× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 105,804.7 | 14,141.5 | 7.48× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,388.0 | 185.5 | 7.48× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,580.0 | 3,280.0 | 7.49× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,000.0 | 800.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,000.0 | 800.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,000.0 | 800.0 | 7.50× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,615.0 | 3,270.0 | 7.53× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 237,520.0 | 31,540.0 | 7.53× faster |
| argmin | 3 elements | 521.0 | 69.0 | 7.55× faster |
| linspace: endpoint=False | 8 samples | 1,890.0 | 250.0 | 7.56× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,554.0 | 205.5 | 7.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,050.0 | 800.0 | 7.56× faster |
| diagflat | 32 elements | 2,242.0 | 295.7 | 7.58× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 105,764.7 | 13,944.0 | 7.58× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 105,735.2 | 13,926.2 | 7.59× faster |
| 3D vector dot product | pre-existing rows | 283.5 | 37.3 | 7.60× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,392.7 | 183.0 | 7.61× faster |
| 2D vector dot product | pre-existing rows | 281.8 | 37.0 | 7.62× faster |
| split | 1,024 elements | 3,447.5 | 452.3 | 7.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,100.0 | 800.0 | 7.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,100.0 | 800.0 | 7.63× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 104,629.0 | 13,690.2 | 7.64× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,359.0 | 439.5 | 7.64× faster |
| array split | 1,024 elements | 3,214.0 | 419.7 | 7.66× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 106,027.7 | 13,845.7 | 7.66× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,290.0 | 3,300.0 | 7.66× faster |
| Array method: mean | 3 elements | 1,057.8 | 138.0 | 7.66× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 105,820.2 | 13,782.0 | 7.68× faster |
| Arguments: size axis | 512 × 3, float64 | 1,075.0 | 140.0 | 7.68× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 227,759.8 | 29,640.0 | 7.68× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,468.0 | 450.5 | 7.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 700.0 | 7.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 997.7 | 129.3 | 7.72× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,290.0 | 555.0 | 7.73× faster |
| isneginf | 3 elements | 640.0 | 82.7 | 7.73× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,351.7 | 690.8 | 7.75× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,315.0 | 3,650.0 | 7.76× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 5,120.0 | 660.0 | 7.76× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,495.0 | 3,285.0 | 7.76× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,583.1 | 332.3 | 7.77× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,635.0 | 3,280.0 | 7.82× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 232,460.0 | 29,700.0 | 7.83× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,825.0 | 488.5 | 7.83× faster |
| Output reuse: logical and | 8 × 3, float64 | 730.8 | 93.3 | 7.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 700.0 | 7.86× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,740.0 | 3,650.0 | 7.87× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,583.1 | 327.7 | 7.88× faster |
| linspace: retstep=True | 8 samples | 2,050.0 | 260.0 | 7.88× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,427.3 | 434.3 | 7.89× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,568.7 | 198.8 | 7.89× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,121.0 | 141.5 | 7.92× faster |
| fabs | 1,024 elements | 1,804.3 | 227.3 | 7.94× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,235.0 | 3,300.0 | 7.95× faster |
| linspace: dtype=float64 | 512 samples | 2,590.0 | 325.0 | 7.97× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,472.7 | 435.8 | 7.97× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,557.5 | 817.2 | 8.02× faster |
| random.uniform | 3 elements | 932.3 | 116.0 | 8.04× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,090.0 | 260.0 | 8.04× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,130.0 | 3,250.0 | 8.04× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,693.2 | 455.5 | 8.11× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,285.0 | 3,240.0 | 8.11× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,280.0 | 157.3 | 8.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,700.0 | 700.0 | 8.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,700.0 | 700.0 | 8.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,700.0 | 700.0 | 8.14× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,200.0 | 270.0 | 8.15× faster |
| Arguments: array split axis | 8 × 3, float64 | 2,771.3 | 339.3 | 8.17× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,690.5 | 449.0 | 8.22× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,295.0 | 157.2 | 8.24× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,409.3 | 656.2 | 8.24× faster |
| 2D vector squared length | pre-existing rows | 317.5 | 38.5 | 8.24× faster |
| mean method: out | 8 × 4 × 3, float64 | 1,820.0 | 220.0 | 8.27× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 995.5 | 120.2 | 8.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,800.0 | 700.0 | 8.29× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,075.0 | 250.0 | 8.30× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,414.3 | 651.8 | 8.31× faster |
| diagflat | 3 elements | 1,933.5 | 231.7 | 8.34× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 31,591.5 | 3,779.0 | 8.36× faster |
| array split | 3 elements | 2,644.5 | 315.5 | 8.38× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,684.5 | 439.0 | 8.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,900.0 | 700.0 | 8.43× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 10,570.0 | 1,250.0 | 8.46× faster |
| squared length | 3 elements | 322.3 | 38.0 | 8.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 750.0 | 8.53× faster |
| Output reuse: prod | 8 × 3, float64 | 903.0 | 105.8 | 8.54× faster |
| split | 3 elements | 2,829.8 | 331.0 | 8.55× faster |
| Output reuse: logical xor | 8 × 3, float64 | 695.5 | 81.3 | 8.56× faster |
| Output reuse: any | 8 × 3, float64 | 952.5 | 111.0 | 8.58× faster |
| indices | 2 × 2 | 1,353.7 | 157.8 | 8.58× faster |
| determinant | 3 × 3 | 1,079.7 | 125.8 | 8.59× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,919.3 | 456.0 | 8.59× faster |
| 3D vector squared length | pre-existing rows | 317.6 | 36.9 | 8.60× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,371.5 | 159.5 | 8.60× faster |
| roll | 1,024 elements | 3,110.8 | 361.2 | 8.61× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 61,190.0 | 7,078.5 | 8.64× faster |
| linspace | 1,024 elements | 2,560.6 | 295.7 | 8.66× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,375.0 | 158.8 | 8.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,852,360.0 | 211,920.0 | 8.74× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,036.8 | 461.5 | 8.75× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,400.0 | 616.7 | 8.76× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 9,257.1 | 1,057.1 | 8.76× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,758,059.8 | 428,320.0 | 8.77× faster |
| expand dims | 3 elements | 855.0 | 97.2 | 8.79× faster |
| linspace: dtype=float64 | 8 samples | 2,210.0 | 250.0 | 8.84× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,300.0 | 260.0 | 8.85× faster |
| Output reuse: sum | 8 × 3, float64 | 941.3 | 106.3 | 8.86× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,015.5 | 451.8 | 8.89× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,581.5 | 176.7 | 8.95× faster |
| Output reuse: amin | 8 × 3, float64 | 999.7 | 111.5 | 8.97× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 959.8 | 107.0 | 8.97× faster |
| zeros like | 3 elements | 507.4 | 56.3 | 9.02× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,597.5 | 175.5 | 9.10× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,256.2 | 138.0 | 9.10× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,348.3 | 688.5 | 9.22× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 1,675.0 | 181.5 | 9.23× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,980.0 | 3,140.0 | 9.23× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,585.0 | 3,080.0 | 9.28× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,862.8 | 627.7 | 9.34× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,352.5 | 144.5 | 9.36× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,216.5 | 129.3 | 9.41× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 23,633.3 | 2,500.0 | 9.45× faster |
| prod | 3 elements | 710.8 | 75.0 | 9.48× faster |
| stack | 3 elements | 1,103.2 | 116.3 | 9.48× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,571.5 | 271.0 | 9.49× faster |
| cumprod | 3 elements | 654.7 | 68.9 | 9.50× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,090.0 | 220.0 | 9.50× faster |
| Output reuse: amax | 8 × 3, float64 | 924.8 | 97.3 | 9.51× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,585.0 | 2,685.0 | 9.53× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 3,778.2 | 390.2 | 9.68× faster |
| Output reuse: logical or | 8 × 3, float64 | 748.2 | 77.2 | 9.69× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 5,434.5 | 561.0 | 9.69× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 10,000.0 | 1,028.6 | 9.72× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 23,466.7 | 2,400.0 | 9.78× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 5,217.5 | 532.0 | 9.81× faster |
| Arguments: interp period | 8 elements | 4,754.5 | 483.0 | 9.84× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,065.2 | 509.0 | 9.95× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,085.0 | 2,510.0 | 9.99× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,081.5 | 3,696.0 | 10.03× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 79,268.0 | 7,898.5 | 10.04× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 25,840.0 | 2,560.0 | 10.09× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 71,943.0 | 7,118.5 | 10.11× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,163,380.0 | 213,320.0 | 10.14× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,018.3 | 493.0 | 10.18× faster |
| Output reuse: cumprod | 8 × 3, float64 | 892.2 | 87.5 | 10.20× faster |
| isposinf | 3 elements | 827.0 | 81.0 | 10.21× faster |
| mean | 1,024 elements | 1,449.5 | 141.2 | 10.26× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 2,575.0 | 250.0 | 10.30× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,585.0 | 250.0 | 10.34× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,055.0 | 2,510.0 | 10.38× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 101,050.2 | 9,726.5 | 10.39× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,408,279.8 | 423,840.0 | 10.40× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 208,180.0 | 20,000.0 | 10.41× faster |
| amax | 3 elements | 673.7 | 64.7 | 10.42× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 3,947.8 | 375.5 | 10.51× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 211,320.0 | 20,000.0 | 10.57× faster |
| Arguments: unique equal nan | 8 elements | 3,846.3 | 362.5 | 10.61× faster |
| Output reuse: cumsum | 8 × 3, float64 | 927.0 | 87.3 | 10.62× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 101,914.5 | 9,551.7 | 10.67× faster |
| amin | 3 elements | 685.7 | 64.0 | 10.71× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,088.8 | 474.7 | 10.72× faster |
| tile | 3 elements | 1,314.2 | 122.5 | 10.73× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 6,030.0 | 560.0 | 10.77× faster |
| interp.periodic | 3 elements | 4,507.0 | 418.2 | 10.78× faster |
| Output reuse: isposinf | 8 × 3, float64 | 773.5 | 71.8 | 10.78× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 188,958.8 | 17,451.2 | 10.83× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,839.8 | 446.7 | 10.83× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 190,097.0 | 17,521.0 | 10.85× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,142.8 | 197.0 | 10.88× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,390.0 | 2,880.0 | 10.90× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 188,561.7 | 17,279.8 | 10.91× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 996.3 | 91.3 | 10.92× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 190,565.5 | 17,416.0 | 10.94× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 23,890.0 | 2,175.0 | 10.98× faster |
| roll | 3 elements | 2,750.8 | 249.3 | 11.04× faster |
| any | 3 elements | 908.8 | 81.2 | 11.18× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 196,368.8 | 17,453.5 | 11.25× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 14,075.0 | 1,250.0 | 11.26× faster |
| Output reuse: ptp | 512 × 3, float64 | 14,237.3 | 1,257.5 | 11.32× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,757.0 | 154.9 | 11.34× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 196,447.0 | 17,319.0 | 11.34× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 24,545.0 | 2,160.0 | 11.36× faster |
| squared distance | 3 elements | 519.0 | 45.5 | 11.40× faster |
| Arguments: size axis | 8 × 3, float64 | 1,102.3 | 96.5 | 11.42× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 5,961.0 | 521.5 | 11.43× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,250.0 | 2,110.0 | 11.49× faster |
| sum | 3 elements | 702.3 | 61.0 | 11.51× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,050.0 | 2,690.0 | 11.54× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 73,900.0 | 6,400.0 | 11.55× faster |
| 3D vector squared distance | pre-existing rows | 522.3 | 45.2 | 11.55× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 339,158.5 | 29,354.7 | 11.55× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 73,600.0 | 6,366.7 | 11.56× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 338,664.5 | 29,248.7 | 11.58× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 14,180.0 | 1,220.0 | 11.62× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,585.0 | 2,115.0 | 11.62× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,276.3 | 452.7 | 11.65× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 6,719.0 | 571.4 | 11.76× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,658.3 | 1,243.0 | 11.79× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 344,396.0 | 29,145.3 | 11.82× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 207,834.0 | 17,535.5 | 11.85× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 345,024.8 | 29,024.3 | 11.89× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 7,740.0 | 650.0 | 11.91× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 208,980.5 | 17,458.3 | 11.97× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 209,121.5 | 17,449.2 | 11.98× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 5,751.5 | 479.5 | 11.99× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 209,778.8 | 17,441.0 | 12.03× faster |
| linalg.norm | 3 elements | 566.7 | 47.0 | 12.05× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 217,906.3 | 17,890.2 | 12.18× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,873.5 | 646.3 | 12.18× faster |
| nanmin | 3 elements, finite/NaN | 1,428.8 | 117.3 | 12.19× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,886.7 | 154.8 | 12.19× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,879.7 | 646.0 | 12.20× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 5,073.8 | 414.1 | 12.25× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,307.8 | 106.2 | 12.31× faster |
| nanmax | 3 elements, finite/NaN | 1,418.8 | 114.8 | 12.36× faster |
| 3D vector length (norm) | pre-existing rows | 573.6 | 46.3 | 12.38× faster |
| argwhere | 3 elements | 1,149.1 | 92.6 | 12.40× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,441.0 | 437.0 | 12.45× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 218,030.0 | 17,495.3 | 12.46× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 6,900.0 | 552.4 | 12.49× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 222,722.7 | 17,749.2 | 12.55× faster |
| 2D vector length (norm) | pre-existing rows | 564.1 | 44.8 | 12.58× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 241,380.0 | 19,020.0 | 12.69× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 246,052.8 | 19,377.8 | 12.70× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 223,755.0 | 17,606.7 | 12.71× faster |
| 3D vector distance | pre-existing rows | 832.8 | 65.3 | 12.75× faster |
| unique: return counts | 8 elements | 3,825.0 | 300.0 | 12.75× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 226,471.5 | 17,651.2 | 12.83× faster |
| sum | 16,384 values, packed bool | 6,564.3 | 511.0 | 12.85× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 369,940.0 | 28,796.7 | 12.85× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 224,882.8 | 17,482.0 | 12.86× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 373,414.0 | 28,805.0 | 12.96× faster |
| random.randint | 3 elements | 1,971.7 | 151.8 | 12.99× faster |
| linspace: subnormal scalar endpoints | 8 samples | 2,470.0 | 190.0 | 13.00× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 20,189.5 | 1,543.8 | 13.08× faster |
| 2D vector squared distance | pre-existing rows | 527.2 | 40.0 | 13.18× faster |
| unique: axis=0, return counts | 512 × 2 | 110,225.0 | 8,290.0 | 13.30× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,105.3 | 83.0 | 13.32× faster |
| 2D vector distance | pre-existing rows | 836.6 | 62.5 | 13.38× faster |
| linspace | 3 elements | 1,987.5 | 147.4 | 13.49× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 87,171.0 | 6,455.0 | 13.50× faster |
| unique: return index, return counts, return inverse | 8 elements | 6,660.0 | 490.0 | 13.59× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 243,020.0 | 17,860.0 | 13.61× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 237,415.0 | 17,414.3 | 13.63× faster |
| distance | 3 elements | 791.7 | 58.1 | 13.64× faster |
| any | 1,024 elements | 1,072.2 | 78.3 | 13.70× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,287.0 | 239.5 | 13.72× faster |
| mean | 3 elements | 1,227.2 | 88.8 | 13.83× faster |
| unique: axis=0, return index | 512 × 2 | 114,695.0 | 8,230.0 | 13.94× faster |
| Arguments: unique options | 8 elements | 6,752.7 | 483.5 | 13.97× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 9,090.0 | 650.0 | 13.98× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 121,189.9 | 8,510.0 | 14.24× faster |
| isclose | 16 × 16, strided int64, broadcast column | 9,280.5 | 640.0 | 14.50× faster |
| all | 3 elements | 864.7 | 59.1 | 14.62× faster |
| Output reuse: mean | 8 × 3, float64 | 1,751.5 | 119.2 | 14.69× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,400.5 | 162.0 | 14.82× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 18,120.0 | 1,220.0 | 14.85× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 47,405.0 | 3,155.7 | 15.02× faster |
| normalize | 3 elements | 938.8 | 61.5 | 15.27× faster |
| linspace: array endpoints, axis=1 | 8 samples | 5,650.0 | 370.0 | 15.27× faster |
| 3D vector normalization | pre-existing rows | 956.0 | 62.5 | 15.30× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 17,050.0 | 1,087.5 | 15.68× faster |
| sum | 128 values, packed bool | 938.0 | 59.5 | 15.76× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,091.0 | 703.0 | 15.78× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,536.7 | 97.0 | 15.84× faster |
| Output reuse: amax | 512 × 3, float64 | 7,231.0 | 455.8 | 15.87× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 51,660.0 | 3,240.0 | 15.94× faster |
| 2D vector normalization | pre-existing rows | 953.1 | 59.4 | 16.04× faster |
| isclose | 16 × 16, strided float64, broadcast column | 8,694.5 | 533.3 | 16.30× faster |
| Output reuse: var | 8 × 3, float64 | 4,161.2 | 254.8 | 16.33× faster |
| linspace: array endpoints, axis=1 | 512 samples | 9,670.0 | 590.0 | 16.39× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 147,910.0 | 9,000.0 | 16.43× faster |
| Output reuse: amin | 512 × 3, float64 | 7,437.2 | 451.2 | 16.48× faster |
| var | 1,024 elements | 4,719.8 | 286.0 | 16.50× faster |
| linalg.det | 3 × 3 | 2,000.0 | 121.0 | 16.53× faster |
| Arguments: var correction | 8 × 3, float64 | 4,344.5 | 261.3 | 16.63× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,334.5 | 259.5 | 16.70× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 17,025.0 | 1,000.0 | 17.03× faster |
| std | 1,024 elements | 5,037.5 | 290.3 | 17.36× faster |
| Output reuse: std | 8 × 3, float64 | 4,496.5 | 256.2 | 17.55× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,316.8 | 244.5 | 17.66× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 50,100.0 | 2,800.0 | 17.89× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,617.0 | 258.0 | 17.90× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 320,720.3 | 17,799.7 | 18.02× faster |
| Arguments: std correction | 8 × 3, float64 | 4,621.2 | 256.0 | 18.05× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 318,929.8 | 17,651.8 | 18.07× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 321,667.3 | 17,600.5 | 18.28× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 323,523.8 | 17,640.5 | 18.34× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,593.5 | 243.0 | 18.90× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 50,333.3 | 2,600.0 | 19.36× faster |
| coplanar: integer points | 576 elements | 14,855.5 | 751.7 | 19.76× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,470.5 | 124.7 | 19.80× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 347,378.0 | 17,456.5 | 19.90× faster |
| nansum | 1,024 elements, finite/NaN | 3,777.0 | 189.0 | 19.98× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 347,723.8 | 17,293.8 | 20.11× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,241.0 | 108.0 | 20.75× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,158.5 | 147.5 | 21.41× faster |
| random.seed | seed value | 1,056.0 | 48.5 | 21.77× faster |
| nansum | 3 elements, finite/NaN | 1,922.7 | 86.8 | 22.16× faster |
| Array protocol: contains | 3 int64 elements | 849.3 | 36.9 | 23.05× faster |
| unique: axis=0, return index | 8 × 2 | 10,730.0 | 420.0 | 25.55× faster |
| unique: axis=0, return counts | 8 × 2 | 11,980.0 | 460.0 | 26.04× faster |
| Arguments: allclose atol | 8 × 3, float64 | 7,484.5 | 272.5 | 27.47× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 7,483.0 | 271.0 | 27.61× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 15,005.0 | 515.0 | 29.14× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 8,290.5 | 282.0 | 29.40× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 13,848.7 | 466.2 | 29.70× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 7,291.5 | 238.5 | 30.57× faster |
| allclose | 3 elements | 7,463.5 | 242.2 | 30.81× faster |
| var | 3 elements | 4,015.5 | 125.2 | 32.06× faster |
| std | 3 elements | 4,257.8 | 131.0 | 32.50× faster |
| Arguments: isclose atol | 8 × 3, float64 | 6,725.0 | 189.5 | 35.49× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 7,365.0 | 189.2 | 38.92× faster |
| isclose | 3 elements | 6,460.3 | 155.5 | 41.55× faster |
| unique | 3 elements | 4,600.0 | 106.3 | 43.27× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 52,479.3 | 1,163.0 | 45.12× faster |
| 3D vector cross product | pre-existing rows | 7,729.5 | 53.5 | 144.45× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 18,907.3 | 130.5 | 144.88× faster |
| cross | 3 elements | 7,968.3 | 53.7 | 148.47× faster |
| Array protocol: repr | 3 int64 elements | 8,741.8 | 58.6 | 149.15× faster |
| coplanar | 4 points | 9,862.0 | 57.0 | 173.02× faster |
| coplanar | 1,024 points | 618,714.0 | 886.2 | 698.13× faster |
| get vector math | Python setting | — | 33.8 | — |
| set vector math | Python setting | — | 29.1 | — |
| vector math | Python setting | — | 592.9 | — |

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

# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-28 15:49 MST on **fred**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4798/5042**
Output reuse at or above 2.0× NumPy: **819/1372**
Median nvarray vs NumPy: **2.64× faster** · Average nvarray vs NumPy: **3.67× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,100.0 | 60,800.0 | 6.02× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 17,565.0 | 44,704.3 | 2.55× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 11,942.8 | 29,492.8 | 2.47× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 192.2 | 395.0 | 2.05× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,920.0 | 24,940.0 | 1.93× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,760.0 | 24,320.0 | 1.91× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,160.0 | 26,980.0 | 1.91× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 240.0 | 450.0 | 1.88× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 4,617.5 | 8,454.7 | 1.83× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 4,651.8 | 8,501.8 | 1.83× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,620.0 | 26,700.0 | 1.83× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,340.0 | 25,880.0 | 1.80× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,880.0 | 26,300.0 | 1.77× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,960.0 | 23,280.0 | 1.67× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 4,525.6 | 7,463.2 | 1.65× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 4,709.5 | 7,621.0 | 1.62× slower |
| interp **NumPy wins** | 1,024 elements | 3,042.0 | 4,921.3 | 1.62× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,321.8 | 2,082.3 | 1.58× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,560.0 | 22,660.0 | 1.56× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,280.0 | 18,640.0 | 1.52× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,120.0 | 18,220.0 | 1.39× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,780.0 | 17,660.0 | 1.38× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 41,500.0 | 57,300.0 | 1.38× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 1,931.3 | 2,639.2 | 1.37× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,780.0 | 17,460.0 | 1.37× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 44,400.0 | 59,620.0 | 1.34× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,300.0 | 16,400.0 | 1.33× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,460.0 | 16,520.0 | 1.33× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,032.9 | 6,664.3 | 1.32× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 34,780.0 | 45,680.0 | 1.31× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,280.0 | 16,100.0 | 1.31× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,216.7 | 6,782.4 | 1.30× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,580.0 | 16,340.0 | 1.30× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 7,000.0 | 1.30× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 4,450.0 | 1.27× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,132.2 | 6,519.4 | 1.27× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 2,020.0 | 2,565.0 | 1.27× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 13,900.0 | 17,580.0 | 1.26× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,900.0 | 18,800.0 | 1.26× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,660.0 | 17,180.0 | 1.26× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,060.5 | 1,327.9 | 1.25× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,320.2 | 16,660.0 | 1.25× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,300.0 | 4,100.0 | 1.24× slower |
| Column-major output: square **NumPy wins** | 99 × 331, float64, transposed | 5,301.5 | 6,562.6 | 1.24× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,700.0 | 19,380.0 | 1.23× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,360.0 | 15,220.0 | 1.23× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,900.0 | 15,860.0 | 1.23× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,060.0 | 17,280.0 | 1.23× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,760.0 | 16,860.0 | 1.23× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,081.1 | 1,314.8 | 1.22× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,380.0 | 17,460.0 | 1.21× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,060.0 | 15,840.0 | 1.21× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 44,640.0 | 54,020.0 | 1.21× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,660.0 | 17,740.0 | 1.21× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 31,380.0 | 37,920.0 | 1.21× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,740.0 | 15,380.0 | 1.21× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,900.0 | 17,980.0 | 1.21× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 36,360.0 | 43,740.0 | 1.20× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,660.0 | 17,620.0 | 1.20× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 44,780.0 | 53,720.0 | 1.20× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,660.0 | 15,180.0 | 1.20× slower |
| 2D reflected divmod **NumPy wins** | 8 × 12 int64, contiguous, scalar 17 | 4,350.0 | 5,200.0 | 1.20× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,740.0 | 17,620.0 | 1.20× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 30,800.0 | 36,700.0 | 1.19× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,720.0 | 15,080.0 | 1.19× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,660.0 | 15,000.0 | 1.18× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 2,045.0 | 2,420.0 | 1.18× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,020.0 | 16,540.0 | 1.18× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,060.0 | 16,520.0 | 1.17× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 216,533.3 | 253,000.0 | 1.17× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 33.8 | 39.5 | 1.17× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 351.5 | 408.0 | 1.16× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 22,440.0 | 26,040.0 | 1.16× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 35,420.0 | 41,000.0 | 1.16× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 19,300.0 | 22,340.0 | 1.16× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,040.0 | 15,020.0 | 1.15× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,220.0 | 1,404.0 | 1.15× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 18,433.3 | 21,100.0 | 1.14× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 18,400.0 | 21,033.3 | 1.14× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 5,604.8 | 6,389.8 | 1.14× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 18,433.3 | 21,000.0 | 1.14× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,740.0 | 17,860.0 | 1.13× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,146.0 | 1,300.0 | 1.13× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 35.2 | 39.9 | 1.13× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 | 4,812.5 | 5,450.0 | 1.13× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 380.0 | 430.0 | 1.13× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 18,300.0 | 20,700.0 | 1.13× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,960.0 | 16,880.0 | 1.13× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 38,060.0 | 42,920.0 | 1.13× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,460.0 | 15,160.0 | 1.13× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 18,400.0 | 20,700.0 | 1.13× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 36,920.0 | 41,240.0 | 1.12× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 13,266.7 | 14,766.7 | 1.11× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 38,360.0 | 42,520.0 | 1.11× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,220.0 | 16,860.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 38,633.3 | 42,666.7 | 1.10× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 2,237.5 | 2,469.5 | 1.10× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,708.1 | 1,884.2 | 1.10× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,685.1 | 1,855.8 | 1.10× slower |
| in-place power **NumPy wins** | 1,024 elements | 1,000.0 | 1,100.0 | 1.10× slower |
| fmin.different **NumPy wins** | 1,024 elements | 405.0 | 444.0 | 1.10× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 1,262.5 | 1,381.0 | 1.09× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,340.3 | 3,647.9 | 1.09× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 31,740.0 | 34,640.0 | 1.09× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,240.4 | 3,527.5 | 1.09× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 1,263.8 | 1,372.5 | 1.09× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 6,824.0 | 7,404.0 | 1.08× slower |
| determinant **NumPy wins** | 32 × 32 | 5,080.8 | 5,501.1 | 1.08× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 4,986.8 | 5,382.8 | 1.08× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,027.4 | 5,422.5 | 1.08× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 33,420.0 | 35,960.0 | 1.08× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 369.5 | 397.5 | 1.08× slower |
| integer operator.power **NumPy wins** | 1,024 elements, int64 | 1,274.2 | 1,369.5 | 1.07× slower |
| linalg.det **NumPy wins** | 32 × 32 | 5,123.0 | 5,502.7 | 1.07× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 268,400.0 | 287,933.3 | 1.07× slower |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 6,966.0 | 7,454.0 | 1.07× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,880.0 | 15,900.0 | 1.07× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,020.0 | 14,980.0 | 1.07× slower |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,096.7 | 5,445.6 | 1.07× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,740.0 | 17,820.0 | 1.06× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,900.0 | 15,860.0 | 1.06× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,001.6 | 5,301.3 | 1.06× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,161.8 | 5,466.4 | 1.06× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,700.0 | 17,640.0 | 1.06× slower |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,077.5 | 5,363.0 | 1.06× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 68,700.0 | 72,364.0 | 1.05× slower |
| bitwise or: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 6,862.0 | 7,224.0 | 1.05× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 14,860.2 | 15,640.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 45.8 | 48.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 46.0 | 48.2 | 1.05× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,148.0 | 1,204.0 | 1.05× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,356.0 | 1,422.0 | 1.05× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,300.0 | 10,800.0 | 1.05× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 5,193.7 | 5,442.7 | 1.05× slower |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,259.7 | 5,508.1 | 1.05× slower |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 66,162.0 | 69,172.0 | 1.05× slower |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 7,806.0 | 8,144.0 | 1.04× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 21,940.0 | 22,860.0 | 1.04× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 13,400.0 | 13,933.3 | 1.04× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 38,666.7 | 40,200.0 | 1.04× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,412.8 | 5,625.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 46.0 | 47.8 | 1.04× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 405,340.0 | 420,520.0 | 1.04× slower |
| Column-major output: floor **NumPy wins** | 99 × 331, float64, transposed | 5,098.7 | 5,282.7 | 1.04× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 378.5 | 392.0 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 13,266.7 | 13,733.3 | 1.04× slower |
| logical xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 8,328.0 | 8,616.0 | 1.03× slower |
| divide: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, float64 | 67,512.0 | 69,840.0 | 1.03× slower |
| Contour: minimum identical **NumPy wins** | 4,096 elements | 700.0 | 722.9 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 46.2 | 47.8 | 1.03× slower |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,210.6 | 5,378.9 | 1.03× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 377.0 | 389.0 | 1.03× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,440.0 | 16,940.0 | 1.03× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 6,966.0 | 7,176.0 | 1.03× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 7,619.2 | 7,844.0 | 1.03× slower |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 6,680.0 | 6,876.0 | 1.03× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 7,648.7 | 7,859.1 | 1.03× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 410,160.0 | 421,420.0 | 1.03× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 20,560.0 | 21,120.0 | 1.03× slower |
| Column-major output: absolute **NumPy wins** | 99 × 331, float64, transposed | 5,262.6 | 5,404.2 | 1.03× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 7,952.0 | 8,146.0 | 1.02× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 7,595.2 | 7,779.3 | 1.02× slower |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 7,956.0 | 8,146.0 | 1.02× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 111,320.0 | 113,960.0 | 1.02× slower |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 7,778.0 | 7,956.0 | 1.02× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 21,600.0 | 22,080.0 | 1.02× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 18,980.0 | 19,400.0 | 1.02× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 379.0 | 387.0 | 1.02× slower |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 8,186.0 | 8,356.0 | 1.02× slower |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 6,778.0 | 6,918.0 | 1.02× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 7,992.0 | 8,154.0 | 1.02× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,040.0 | 14,320.0 | 1.02× slower |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,702.3 | 7,853.0 | 1.02× slower |
| logical or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 7,792.0 | 7,942.0 | 1.02× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,322.2 | 3,384.4 | 1.02× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 379.0 | 386.0 | 1.02× slower |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,407.1 | 5,504.9 | 1.02× slower |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 55,374.1 | 56,370.0 | 1.02× slower |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 54,134.0 | 54,934.0 | 1.01× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 8,145.5 | 8,264.0 | 1.01× slower |
| divide: rank 1, same shape, in-place **NumPy wins** | 300,000, float64 | 55,302.0 | 56,102.1 | 1.01× slower |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 8,056.0 | 8,172.0 | 1.01× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,140.0 | 14,340.0 | 1.01× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,609.5 | 5,688.7 | 1.01× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 68,188.0 | 69,148.0 | 1.01× slower |
| logical and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 7,966.0 | 8,078.0 | 1.01× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 69,090.0 | 70,056.0 | 1.01× slower |
| Column-major output: sqrt **NumPy wins** | 99 × 331, float64, transposed | 9,120.9 | 9,237.8 | 1.01× slower |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 7,952.0 | 8,048.0 | 1.01× slower |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 69,250.0 | 70,068.0 | 1.01× slower |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,536.6 | 5,601.6 | 1.01× slower |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,703.0 | 7,793.4 | 1.01× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,587.7 | 5,651.7 | 1.01× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 7,655.8 | 7,740.4 | 1.01× slower |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,111.1 | 9,211.3 | 1.01× slower |
| Arguments: ravel multi index order **NumPy wins** | 8 coordinates, F order | 715.2 | 723.0 | 1.01× slower |
| Column-major output: divide **NumPy wins** | 99 × 331, float64, transposed | 7,696.9 | 7,779.4 | 1.01× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 70,354.0 | 71,078.0 | 1.01× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 21,780.0 | 22,000.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 29.9 | 30.2 | 1.01× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 5,586.6 | 5,642.0 | 1.01× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 5,611.2 | 5,665.7 | 1.01× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 53,750.0 | 54,268.0 | 1.01× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 53,588.0 | 54,102.0 | 1.01× slower |
| divide: rank 1, same shape, allocate **NumPy wins** | 300,000, float64 | 64,348.1 | 64,964.1 | 1.01× slower |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,214.0 | 7,280.0 | 1.01× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 22,100.0 | 22,300.0 | 1.01× slower |
| Column-major output: subtract **NumPy wins** | 99 × 331, float64, transposed | 7,737.5 | 7,807.2 | 1.01× slower |
| divide: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, float64 | 67,618.0 | 68,222.0 | 1.01× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 20,380.0 | 20,560.0 | 1.01× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 5,627.0 | 5,676.4 | 1.01× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 7,998.0 | 8,066.0 | 1.01× slower |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,157.3 | 9,232.3 | 1.01× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,605.8 | 5,648.1 | 1.01× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,362.7 | 3,387.0 | 1.01× slower |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,612.6 | 5,650.3 | 1.01× slower |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,684.3 | 7,732.2 | 1.01× slower |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,078.0 | 7,122.0 | 1.01× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,612.3 | 5,644.0 | 1.01× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 21,640.0 | 21,760.0 | 1.01× slower |
| Column-major output: negative **NumPy wins** | 99 × 331, float64, transposed | 5,264.7 | 5,292.6 | 1.01× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 69,686.0 | 70,046.0 | 1.01× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 20,220.0 | 20,320.0 | 1.00× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 6,902.0 | 6,932.0 | 1.00× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 18,800.0 | 18,880.0 | 1.00× slower |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,076.0 | 7,102.0 | 1.00× slower |
| Column-major output: multiply **NumPy wins** | 99 × 331, float64, transposed | 7,763.3 | 7,790.2 | 1.00× slower |
| logical and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 7,890.0 | 7,912.0 | 1.00× slower |
| Column-major output: less equal **NumPy wins** | 99 × 331, float64, transposed | 5,654.8 | 5,668.3 | 1.00× slower |
| Column-major output: add **NumPy wins** | 99 × 331, float64, transposed | 7,736.9 | 7,753.1 | 1.00× slower |
| Column-major output: less **NumPy wins** | 99 × 331, float64, transposed | 5,664.7 | 5,675.7 | 1.00× slower |
| take **NumPy wins** | 1,024 elements | 1,188.8 | 1,191.0 | 1.00× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 5,587.1 | 5,597.5 | 1.00× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 69,186.1 | 69,308.1 | 1.00× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,655.2 | 5,663.7 | 1.00× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 9,195.7 | 9,209.3 | 1.00× slower |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,403.2 | 5,410.2 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 34.2 | 34.3 | 1.00× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 19,000.0 | 19,020.0 | 1.00× slower |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 7,773.8 | 7,779.7 | 1.00× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 5,437.2 | 5,439.0 | 1.00× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 8,128.0 | 8,130.0 | 1.00× slower |
| bitwise or: rank 1, same shape, in-place **NumPy wins** | 300,000, int64 | 58,252.0 | 58,260.0 | 1.00× slower |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | 1.00× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,678.4 | 7,678.3 | 1.00× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 5,652.7 | 5,651.8 | 1.00× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 6,906.0 | 6,902.0 | 1.00× faster |
| tan | 1,024 elements | 4,031.1 | 4,026.2 | 1.00× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,160.0 | 7,150.0 | 1.00× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 6,978.0 | 6,968.0 | 1.00× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 5,620.8 | 5,611.8 | 1.00× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,674.6 | 5,664.2 | 1.00× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,630.7 | 7,616.0 | 1.00× faster |
| divide: rank 3, same shape, in-place | 1,000 × 100 × 3, float64 | 56,498.0 | 56,384.0 | 1.00× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 16,540.0 | 16,500.0 | 1.00× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 25,744.5 | 25,680.0 | 1.00× faster |
| Column-major output: add | 99 × 331, int64, transposed | 7,762.7 | 7,742.2 | 1.00× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 7,750.4 | 7,729.3 | 1.00× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,799.1 | 7,777.3 | 1.00× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 19,100.0 | 19,040.0 | 1.00× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,603.9 | 5,584.4 | 1.00× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 21,760.0 | 21,680.0 | 1.00× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,893.3 | 7,862.5 | 1.00× faster |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,630.5 | 5,604.7 | 1.00× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,700.0 | 21,600.0 | 1.00× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,912.0 | 8,870.5 | 1.00× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 8,498.0 | 8,458.0 | 1.00× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 7,709.5 | 7,671.8 | 1.00× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,691.3 | 7,650.6 | 1.01× faster |
| fmin | 1,024 elements | 420.0 | 417.7 | 1.01× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 25,870.0 | 25,709.0 | 1.01× faster |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 54,812.0 | 54,444.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 14,700.0 | 1.01× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,829.4 | 7,775.2 | 1.01× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,819.6 | 7,764.2 | 1.01× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,302.0 | 7,250.0 | 1.01× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 21,940.0 | 21,780.0 | 1.01× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,723.8 | 5,681.2 | 1.01× faster |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,745.5 | 5,702.2 | 1.01× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,811.4 | 7,750.7 | 1.01× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 8,056.0 | 7,988.0 | 1.01× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 18,920.0 | 18,760.0 | 1.01× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 7,712.0 | 7,646.0 | 1.01× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 5,683.7 | 5,632.3 | 1.01× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,892.8 | 7,817.5 | 1.01× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 7,751.8 | 7,673.2 | 1.01× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 7,786.9 | 7,706.2 | 1.01× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 8,940.5 | 8,845.5 | 1.01× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 8,456.0 | 8,366.0 | 1.01× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 5,672.1 | 5,606.2 | 1.01× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,066.0 | 6,982.0 | 1.01× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 21,460.0 | 21,200.2 | 1.01× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 7,788.8 | 7,694.2 | 1.01× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 5,669.3 | 5,599.4 | 1.01× faster |
| arccos | 1,024 elements | 3,786.6 | 3,737.9 | 1.01× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 56,890.0 | 56,116.0 | 1.01× faster |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 67,168.0 | 66,252.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,900.0 | 21,600.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 14,400.0 | 14,200.0 | 1.01× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 6,916.0 | 6,818.0 | 1.01× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 55,574.0 | 54,780.0 | 1.01× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 200,024.0 | 197,159.0 | 1.01× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 5,712.4 | 5,630.3 | 1.01× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 8,250.0 | 8,130.0 | 1.01× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,738.6 | 7,625.4 | 1.01× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 70,062.0 | 69,024.0 | 1.02× faster |
| Column-major output: add | 128 × 256, int64, transposed | 7,765.2 | 7,648.8 | 1.02× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,742.0 | 7,626.0 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,300.0 | 14,080.0 | 1.02× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 7,980.0 | 7,854.0 | 1.02× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 71,188.0 | 70,062.0 | 1.02× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 22,400.0 | 22,040.0 | 1.02× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,134.0 | 7,018.0 | 1.02× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 7,834.0 | 7,704.0 | 1.02× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,825.9 | 7,695.2 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,834.3 | 10,651.8 | 1.02× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 12,980.0 | 12,760.0 | 1.02× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,392.3 | 7,266.5 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 17,600.0 | 17,300.0 | 1.02× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 397.5 | 390.5 | 1.02× faster |
| multiply: rank 2, same shape, in-place | 100,000 × 3, float64 | 57,050.0 | 56,010.0 | 1.02× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,941.5 | 9,758.5 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 10,800.0 | 10,600.0 | 1.02× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 18,960.0 | 18,600.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,100.0 | 9,900.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,100.0 | 14,800.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,800.0 | 1.02× faster |
| arctan | 1,024 elements | 2,659.3 | 2,605.2 | 1.02× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 34,466.7 | 33,766.7 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 9,600.0 | 1.02× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 8,496.0 | 8,320.0 | 1.02× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 70,516.0 | 69,024.0 | 1.02× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 34,000.0 | 33,266.7 | 1.02× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,536.0 | 7,370.0 | 1.02× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 57,276.0 | 56,004.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,800.0 | 17,400.0 | 1.02× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 399.5 | 390.5 | 1.02× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 133,880.0 | 130,860.0 | 1.02× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,012.5 | 5,876.5 | 1.02× faster |
| log1p | 1,024 elements | 8,598.5 | 8,403.0 | 1.02× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 5,559.6 | 5,430.2 | 1.02× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 375.0 | 366.0 | 1.02× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 7,862.2 | 7,672.3 | 1.02× faster |
| ravel multi index | 3 elements | 524.5 | 511.7 | 1.02× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 58,300.0 | 56,882.0 | 1.02× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 8,809.5 | 8,591.5 | 1.03× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 57,804.0 | 56,370.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,000.0 | 7,800.0 | 1.03× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 21,560.0 | 21,020.0 | 1.03× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 8,096.0 | 7,890.0 | 1.03× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,872.5 | 7,671.7 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,650.0 | 9,400.0 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,334.3 | 5,194.8 | 1.03× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 20,480.0 | 19,940.0 | 1.03× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 57,242.0 | 55,718.0 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 5,295.5 | 5,153.8 | 1.03× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 29,833.3 | 29,033.3 | 1.03× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 21,600.0 | 21,020.0 | 1.03× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 29,766.7 | 28,966.7 | 1.03× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 7,887.5 | 7,675.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,000.0 | 10,700.0 | 1.03× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 18,980.0 | 18,460.0 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,076.0 | 4,934.3 | 1.03× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 29,800.0 | 28,966.7 | 1.03× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 59,274.0 | 57,604.0 | 1.03× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 365.5 | 355.0 | 1.03× faster |
| arctan2 | 1,024 elements | 7,348.5 | 7,136.3 | 1.03× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,284.0 | 7,072.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,300.0 | 10,000.0 | 1.03× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 21,640.0 | 21,000.0 | 1.03× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,283.0 | 9,007.5 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,900.0 | 9,600.0 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 14,700.0 | 14,250.0 | 1.03× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 21,600.0 | 20,920.0 | 1.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,325.0 | 2,249.2 | 1.03× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 22,020.0 | 21,300.0 | 1.03× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 34,880.0 | 33,720.0 | 1.03× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 15,600.0 | 15,080.0 | 1.03× faster |
| arcsinh | 1,024 elements | 5,352.0 | 5,170.3 | 1.04× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,940.0 | 7,670.2 | 1.04× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 56,826.0 | 54,888.0 | 1.04× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 58,748.0 | 56,708.0 | 1.04× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 8,790.0 | 8,484.0 | 1.04× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 34,966.7 | 33,733.3 | 1.04× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,299.0 | 7,041.5 | 1.04× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,103.5 | 3,956.3 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,200.0 | 7,900.0 | 1.04× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 21,680.0 | 20,880.0 | 1.04× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 58,296.0 | 56,134.0 | 1.04× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 15,960.0 | 15,360.0 | 1.04× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,160.5 | 4,963.3 | 1.04× faster |
| sinh | 1,024 elements | 5,928.3 | 5,700.0 | 1.04× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,933.3 | 37,400.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 164.3 | 157.8 | 1.04× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,385.0 | 7,086.0 | 1.04× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 142,220.0 | 136,400.0 | 1.04× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 8,696.0 | 8,338.0 | 1.04× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 8,854.0 | 8,486.0 | 1.04× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 8,588.0 | 8,230.0 | 1.04× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,318.0 | 7,010.0 | 1.04× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 6,922.0 | 6,628.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,300.0 | 9,850.0 | 1.05× faster |
| expm1 | 1,024 elements | 3,839.2 | 3,671.5 | 1.05× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 35,033.3 | 33,500.0 | 1.05× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 392.0 | 374.5 | 1.05× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,082.5 | 5,810.5 | 1.05× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 39,433.3 | 37,666.7 | 1.05× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,166.4 | 3,022.7 | 1.05× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 32,800.0 | 31,300.0 | 1.05× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 7,850.0 | 7,487.5 | 1.05× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 7,500.0 | 7,150.0 | 1.05× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,265.8 | 5,013.8 | 1.05× faster |
| sin | 1,024 elements | 3,693.9 | 3,513.9 | 1.05× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 34,766.7 | 33,066.7 | 1.05× faster |
| log10 | 1,024 elements | 5,130.8 | 4,879.5 | 1.05× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 8,676.0 | 8,250.0 | 1.05× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 59,620.0 | 56,636.0 | 1.05× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,300.0 | 15,480.0 | 1.05× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,700.0 | 36,733.3 | 1.05× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,848.0 | 1,753.7 | 1.05× faster |
| cos | 1,024 elements | 3,938.4 | 3,736.4 | 1.05× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 34,933.3 | 33,100.0 | 1.06× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 950.0 | 900.0 | 1.06× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 950.0 | 900.0 | 1.06× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 401.0 | 379.5 | 1.06× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 33,400.0 | 31,600.0 | 1.06× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 29,333.3 | 27,733.3 | 1.06× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 38,900.0 | 36,766.7 | 1.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,334.0 | 2,205.1 | 1.06× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 406.0 | 383.5 | 1.06× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 850.0 | 1.06× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 4,675.0 | 4,412.5 | 1.06× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 33,200.0 | 31,333.3 | 1.06× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,680.0 | 7,248.0 | 1.06× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 38,701.5 | 36,470.0 | 1.06× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 5,642.9 | 5,314.3 | 1.06× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 402.5 | 379.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,250.0 | 9,650.0 | 1.06× faster |
| arcsin | 1,024 elements | 3,763.0 | 3,542.2 | 1.06× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 29,533.3 | 27,800.0 | 1.06× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 34,733.3 | 32,666.7 | 1.06× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 36,200.0 | 34,000.0 | 1.06× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 4,712.5 | 4,425.0 | 1.06× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 14,380.0 | 13,500.0 | 1.07× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 34,766.7 | 32,633.3 | 1.07× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 16,260.0 | 15,260.0 | 1.07× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,050.0 | 985.0 | 1.07× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 16,140.0 | 15,140.0 | 1.07× faster |
| Arguments: unique equal nan | 512 elements | 5,400.1 | 5,060.0 | 1.07× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 300.5 | 281.5 | 1.07× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 14,180.0 | 13,280.0 | 1.07× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,694.0 | 7,194.0 | 1.07× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 13,300.0 | 12,433.3 | 1.07× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 16,180.0 | 15,120.0 | 1.07× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,280.0 | 13,340.0 | 1.07× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 8,300.0 | 7,750.0 | 1.07× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,160.0 | 15,080.0 | 1.07× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 16,380.0 | 15,280.0 | 1.07× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 401.5 | 374.5 | 1.07× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 7,266.5 | 6,774.3 | 1.07× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 4,775.0 | 4,450.0 | 1.07× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 7,148.0 | 6,660.0 | 1.07× faster |
| sin out **Below 2.0×** | 512 elements | 1,890.0 | 1,760.0 | 1.07× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 3,681.8 | 3,427.3 | 1.07× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,460.0 | 12,520.0 | 1.08× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 15,720.0 | 14,620.0 | 1.08× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,000.0 | 13,020.0 | 1.08× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,260.0 | 15,120.0 | 1.08× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,820.0 | 14,700.0 | 1.08× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 15,600.0 | 14,480.0 | 1.08× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 4,687.5 | 4,350.0 | 1.08× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 14,340.0 | 13,300.0 | 1.08× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 385.5 | 357.5 | 1.08× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 385.0 | 356.5 | 1.08× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,668.0 | 2,467.0 | 1.08× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 20,520.0 | 18,960.0 | 1.08× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,869.0 | 1,726.0 | 1.08× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 378.0 | 349.0 | 1.08× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,200.0 | 1.08× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 63,958.0 | 58,994.0 | 1.08× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,480.0 | 12,420.0 | 1.09× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 14,240.0 | 13,120.0 | 1.09× faster |
| Array protocol: unpickle | 1,024 int64 elements | 1,925.2 | 1,773.4 | 1.09× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 20,800.0 | 19,140.0 | 1.09× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 390.0 | 358.5 | 1.09× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,580.0 | 11,560.0 | 1.09× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 12,820.0 | 11,780.0 | 1.09× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 400.5 | 368.0 | 1.09× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 13,020.0 | 11,960.0 | 1.09× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 36,566.7 | 33,566.7 | 1.09× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,380.0 | 13,200.0 | 1.09× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,220.0 | 13,040.0 | 1.09× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,220.0 | 13,040.0 | 1.09× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 403.5 | 370.0 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 43,844.2 | 40,182.5 | 1.09× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 15,740.0 | 14,420.0 | 1.09× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 3,763.6 | 3,445.5 | 1.09× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 4,725.0 | 4,325.0 | 1.09× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,300.5 | 5,764.5 | 1.09× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 14,100.0 | 12,900.0 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 43,382.0 | 39,652.2 | 1.09× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,240.0 | 13,000.0 | 1.10× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 12,700.0 | 11,580.0 | 1.10× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 393,831.5 | 358,622.5 | 1.10× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 3,745.5 | 3,409.1 | 1.10× faster |
| Array method: tolist | 3 elements | 72.8 | 66.2 | 1.10× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,040.0 | 11,860.0 | 1.10× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 16,320.0 | 14,840.0 | 1.10× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,672.0 | 2,427.5 | 1.10× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 13,540.0 | 12,300.0 | 1.10× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,000.0 | 11,800.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 8,676.5 | 7,872.9 | 1.10× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 394.0 | 357.5 | 1.10× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 13,500.0 | 12,240.0 | 1.10× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,820.0 | 14,340.0 | 1.10× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 5,709.1 | 5,172.7 | 1.10× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 40,479.0 | 36,673.0 | 1.10× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 13,500.0 | 12,220.0 | 1.10× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 12,720.0 | 11,500.0 | 1.11× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 254,833.3 | 230,366.7 | 1.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 1,773.8 | 1,601.6 | 1.11× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,386.0 | 5,764.0 | 1.11× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 200.0 | 180.0 | 1.11× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 397,555.0 | 357,715.5 | 1.11× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,582.5 | 7,722.0 | 1.11× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 406.0 | 365.0 | 1.11× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 14,240.0 | 12,800.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 69.0 | 62.0 | 1.11× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,838.0 | 1,651.5 | 1.11× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 223,155.7 | 200,512.0 | 1.11× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 3,840.3 | 3,429.8 | 1.12× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 13,240.0 | 11,820.0 | 1.12× faster |
| Contour: read-only buffer | 36 × 2, float64 | 284.0 | 253.5 | 1.12× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,856.6 | 2,549.2 | 1.12× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 16,340.0 | 14,580.0 | 1.12× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 12,760.0 | 11,380.0 | 1.12× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,853.3 | 1,652.5 | 1.12× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 223,619.5 | 199,264.7 | 1.12× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 94,466.7 | 84,133.3 | 1.12× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 385.5 | 343.0 | 1.12× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,980.2 | 11,540.0 | 1.12× faster |
| Array method: transpose | 1,024 elements | 130.5 | 116.0 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,865.5 | 1,656.2 | 1.13× faster |
| Array method: tobytes | 3 elements | 57.4 | 51.0 | 1.13× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 5,800.0 | 5,143.0 | 1.13× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 7,150.0 | 6,337.5 | 1.13× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 223,926.2 | 198,460.7 | 1.13× faster |
| pow | 1,024 elements | 6,200.3 | 5,495.1 | 1.13× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,260.0 | 12,620.0 | 1.13× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 22,080.0 | 19,540.0 | 1.13× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 12,400.0 | 10,966.7 | 1.13× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 400.5 | 354.0 | 1.13× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 94,533.3 | 83,466.7 | 1.13× faster |
| Arguments: bincount weights | 512 elements | 760.0 | 670.0 | 1.13× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,660.0 | 12,040.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,017.7 | 895.8 | 1.14× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,940.0 | 12,260.0 | 1.14× faster |
| Arguments: bincount minlength | 512 elements | 700.0 | 615.0 | 1.14× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,949.5 | 7,860.0 | 1.14× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 403.0 | 353.5 | 1.14× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 359.0 | 314.8 | 1.14× faster |
| Contour: minimum identical | 10,000 elements | 2,055.0 | 1,800.0 | 1.14× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,913.5 | 11,309.5 | 1.14× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 11,711.4 | 10,248.3 | 1.14× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 16,206.1 | 14,181.1 | 1.14× faster |
| Contour: minimum identical | 16,384 elements | 3,333.4 | 2,916.7 | 1.14× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 374.5 | 327.5 | 1.14× faster |
| Contour: read-only buffer | 12 × 2, float64 | 290.5 | 253.5 | 1.15× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,536.5 | 2,211.0 | 1.15× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 380.5 | 331.0 | 1.15× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,244.0 | 1,080.7 | 1.15× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 227,343.0 | 197,195.5 | 1.15× faster |
| fmax | 1,024 elements | 413.7 | 358.2 | 1.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 2,984.0 | 2,582.0 | 1.16× faster |
| Contour: read-only buffer | 100 × 2, float64 | 310.0 | 268.0 | 1.16× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 387,929.5 | 335,277.2 | 1.16× faster |
| bincount | 1,024 elements | 1,068.7 | 923.3 | 1.16× faster |
| stack: rank 3, bool, inner step, axis=0 | 4,097 × 3 × 5 | 12,700.0 | 10,966.7 | 1.16× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 81,133.3 | 69,966.7 | 1.16× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,017.6 | 2,599.2 | 1.16× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 97,300.0 | 83,766.7 | 1.16× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 81,366.7 | 70,000.0 | 1.16× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 11,116.8 | 9,558.5 | 1.16× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 387,909.5 | 333,302.7 | 1.16× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 1,982.5 | 1,699.5 | 1.17× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 217,091.0 | 186,081.2 | 1.17× faster |
| in-place power | 3 elements | 700.0 | 600.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,200.0 | 1.17× faster |
| power | 1,024 elements | 6,482.4 | 5,555.4 | 1.17× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 6,281.7 | 5,382.3 | 1.17× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 250.7 | 214.8 | 1.17× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,840.0 | 10,140.0 | 1.17× faster |
| Contour: isfinite all | 16,384 elements | 2,433.3 | 2,083.3 | 1.17× faster |
| Contour: minimum identical | 2,048 elements | 457.7 | 391.8 | 1.17× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 9,565.8 | 8,182.8 | 1.17× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,140.0 | 10,380.0 | 1.17× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,920.0 | 11,900.0 | 1.17× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,474.0 | 2,114.0 | 1.17× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 12,068.0 | 10,311.0 | 1.17× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 666.5 | 568.8 | 1.17× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,240.0 | 13,000.0 | 1.17× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 426,583.7 | 363,606.2 | 1.17× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 12,040.0 | 10,253.0 | 1.17× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,196,660.2 | 1,018,080.0 | 1.18× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,151.3 | 2,680.5 | 1.18× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 5,763.6 | 4,900.1 | 1.18× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,566.7 | 32,766.7 | 1.18× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 38,600.0 | 32,766.7 | 1.18× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,179.5 | 5,243.8 | 1.18× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 3,900.0 | 1.18× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 32,966.7 | 27,933.3 | 1.18× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,205.0 | 7,796.5 | 1.18× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,818.3 | 4,927.3 | 1.18× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 11,860.0 | 10,040.0 | 1.18× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 8,200.0 | 6,937.6 | 1.18× faster |
| Arguments: identity dtype | 512 × 512, int64 | 19,350.0 | 16,345.0 | 1.18× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 359.0 | 303.0 | 1.18× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,192,620.2 | 1,006,300.0 | 1.19× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,232.0 | 7,789.0 | 1.19× faster |
| Arguments: take clip | 512 × 3, float64 | 1,720.0 | 1,450.0 | 1.19× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,300.0 | 1,938.1 | 1.19× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 86,633.3 | 73,000.0 | 1.19× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 5,818.2 | 4,900.0 | 1.19× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 8,225.0 | 6,925.0 | 1.19× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,254.5 | 5,265.8 | 1.19× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 7,862.5 | 6,612.5 | 1.19× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 13,333.0 | 11,210.2 | 1.19× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 217,263.7 | 182,580.0 | 1.19× faster |
| unique | 1,024 elements | 6,705.7 | 5,632.6 | 1.19× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 5,836.4 | 4,900.0 | 1.19× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 33,033.3 | 27,733.3 | 1.19× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 8,175.0 | 6,862.5 | 1.19× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 7,812.5 | 6,550.0 | 1.19× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 5,890.9 | 4,936.4 | 1.19× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,235,680.0 | 1,035,280.2 | 1.19× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 221,004.5 | 185,140.5 | 1.19× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 8,212.5 | 6,875.0 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 98.0 | 82.0 | 1.20× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 3,319.0 | 2,776.2 | 1.20× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 915,960.0 | 766,020.2 | 1.20× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 3,314.3 | 2,771.4 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 80.5 | 67.2 | 1.20× faster |
| Array method: reshape | 1,024 elements | 113.1 | 94.4 | 1.20× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,052.5 | 4,213.5 | 1.20× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 1,989.5 | 1,658.0 | 1.20× faster |
| Arguments: asarray copy | 512 × 3, float64 | 120.0 | 100.0 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 1,000.0 | 1.20× faster |
| Arguments: array copy | 512 × 3, float64 | 120.0 | 100.0 | 1.20× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 401.5 | 334.5 | 1.20× faster |
| Array protocol: reversed | 3 int64 elements | 160.1 | 133.3 | 1.20× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 7,150.0 | 5,950.0 | 1.20× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 448,476.0 | 373,149.7 | 1.20× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 405.5 | 337.0 | 1.20× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 7,975.0 | 6,625.0 | 1.20× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 7,150.0 | 5,937.5 | 1.20× faster |
| argsort | 64 × 64, bool, strided axis 0 | 23,315.7 | 19,346.8 | 1.21× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 13,120.0 | 10,880.0 | 1.21× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 6,428.2 | 5,326.8 | 1.21× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,940.0 | 1,606.0 | 1.21× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 403.5 | 334.0 | 1.21× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 3,342.9 | 2,766.7 | 1.21× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 290.0 | 240.0 | 1.21× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 13,780.0 | 11,400.0 | 1.21× faster |
| Contour: bound column add | 1,000 × 2, float64 | 419.0 | 346.5 | 1.21× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 6,300.0 | 5,200.0 | 1.21× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 3,366.7 | 2,776.2 | 1.21× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,233.3 | 1,838.1 | 1.22× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 45,933.3 | 37,766.7 | 1.22× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 7,162.5 | 5,887.5 | 1.22× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 4,066.7 | 3,333.3 | 1.22× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 3,667.0 | 3,004.0 | 1.22× faster |
| Output reuse: take **Below 2.0×** | 512 × 3, float64 | 1,690.5 | 1,384.2 | 1.22× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,018.2 | 4,927.3 | 1.22× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 332.0 | 271.7 | 1.22× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 4,400.0 | 3,600.0 | 1.22× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 3,800.0 | 3,109.1 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 7,137.5 | 5,837.5 | 1.22× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,912.0 | 2,378.8 | 1.22× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,480.0 | 11,000.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 7,500.0 | 1.23× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 7,162.5 | 5,837.5 | 1.23× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,840.0 | 3,944.3 | 1.23× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,136.4 | 5,000.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,388.5 | 1,130.8 | 1.23× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,230.0 | 5,072.7 | 1.23× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 631.0 | 513.7 | 1.23× faster |
| Arguments: tobytes order | 8 × 3, float64 | 202.7 | 165.0 | 1.23× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 421,526.5 | 342,524.5 | 1.23× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 10,355.1 | 8,414.1 | 1.23× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 336.0 | 272.8 | 1.23× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 7,350.0 | 5,962.5 | 1.23× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 434,625.7 | 352,281.5 | 1.23× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 7,962.5 | 6,450.0 | 1.23× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 51,033.3 | 41,333.3 | 1.23× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,160.0 | 11,460.0 | 1.24× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 1,940.0 | 1,570.0 | 1.24× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,668.0 | 1,348.0 | 1.24× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 1,652.0 | 1,334.0 | 1.24× faster |
| Array method: transpose | 3 elements | 130.5 | 105.3 | 1.24× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 3,652.5 | 2,944.2 | 1.24× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 5,809.1 | 4,681.8 | 1.24× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 227,615.7 | 183,359.5 | 1.24× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 398.8 | 321.0 | 1.24× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 3,757.8 | 3,025.0 | 1.24× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 338.0 | 272.0 | 1.24× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 6,409.1 | 5,154.5 | 1.24× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 6,218.2 | 5,000.0 | 1.24× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,225.5 | 5,005.7 | 1.24× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,952.0 | 1,568.0 | 1.24× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 710.0 | 570.0 | 1.25× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 14,300.0 | 11,480.0 | 1.25× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 995,360.2 | 798,880.2 | 1.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,100.0 | 8,100.0 | 1.25× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,434.0 | 1,150.0 | 1.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 8,000.0 | 1.25× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 6,343.7 | 5,074.3 | 1.25× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 5,527.3 | 4,418.2 | 1.25× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 6,372.5 | 5,093.2 | 1.25× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 5,954.5 | 4,754.5 | 1.25× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 12,500.0 | 9,980.0 | 1.25× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 339.3 | 270.7 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,400.0 | 7,500.0 | 1.25× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 400.0 | 319.0 | 1.25× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 42,533.3 | 33,900.0 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,146.9 | 913.8 | 1.26× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 700,900.2 | 558,180.2 | 1.26× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 5,981.8 | 4,763.6 | 1.26× faster |
| Output reuse: argmax **Below 2.0×** | 512 × 3, float64 | 1,577.0 | 1,255.3 | 1.26× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 6,045.5 | 4,809.1 | 1.26× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 3,954.5 | 3,145.5 | 1.26× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,626.0 | 6,058.5 | 1.26× faster |
| integer remainder | 1,024 elements, int64 | 1,433.9 | 1,138.5 | 1.26× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,720.5 | 6,128.0 | 1.26× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,956.0 | 1,550.0 | 1.26× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 8,337.5 | 6,600.1 | 1.26× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,304.8 | 1,823.8 | 1.26× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,009.1 | 4,754.5 | 1.26× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 678.5 | 536.8 | 1.26× faster |
| log | 1,024 elements | 3,356.8 | 2,650.5 | 1.27× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 401.5 | 316.5 | 1.27× faster |
| squared length | 16,384 values, packed bool | 644.7 | 508.0 | 1.27× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,210,060.2 | 953,140.0 | 1.27× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,245.5 | 4,918.2 | 1.27× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 57,066.7 | 44,933.3 | 1.27× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,281.8 | 4,945.5 | 1.27× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 15,720.0 | 12,360.0 | 1.27× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 369.5 | 290.5 | 1.27× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,036.4 | 4,745.5 | 1.27× faster |
| integer mod | 1,024 elements, int64 | 1,434.4 | 1,127.2 | 1.27× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 401.0 | 315.0 | 1.27× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 11,606.5 | 9,112.2 | 1.27× faster |
| Arguments: full dtype | 512 × 3, int64 | 790.0 | 620.0 | 1.27× faster |
| count nonzero | 16,384 values, packed bool | 645.5 | 506.5 | 1.27× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,356.0 | 1,064.0 | 1.27× faster |
| log2 | 1,024 elements | 3,912.7 | 3,069.2 | 1.27× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 212,679.8 | 166,689.3 | 1.28× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 5,672.7 | 4,445.5 | 1.28× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 6,163.6 | 4,827.3 | 1.28× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 57,300.3 | 44,866.7 | 1.28× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 36,466.7 | 28,533.3 | 1.28× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 10,553.9 | 8,243.8 | 1.28× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 53,100.0 | 41,466.7 | 1.28× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 43,100.0 | 33,566.7 | 1.28× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 10,809.4 | 8,414.5 | 1.28× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 700.0 | 1.29× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,842.0 | 5,320.5 | 1.29× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,352.0 | 1,048.0 | 1.29× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,152.0 | 892.0 | 1.29× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,550.0 | 1,200.0 | 1.29× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,436.9 | 1,111.0 | 1.29× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 412.0 | 318.5 | 1.29× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 3,733.2 | 2,885.7 | 1.29× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 10,142.1 | 7,838.5 | 1.29× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 434.7 | 336.0 | 1.29× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 37,033.3 | 28,600.0 | 1.29× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 51,733.3 | 39,900.0 | 1.30× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 5,527.3 | 4,254.5 | 1.30× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 51,666.7 | 39,766.7 | 1.30× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 3,558.3 | 2,737.5 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| Arguments: astype copy | 512 × 3, float64 | 130.0 | 100.0 | 1.30× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 45,599.3 | 34,985.0 | 1.30× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 5,600.0 | 4,290.9 | 1.31× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 40,066.7 | 30,700.0 | 1.31× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 228,633.3 | 174,766.7 | 1.31× faster |
| isclose | 128 × 128, strided int64, broadcast column | 41,409.0 | 31,594.2 | 1.31× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 3,645.8 | 2,779.2 | 1.31× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 6,218.2 | 4,736.4 | 1.31× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 410.0 | 311.5 | 1.32× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 4,100.0 | 1.32× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 48,233.3 | 36,566.7 | 1.32× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 6,572.7 | 4,981.8 | 1.32× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,677.0 | 5,058.5 | 1.32× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 400.0 | 303.0 | 1.32× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,426.6 | 2,595.3 | 1.32× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 6,318.2 | 4,781.8 | 1.32× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 27,000.0 | 20,433.3 | 1.32× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,440.0 | 10,160.0 | 1.32× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,661.8 | 2,767.8 | 1.32× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,535.7 | 2,670.5 | 1.32× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,110,120.0 | 837,820.0 | 1.33× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,639.7 | 7,275.0 | 1.33× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 6,018.2 | 4,536.4 | 1.33× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,500.0 | 6,400.0 | 1.33× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 3,863.6 | 2,909.1 | 1.33× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 3,881.8 | 2,918.2 | 1.33× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 391,340.0 | 293,740.0 | 1.33× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 634.5 | 476.0 | 1.33× faster |
| in-place true divide | 1,024 elements | 1,200.0 | 900.0 | 1.33× faster |
| Arguments: array copy | 8 × 3, float64 | 79.0 | 59.3 | 1.33× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 624.8 | 468.5 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,067.3 | 799.5 | 1.33× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 406.5 | 304.5 | 1.33× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 320.8 | 239.8 | 1.34× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,561.3 | 2,661.0 | 1.34× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 6,827.3 | 5,100.0 | 1.34× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 992,280.0 | 740,980.0 | 1.34× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 3,490.0 | 2,604.0 | 1.34× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 20,200.0 | 15,066.7 | 1.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,087.0 | 810.8 | 1.34× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,420,160.2 | 1,058,780.2 | 1.34× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 393,200.0 | 293,140.0 | 1.34× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,055.1 | 2,276.6 | 1.34× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 156.5 | 116.5 | 1.34× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 2,233.3 | 1,661.9 | 1.34× faster |
| float64 | scalar 1,024 | 80.7 | 60.0 | 1.35× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,969.5 | 5,921.5 | 1.35× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,075,240.2 | 798,220.0 | 1.35× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 10,184.8 | 7,548.8 | 1.35× faster |
| float64 | scalar 3 | 68.5 | 50.7 | 1.35× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 10,390.6 | 7,688.3 | 1.35× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,560.0 | 1,154.0 | 1.35× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,900.0 | 6,581.8 | 1.35× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 7,962.5 | 5,887.5 | 1.35× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,070,860.0 | 790,960.2 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 80.0 | 59.0 | 1.36× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 144.0 | 106.0 | 1.36× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 908.0 | 668.2 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,700.0 | 6,400.0 | 1.36× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,001,040.2 | 735,580.2 | 1.36× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 280.0 | 205.0 | 1.37× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 405.0 | 296.5 | 1.37× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,750.5 | 2,745.5 | 1.37× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 265,520.2 | 194,220.0 | 1.37× faster |
| Array method: ravel | 1,024 elements | 71.6 | 52.4 | 1.37× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 27,033.3 | 19,766.7 | 1.37× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 6,072.7 | 4,436.4 | 1.37× faster |
| Array method: ravel | 3 elements | 72.2 | 52.8 | 1.37× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 189,291.0 | 138,157.0 | 1.37× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,001.5 | 730.8 | 1.37× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 9,062.5 | 6,600.0 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.37× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.37× faster |
| Arguments: empty dtype | 512 × 3, int64 | 220.0 | 160.0 | 1.37× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.37× faster |
| Arguments: ones dtype | 512 × 3, int64 | 770.0 | 560.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 10,877.0 | 7,905.5 | 1.38× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,609.1 | 6,254.5 | 1.38× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 1,048,067.0 | 761,266.7 | 1.38× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 409.5 | 297.0 | 1.38× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 6,766.5 | 4,905.0 | 1.38× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,127,960.0 | 817,500.0 | 1.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,800.0 | 4,200.0 | 1.38× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 8,927.3 | 6,463.6 | 1.38× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 107,256.0 | 77,568.0 | 1.38× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 2,495.8 | 1,804.2 | 1.38× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 2,990.5 | 2,160.5 | 1.38× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,300.0 | 1.38× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,300.0 | 1.38× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 970.0 | 700.0 | 1.39× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,123,100.2 | 808,980.0 | 1.39× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,224.0 | 5,923.0 | 1.39× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,504.8 | 3,242.0 | 1.39× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 291.3 | 209.3 | 1.39× faster |
| Array method: reshape | 3 elements | 112.3 | 80.7 | 1.39× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,000.0 | 2,866.7 | 1.40× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,340.0 | 960.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,057.0 | 2,182.8 | 1.40× faster |
| Arguments: full like dtype | 512 × 3, int64 | 900.0 | 640.0 | 1.41× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,357.5 | 5,230.0 | 1.41× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 8,409.1 | 5,972.7 | 1.41× faster |
| where(condition): 1d | 8 elements | 240.0 | 170.0 | 1.41× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,172.3 | 3,660.3 | 1.41× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,134,020.2 | 802,220.2 | 1.41× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 1,200.0 | 1.42× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 3,966.7 | 2,800.0 | 1.42× faster |
| Arguments: interp boundaries | 512 elements | 1,590.0 | 1,120.0 | 1.42× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 365.0 | 257.0 | 1.42× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,990.9 | 4,218.2 | 1.42× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 8,362.5 | 5,887.5 | 1.42× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,245.5 | 5,800.0 | 1.42× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 43,933.3 | 30,900.0 | 1.42× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 26,966.7 | 18,966.7 | 1.42× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 286.0 | 200.8 | 1.42× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,196.5 | 3,641.7 | 1.43× faster |
| Arguments: ravel multi index modes | 8 elements | 507.5 | 355.5 | 1.43× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 27,033.3 | 18,933.3 | 1.43× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 32,666.7 | 22,866.7 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,989.5 | 2,091.0 | 1.43× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 322.8 | 225.8 | 1.43× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 752.5 | 526.0 | 1.43× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 10,743.5 | 7,508.3 | 1.43× faster |
| exp | 1,024 elements | 3,356.0 | 2,341.7 | 1.43× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 30,433.3 | 21,233.3 | 1.43× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 14,580.3 | 10,164.3 | 1.43× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 8,412.5 | 5,862.5 | 1.43× faster |
| integer multiply | 1,024 elements, int64 | 515.8 | 359.4 | 1.44× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 321.3 | 223.8 | 1.44× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,405.0 | 5,151.5 | 1.44× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 173,685.0 | 120,827.2 | 1.44× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 266,220.0 | 185,100.0 | 1.44× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 30,333.3 | 21,033.3 | 1.44× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 30,333.3 | 21,033.3 | 1.44× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 30,400.0 | 21,066.7 | 1.44× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 262.0 | 181.2 | 1.45× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,130.0 | 780.0 | 1.45× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 53,540.0 | 36,920.0 | 1.45× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 3,466.7 | 2,387.5 | 1.45× faster |
| Contour: column slice add | 1,000 × 2, float64 | 661.5 | 455.0 | 1.45× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 303.2 | 208.5 | 1.45× faster |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 13,805.5 | 9,473.8 | 1.46× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 23,566.7 | 16,166.7 | 1.46× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 2,291.7 | 1,570.8 | 1.46× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 41,100.0 | 28,166.7 | 1.46× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 3,204.2 | 2,195.8 | 1.46× faster |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 13,726.5 | 9,404.8 | 1.46× faster |
| Output reuse: argmin **Below 2.0×** | 512 × 3, float64 | 1,829.5 | 1,253.2 | 1.46× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 3,291.7 | 2,254.2 | 1.46× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,115.4 | 763.1 | 1.46× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 3,475.0 | 2,375.0 | 1.46× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 1,077,167.0 | 735,166.7 | 1.47× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 8,762.5 | 5,975.0 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,591.8 | 1,767.2 | 1.47× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,900.0 | 8,790.9 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,736.3 | 1,181.2 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,642.6 | 1,797.3 | 1.47× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 16,866.7 | 11,466.7 | 1.47× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,690.7 | 35,136.0 | 1.47× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 267,500.0 | 181,760.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| zeros | 1,024 elements | 162.0 | 109.8 | 1.47× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 725.0 | 491.5 | 1.48× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 22,966.7 | 15,566.7 | 1.48× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 2,295.8 | 1,554.2 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,509.8 | 1,021.5 | 1.48× faster |
| where(condition): 2d | 8 × 2 | 370.0 | 250.0 | 1.48× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 4,237.5 | 2,862.5 | 1.48× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 7,299.0 | 4,928.0 | 1.48× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 1,215.0 | 820.0 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 48,866.7 | 32,966.7 | 1.48× faster |
| minimum | 1,024 elements | 392.1 | 264.4 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,589.1 | 1,069.5 | 1.49× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 39,666.7 | 26,633.3 | 1.49× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 262.5 | 176.2 | 1.49× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 56,200.0 | 37,700.0 | 1.49× faster |
| where | 1,024 elements | 958.8 | 642.7 | 1.49× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 788.5 | 528.5 | 1.49× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 593.7 | 397.7 | 1.49× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 3,658.3 | 2,450.0 | 1.49× faster |
| rint | 1,024 elements | 342.7 | 229.3 | 1.50× faster |
| Array method: astype | 1,024 elements | 377.3 | 252.2 | 1.50× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,200.0 | 1.50× faster |
| in-place bitwise and | 3 elements | 900.0 | 600.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| in-place add | 3 elements | 900.0 | 600.0 | 1.50× faster |
| in-place floor divide | 3 elements | 900.0 | 600.0 | 1.50× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 3,662.5 | 2,441.7 | 1.50× faster |
| sqrt | 1,024 elements | 500.6 | 333.7 | 1.50× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 16,766.7 | 11,166.7 | 1.50× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 3,604.2 | 2,400.0 | 1.50× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 386.0 | 257.0 | 1.50× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 16,866.7 | 11,200.0 | 1.51× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 4,237.5 | 2,812.6 | 1.51× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 3,775.0 | 2,504.2 | 1.51× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 579.8 | 384.5 | 1.51× faster |
| integer negative | 1,024 elements, int64 | 327.8 | 217.4 | 1.51× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 249.8 | 165.5 | 1.51× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 49,100.0 | 32,533.3 | 1.51× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 19,933.3 | 13,200.0 | 1.51× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 55,200.0 | 36,533.3 | 1.51× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 13,872.7 | 9,163.6 | 1.51× faster |
| isclose | 128 × 128, strided float64, broadcast column | 40,450.5 | 26,702.0 | 1.51× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 2,030.0 | 1,340.0 | 1.51× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 55,880.2 | 36,840.0 | 1.52× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 27,733.3 | 18,266.7 | 1.52× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 107,434.0 | 70,744.0 | 1.52× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 23,200.0 | 15,266.7 | 1.52× faster |
| sqrt out **Below 2.0×** | 512 elements | 380.0 | 250.0 | 1.52× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 395.5 | 260.0 | 1.52× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 11,511.8 | 7,565.8 | 1.52× faster |
| Arguments: tobytes order | 512 × 3, float64 | 670.0 | 440.0 | 1.52× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 753.5 | 494.5 | 1.52× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 1,167,700.0 | 765,933.7 | 1.52× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 383.5 | 251.5 | 1.52× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 379.0 | 248.5 | 1.53× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 60,600.0 | 39,733.3 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,511.3 | 990.6 | 1.53× faster |
| Arguments: empty dtype | 8 × 3, int64 | 159.0 | 104.0 | 1.53× faster |
| in-place multiply | 1,024 elements | 1,300.0 | 850.0 | 1.53× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 19,933.3 | 13,033.3 | 1.53× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 17,033.3 | 11,133.3 | 1.53× faster |
| squared length | 16,384 values, stepped bool | 4,307.7 | 2,810.5 | 1.53× faster |
| square | 1,024 elements | 350.7 | 228.5 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 27,433.3 | 17,866.7 | 1.54× faster |
| trunc | 1,024 elements | 345.0 | 224.5 | 1.54× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 3,733.3 | 2,429.2 | 1.54× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 784.0 | 510.0 | 1.54× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 815.0 | 530.0 | 1.54× faster |
| integer operator.multiply | 1,024 elements, int64 | 543.1 | 353.0 | 1.54× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 4,580.3 | 2,974.3 | 1.54× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 382.0 | 248.0 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,598.8 | 1,037.9 | 1.54× faster |
| hypot | 1,024 elements | 4,231.8 | 2,744.5 | 1.54× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 364.0 | 236.0 | 1.54× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 60,633.3 | 39,300.0 | 1.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,750.0 | 1.54× faster |
| mean: empty rows | 10,000 elements | 5,954.0 | 3,855.7 | 1.54× faster |
| allclose | 128 × 128, strided float64, broadcast column | 41,669.2 | 26,983.2 | 1.54× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 7,118.2 | 4,609.1 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 27,233.3 | 17,633.3 | 1.54× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 763.0 | 494.0 | 1.54× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 389.5 | 252.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,514.8 | 980.1 | 1.55× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 242.7 | 157.0 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,721.9 | 1,113.3 | 1.55× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 384.0 | 248.0 | 1.55× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 389.5 | 251.5 | 1.55× faster |
| floor | 1,024 elements | 338.7 | 218.6 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,512.5 | 975.8 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 10,828.6 | 6,985.7 | 1.55× faster |
| Contour: isfinite all | 10,000 elements | 1,575.0 | 1,015.0 | 1.55× faster |
| negative | 1,024 elements | 341.4 | 220.0 | 1.55× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 298.4 | 192.2 | 1.55× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 3,645.8 | 2,345.8 | 1.55× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 422.7 | 271.8 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 49,366.7 | 31,666.7 | 1.56× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 27,866.7 | 17,866.7 | 1.56× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 390.0 | 250.0 | 1.56× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 356.0 | 228.0 | 1.56× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 394.5 | 252.5 | 1.56× faster |
| sin out **Below 2.0×** | 8 elements | 250.0 | 160.0 | 1.56× faster |
| Array method: astype | 3 elements | 172.3 | 110.3 | 1.56× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,061.0 | 15,395.2 | 1.56× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,081.8 | 9,009.1 | 1.56× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 402.5 | 257.0 | 1.57× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 239.5 | 152.8 | 1.57× faster |
| ceil | 1,024 elements | 341.5 | 217.6 | 1.57× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 18,466.7 | 11,766.7 | 1.57× faster |
| nvarray | 1,024 elements | 160.2 | 102.0 | 1.57× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 3,850.0 | 2,450.0 | 1.57× faster |
| in-place add | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place subtract | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| absolute | 1,024 elements | 344.0 | 218.8 | 1.57× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 404.5 | 257.0 | 1.57× faster |
| iterable | 1,024 elements | 84.2 | 53.5 | 1.57× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 19,560.0 | 12,400.0 | 1.58× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 32,733.3 | 20,733.3 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,900.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,900.0 | 1.58× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 19,166.7 | 12,133.3 | 1.58× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 395.0 | 250.0 | 1.58× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 59,900.0 | 37,900.0 | 1.58× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 485.3 | 307.0 | 1.58× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 830.0 | 525.0 | 1.58× faster |
| abs | 1,024 elements | 343.1 | 217.0 | 1.58× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 3,947.6 | 2,495.2 | 1.58× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 32,700.0 | 20,666.7 | 1.58× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 60,000.0 | 37,900.0 | 1.58× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 1,710.0 | 1,080.0 | 1.58× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 257.8 | 162.8 | 1.58× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 9,820.0 | 6,190.0 | 1.59× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 12,083.3 | 7,616.7 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,708.6 | 1,076.6 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,777.0 | 1,119.5 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,736.4 | 5,500.0 | 1.59× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 27,666.7 | 17,400.0 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,804.3 | 1,133.6 | 1.59× faster |
| prod | 1,024 elements | 1,726.0 | 1,084.0 | 1.59× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 27,500.0 | 17,266.7 | 1.59× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 25,674.0 | 16,110.0 | 1.59× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,900.0 | 8,709.1 | 1.60× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 372.0 | 233.0 | 1.60× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 380.0 | 238.0 | 1.60× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 380.0 | 238.0 | 1.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 9,630.0 | 6,030.0 | 1.60× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 763.5 | 478.0 | 1.60× faster |
| unravel index | 1,024 elements | 1,680.2 | 1,051.8 | 1.60× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 880.0 | 550.0 | 1.60× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 27,200.0 | 17,000.0 | 1.60× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,500.0 | 1.60× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 12,083.3 | 7,550.0 | 1.60× faster |
| Arguments: ones like shape | 512 × 3, float64 | 850.0 | 530.0 | 1.60× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 19,860.0 | 12,380.0 | 1.60× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,265.3 | 2,657.3 | 1.61× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 9,705.0 | 6,035.0 | 1.61× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 386.0 | 240.0 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 85,033.3 | 52,833.3 | 1.61× faster |
| signbit | 1,024 elements | 289.0 | 179.0 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 16,966.7 | 10,500.0 | 1.62× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,184.2 | 1,350.9 | 1.62× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 3,395.8 | 2,100.0 | 1.62× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 54,400.0 | 33,633.3 | 1.62× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 2,562.5 | 1,583.3 | 1.62× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 408.0 | 252.0 | 1.62× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,054.0 | 650.8 | 1.62× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 17,133.3 | 10,566.7 | 1.62× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,720.0 | 1,060.0 | 1.62× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 27,533.3 | 16,966.7 | 1.62× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 600.8 | 369.9 | 1.62× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 16,900.0 | 10,400.0 | 1.62× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 800.0 | 1.63× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 16,700.0 | 10,266.7 | 1.63× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 6,985.7 | 4,285.7 | 1.63× faster |
| squared length | 128 values, stepped bool | 154.5 | 94.7 | 1.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,900.0 | 1.63× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 266,540.0 | 163,300.0 | 1.63× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 48,700.0 | 29,833.3 | 1.63× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 2,909.1 | 1,781.8 | 1.63× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 4,900.0 | 3,000.0 | 1.63× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 379.0 | 232.0 | 1.63× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 3,941.7 | 2,412.5 | 1.63× faster |
| iterable | 3 elements | 74.7 | 45.7 | 1.63× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 340.0 | 208.0 | 1.63× faster |
| integer operator.negative | 1,024 elements, int64 | 344.3 | 210.5 | 1.64× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 55,066.7 | 33,666.7 | 1.64× faster |
| integer minimum | 1,024 elements, int64 | 371.8 | 227.3 | 1.64× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 411.5 | 251.5 | 1.64× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 550.0 | 1.64× faster |
| in-place multiply | 3 elements | 900.0 | 550.0 | 1.64× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 550.0 | 1.64× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 360.0 | 220.0 | 1.64× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,157.1 | 2,538.1 | 1.64× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 389.0 | 237.0 | 1.64× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 174,884.7 | 106,513.5 | 1.64× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 84,533.3 | 51,466.7 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,809.4 | 1,101.6 | 1.64× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 6,936.4 | 4,218.2 | 1.64× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 3,175.0 | 1,929.2 | 1.65× faster |
| Contour: same column | 10,000 × 2, float64 | 140.0 | 85.0 | 1.65× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 49,733.3 | 30,166.7 | 1.65× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 9,372.7 | 5,681.8 | 1.65× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,545.5 | 4,572.7 | 1.65× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 8,836.4 | 5,354.5 | 1.65× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 621.1 | 376.2 | 1.65× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 407.0 | 246.5 | 1.65× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 345.0 | 1.65× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 366.0 | 221.5 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 81,800.0 | 49,500.0 | 1.65× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,018.2 | 4,245.5 | 1.65× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 624.2 | 377.3 | 1.65× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,581.8 | 4,581.8 | 1.65× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 3,262.5 | 1,970.8 | 1.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,900.0 | 1,750.0 | 1.66× faster |
| maximum | 1,024 elements | 425.2 | 256.3 | 1.66× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 18,124.0 | 10,924.2 | 1.66× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 353.5 | 213.0 | 1.66× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 336.5 | 202.8 | 1.66× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 52,833.3 | 31,766.7 | 1.66× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 17,133.3 | 10,300.0 | 1.66× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 469.2 | 282.0 | 1.66× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 7,371.4 | 4,428.6 | 1.66× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 3,183.3 | 1,908.3 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 364.5 | 218.5 | 1.67× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 2,881.8 | 1,727.3 | 1.67× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 27,133.3 | 16,233.3 | 1.67× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 17,000.0 | 10,166.7 | 1.67× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 84,900.0 | 50,700.0 | 1.67× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 7,022.7 | 4,192.5 | 1.68× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,850.0 | 1.68× faster |
| integer maximum | 1,024 elements, int64 | 377.2 | 225.0 | 1.68× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 373.5 | 222.5 | 1.68× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 3,625.0 | 2,158.3 | 1.68× faster |
| full | 1,024 elements | 590.5 | 351.5 | 1.68× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 389.0 | 231.5 | 1.68× faster |
| arange: bool | 1 elements | 166.0 | 98.7 | 1.68× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 748.8 | 445.2 | 1.68× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,554.5 | 4,490.9 | 1.68× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 405.5 | 241.0 | 1.68× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 11,983.3 | 7,116.7 | 1.68× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 405.0 | 240.5 | 1.68× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,009.5 | 2,381.0 | 1.68× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,090.0 | 2,428.5 | 1.68× faster |
| arange: integer step float dtype | 576 elements | 408.5 | 242.5 | 1.68× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 398.5 | 236.5 | 1.68× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 50,833.3 | 30,166.7 | 1.69× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 389.5 | 231.0 | 1.69× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 427.2 | 253.3 | 1.69× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 170.0 | 100.8 | 1.69× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 11,983.3 | 7,100.0 | 1.69× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,003.5 | 1,778.5 | 1.69× faster |
| multiply | 1,024 elements | 395.2 | 233.9 | 1.69× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 383,500.0 | 226,960.0 | 1.69× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 155,046.0 | 91,660.0 | 1.69× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 17,100.0 | 10,100.0 | 1.69× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 127,166.7 | 75,100.0 | 1.69× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 182,796.0 | 107,929.0 | 1.69× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 155,674.0 | 91,908.0 | 1.69× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 305.0 | 180.0 | 1.69× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 3,383.3 | 1,995.8 | 1.70× faster |
| integer less | 1,024 elements, int64 | 333.4 | 196.6 | 1.70× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 84,666.7 | 49,900.0 | 1.70× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 178,679.7 | 105,185.0 | 1.70× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 246.0 | 144.5 | 1.70× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 27,933.3 | 16,400.0 | 1.70× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 383.5 | 225.0 | 1.70× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 410.0 | 240.5 | 1.70× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,900.0 | 1,700.0 | 1.71× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,081.7 | 2,392.7 | 1.71× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 593.7 | 348.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 674.2 | 394.8 | 1.71× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 5,150.0 | 3,012.5 | 1.71× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 356.5 | 208.5 | 1.71× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 809.5 | 473.0 | 1.71× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 832,440.0 | 486,320.0 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 19,633.3 | 11,466.7 | 1.71× faster |
| subtract | 1,024 elements | 400.8 | 234.0 | 1.71× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 398.0 | 232.0 | 1.72× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 378.5 | 220.5 | 1.72× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 670.0 | 390.0 | 1.72× faster |
| add | 1,024 elements | 402.8 | 234.2 | 1.72× faster |
| integer power | 3 elements, int64 | 190.3 | 110.6 | 1.72× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 406.0 | 236.0 | 1.72× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 7,162.5 | 4,162.5 | 1.72× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 8,475.0 | 4,925.0 | 1.72× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 187.4 | 108.8 | 1.72× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 5,987.5 | 3,475.0 | 1.72× faster |
| Output reuse: round **Below 2.0×** | 512 × 3, float64 | 610.0 | 354.0 | 1.72× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 7,175.0 | 4,162.5 | 1.72× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 7,175.0 | 4,162.5 | 1.72× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,112.3 | 644.6 | 1.73× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,390.0 | 805.0 | 1.73× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 342.0 | 198.0 | 1.73× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 7,212.5 | 4,175.0 | 1.73× faster |
| sinh | 3 elements | 207.0 | 119.7 | 1.73× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 336.0 | 194.3 | 1.73× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 381.0 | 220.0 | 1.73× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 7,187.5 | 4,150.0 | 1.73× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 7,187.5 | 4,150.0 | 1.73× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 7,187.5 | 4,150.0 | 1.73× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 19,430.0 | 11,210.0 | 1.73× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 414.5 | 239.0 | 1.73× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 28,333.3 | 16,333.3 | 1.73× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 5,312.5 | 3,062.5 | 1.73× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 385.5 | 222.0 | 1.74× faster |
| left shift | 1,024 elements | 481.9 | 277.5 | 1.74× faster |
| isinf | 1,024 elements | 315.0 | 181.3 | 1.74× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 7,212.5 | 4,150.0 | 1.74× faster |
| Array method: copy | 1,024 elements | 268.2 | 154.3 | 1.74× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 16,933.3 | 9,733.3 | 1.74× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,700.0 | 2,700.0 | 1.74× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 383.0 | 220.0 | 1.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 615.0 | 353.2 | 1.74× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 414.5 | 238.0 | 1.74× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,176.2 | 1,249.2 | 1.74× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 8,500.0 | 4,875.0 | 1.74× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,392.5 | 1,944.0 | 1.75× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 454.2 | 260.0 | 1.75× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 415.0 | 237.5 | 1.75× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 280.0 | 160.0 | 1.75× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 434.0 | 248.0 | 1.75× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 434.0 | 248.0 | 1.75× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 168,735.7 | 96,265.7 | 1.75× faster |
| empty | 1,024 elements | 122.5 | 69.9 | 1.75× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,560.0 | 1,460.0 | 1.75× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 338.0 | 192.7 | 1.75× faster |
| arange: bool | 2 elements | 173.7 | 99.0 | 1.76× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 9,464.0 | 5,392.0 | 1.76× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,025.0 | 5,137.5 | 1.76× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 390.0 | 222.0 | 1.76× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 27,533.3 | 15,666.7 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,900.0 | 1,650.0 | 1.76× faster |
| integer abs | 1,024 elements, int64 | 388.5 | 221.0 | 1.76× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,418.2 | 4,218.2 | 1.76× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 19,233.3 | 10,933.3 | 1.76× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 8,975.0 | 5,100.0 | 1.76× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 380.5 | 216.0 | 1.76× faster |
| integer absolute | 1,024 elements, int64 | 390.5 | 221.6 | 1.76× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 126,900.0 | 71,966.7 | 1.76× faster |
| integer greater | 1,024 elements, int64 | 349.1 | 198.0 | 1.76× faster |
| Arguments: ravel multi index modes | 512 elements | 1,940.0 | 1,100.0 | 1.76× faster |
| integer less equal | 1,024 elements, int64 | 350.0 | 198.4 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| integer equal | 1,024 elements, int64 | 349.0 | 197.5 | 1.77× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 84,200.0 | 47,566.7 | 1.77× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,261.4 | 1,277.2 | 1.77× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 367.0 | 207.2 | 1.77× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 390.5 | 220.5 | 1.77× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 260,940.0 | 147,340.0 | 1.77× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 414.0 | 233.7 | 1.77× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 356.5 | 201.0 | 1.77× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 440.0 | 248.0 | 1.77× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,725.5 | 1,535.0 | 1.78× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 273.4 | 153.9 | 1.78× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 333.2 | 187.5 | 1.78× faster |
| integer add | 1,024 elements, int64 | 409.1 | 230.2 | 1.78× faster |
| less | 1,024 elements | 354.0 | 199.1 | 1.78× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 286.3 | 161.0 | 1.78× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 332.0 | 186.5 | 1.78× faster |
| integer positive | 1,024 elements, int64 | 380.7 | 213.7 | 1.78× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,936.4 | 2,209.1 | 1.78× faster |
| arcsinh | 3 elements | 200.2 | 112.3 | 1.78× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 10,585.7 | 5,928.6 | 1.79× faster |
| greater equal | 1,024 elements | 357.4 | 200.2 | 1.79× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 5,137.5 | 2,875.0 | 1.79× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 299.0 | 167.2 | 1.79× faster |
| log1p | 3 elements | 236.0 | 132.0 | 1.79× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 318.8 | 178.2 | 1.79× faster |
| bitwise and | 1,024 elements | 411.3 | 229.7 | 1.79× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 10,871.4 | 6,071.4 | 1.79× faster |
| searchsorted | 1,024 elements | 7,720.5 | 4,308.0 | 1.79× faster |
| integer greater equal | 1,024 elements, int64 | 327.9 | 182.8 | 1.79× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,268.4 | 1,264.9 | 1.79× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 919.3 | 512.5 | 1.79× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 52,866.7 | 29,466.7 | 1.79× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 401.0 | 223.5 | 1.79× faster |
| right shift | 1,024 elements | 507.2 | 282.5 | 1.80× faster |
| integer subtract | 1,024 elements, int64 | 412.7 | 229.9 | 1.80× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 416.5 | 232.0 | 1.80× faster |
| greater | 1,024 elements | 358.8 | 199.9 | 1.80× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 252.7 | 140.8 | 1.80× faster |
| Arguments: full like shape | 512 × 3, float64 | 970.0 | 540.0 | 1.80× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 297.5 | 165.5 | 1.80× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 454.5 | 252.7 | 1.80× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 548.4 | 304.7 | 1.80× faster |
| in-place subtract | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place true divide | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place mod | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place bitwise or | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place bitwise xor | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place left shift | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place right shift | 3 elements | 900.0 | 500.0 | 1.80× faster |
| true divide | 1,024 elements | 418.5 | 232.5 | 1.80× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 37,333.3 | 20,733.3 | 1.80× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 482.3 | 267.7 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 466.5 | 259.0 | 1.80× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 128,333.3 | 71,233.3 | 1.80× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 931.5 | 517.0 | 1.80× faster |
| Arguments: astype dtype | 8 × 3, float64 | 169.0 | 93.8 | 1.80× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,905.7 | 1,611.8 | 1.80× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 261,640.0 | 145,080.0 | 1.80× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 170,122.0 | 94,228.0 | 1.81× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 276.6 | 153.1 | 1.81× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 177,745.5 | 98,393.5 | 1.81× faster |
| log10 | 3 elements | 201.5 | 111.5 | 1.81× faster |
| equal | 1,024 elements | 354.7 | 196.2 | 1.81× faster |
| divide | 1,024 elements | 420.4 | 232.6 | 1.81× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 386.0 | 213.5 | 1.81× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 467.0 | 258.3 | 1.81× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 148,932.2 | 82,355.2 | 1.81× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 84,400.0 | 46,666.7 | 1.81× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 149,656.5 | 82,727.7 | 1.81× faster |
| less equal | 1,024 elements | 357.9 | 197.8 | 1.81× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 5,950.0 | 3,287.5 | 1.81× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 149,060.0 | 82,357.0 | 1.81× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 362.0 | 200.0 | 1.81× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,514.3 | 2,490.5 | 1.81× faster |
| integer pow | 3 elements, int64 | 202.3 | 111.6 | 1.81× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 390.0 | 215.0 | 1.81× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 410.0 | 226.0 | 1.81× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 396.0 | 218.0 | 1.82× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 5,200.0 | 2,862.5 | 1.82× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 401.5 | 221.0 | 1.82× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,500.0 | 4,127.3 | 1.82× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 231.3 | 127.2 | 1.82× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 8,966.7 | 4,933.3 | 1.82× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 149,519.0 | 82,238.2 | 1.82× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 5,736.4 | 3,154.5 | 1.82× faster |
| bitwise or | 1,024 elements | 413.4 | 227.3 | 1.82× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 17,100.0 | 9,400.0 | 1.82× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 342.0 | 188.0 | 1.82× faster |
| full like | 1,024 elements | 678.3 | 372.8 | 1.82× faster |
| Column-major output: add | 16 × 8, float64, transposed | 263.0 | 144.5 | 1.82× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 11,314.3 | 6,214.3 | 1.82× faster |
| empty | 3 elements | 96.3 | 52.9 | 1.82× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 6,237.5 | 3,425.0 | 1.82× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 343.5 | 188.5 | 1.82× faster |
| Arguments: unravel index order | 8 coordinates, F order | 524.5 | 287.8 | 1.82× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 179,037.0 | 98,218.0 | 1.82× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 6,175.0 | 3,387.5 | 1.82× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 5,175.0 | 2,837.5 | 1.82× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 85,066.7 | 46,600.0 | 1.83× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 177,282.0 | 97,099.5 | 1.83× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,864.5 | 1,568.8 | 1.83× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 269,260.0 | 147,460.0 | 1.83× faster |
| invert | 1,024 elements | 394.2 | 215.9 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 558.2 | 305.5 | 1.83× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 6,814.3 | 3,728.6 | 1.83× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 403.0 | 220.5 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 603.1 | 329.7 | 1.83× faster |
| Contour: isfinite all | 4,096 elements | 877.1 | 479.2 | 1.83× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 385.5 | 210.5 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 552.3 | 301.6 | 1.83× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,890.9 | 7,036.5 | 1.83× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 182,246.2 | 99,438.0 | 1.83× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 606.2 | 330.5 | 1.83× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 516.0 | 281.3 | 1.83× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 252.0 | 137.3 | 1.84× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 344.5 | 187.5 | 1.84× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 928.0 | 504.7 | 1.84× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 673,400.0 | 366,100.0 | 1.84× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 223.5 | 121.5 | 1.84× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 402.0 | 218.5 | 1.84× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 5,312.5 | 2,887.5 | 1.84× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 224.5 | 122.0 | 1.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 662.0 | 359.7 | 1.84× faster |
| bitwise invert | 1,024 elements | 397.1 | 215.8 | 1.84× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 15,983.3 | 8,683.3 | 1.84× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,173.7 | 1,180.7 | 1.84× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 388.5 | 211.0 | 1.84× faster |
| integer operator.less | 1,024 elements, int64 | 347.4 | 188.6 | 1.84× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 226.2 | 122.7 | 1.84× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 16,066.7 | 8,700.0 | 1.85× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 16,066.7 | 8,700.0 | 1.85× faster |
| bitwise not | 1,024 elements | 398.4 | 215.7 | 1.85× faster |
| integer operator.equal | 1,024 elements, int64 | 352.8 | 191.0 | 1.85× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 84,033.3 | 45,466.7 | 1.85× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 180,270.0 | 97,531.7 | 1.85× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 30,933.3 | 16,733.3 | 1.85× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 417.0 | 225.5 | 1.85× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 270.5 | 146.2 | 1.85× faster |
| arange: integer step float dtype | 10,000 elements | 3,125.5 | 1,689.8 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 562.9 | 304.3 | 1.85× faster |
| Column-major output: square | 16 × 8, float64, transposed | 252.5 | 136.5 | 1.85× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 16,100.0 | 8,700.0 | 1.85× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 347.0 | 187.5 | 1.85× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 179,053.7 | 96,704.0 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| zeros | 3 elements | 99.0 | 53.5 | 1.85× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 408.5 | 220.5 | 1.85× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 127,400.0 | 68,766.7 | 1.85× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 1,638.6 | 884.2 | 1.85× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,112.5 | 3,837.5 | 1.85× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 348.5 | 188.0 | 1.85× faster |
| integer operator.less equal | 1,024 elements, int64 | 353.5 | 190.7 | 1.85× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 414.5 | 223.5 | 1.85× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,800.0 | 3,127.3 | 1.85× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 3,957.1 | 2,133.3 | 1.85× faster |
| ones | 1,024 elements | 643.5 | 346.8 | 1.86× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 408.2 | 220.0 | 1.86× faster |
| isfinite | 1,024 elements | 312.8 | 168.5 | 1.86× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 349.0 | 188.0 | 1.86× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 11,114.3 | 5,985.7 | 1.86× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 8,475.0 | 4,562.5 | 1.86× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 417.5 | 224.5 | 1.86× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 8,462.5 | 4,550.0 | 1.86× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 414.0 | 222.5 | 1.86× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 496.5 | 266.8 | 1.86× faster |
| expm1 | 3 elements | 236.0 | 126.8 | 1.86× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 5,890.9 | 3,163.6 | 1.86× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 588.5 | 316.0 | 1.86× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 26,135.0 | 14,030.5 | 1.86× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 7,185.7 | 3,857.1 | 1.86× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 178,930.2 | 96,030.0 | 1.86× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 812,620.2 | 436,120.0 | 1.86× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 410.0 | 220.0 | 1.86× faster |
| Array protocol: unpickle | 3 int64 elements | 1,703.7 | 913.4 | 1.87× faster |
| integer operator.positive | 1,024 elements, int64 | 384.8 | 206.3 | 1.87× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 264.0 | 141.5 | 1.87× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 84,133.3 | 45,066.7 | 1.87× faster |
| operator.left shift | 1,024 elements | 477.4 | 255.7 | 1.87× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 409.0 | 219.0 | 1.87× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 422.7 | 226.2 | 1.87× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 11,242.9 | 6,014.3 | 1.87× faster |
| operator.right shift | 1,024 elements | 508.5 | 272.0 | 1.87× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 126,766.7 | 67,766.7 | 1.87× faster |
| Column-major output: add | 16 × 8, int64, transposed | 293.5 | 156.8 | 1.87× faster |
| integer operator.absolute | 1,024 elements, int64 | 400.6 | 213.9 | 1.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 415.0 | 221.5 | 1.87× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 311.5 | 166.3 | 1.87× faster |
| sqrt out **Below 2.0×** | 8 elements | 225.0 | 120.0 | 1.88× faster |
| Output reuse: positive **Below 2.0×** | 512 × 3, float64 | 619.8 | 330.3 | 1.88× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,138.1 | 2,204.8 | 1.88× faster |
| integer operator.add | 1,024 elements, int64 | 415.3 | 221.1 | 1.88× faster |
| arcsin | 3 elements | 231.0 | 123.0 | 1.88× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,823.7 | 1,503.5 | 1.88× faster |
| integer operator.greater | 1,024 elements, int64 | 352.6 | 187.7 | 1.88× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 8,862.5 | 4,712.5 | 1.88× faster |
| Array protocol: iter | 1,024 int64 elements | 15,859.0 | 8,432.6 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 597.3 | 317.6 | 1.88× faster |
| variable-count repeat | 512 elements, float64, contiguous | 7,900.0 | 4,200.0 | 1.88× faster |
| variable-count repeat | 512 elements, int64, contiguous | 7,900.0 | 4,200.0 | 1.88× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 182,398.2 | 96,938.5 | 1.88× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 68,660.0 | 36,480.0 | 1.88× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 271.5 | 144.2 | 1.88× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| integer operator.subtract | 1,024 elements, int64 | 417.5 | 221.8 | 1.88× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,620.0 | 860.0 | 1.88× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,836.4 | 2,036.4 | 1.88× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 6,971.4 | 3,700.0 | 1.88× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 450.5 | 239.0 | 1.88× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 6,150.0 | 3,262.5 | 1.89× faster |
| isfinite | 3 elements | 197.0 | 104.5 | 1.89× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 378.0 | 200.5 | 1.89× faster |
| Arguments: empty like shape | 8 × 3, float64 | 205.5 | 109.0 | 1.89× faster |
| Arguments: transpose axes | 512 × 3, float64 | 330.0 | 175.0 | 1.89× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 728.0 | 386.0 | 1.89× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 26,231.5 | 13,907.0 | 1.89× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,168.4 | 1,149.1 | 1.89× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 542.2 | 287.2 | 1.89× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 438.0 | 232.0 | 1.89× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 84,900.0 | 44,966.7 | 1.89× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 221.0 | 117.0 | 1.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 412.3 | 218.2 | 1.89× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 3,863.6 | 2,045.5 | 1.89× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 269.7 | 142.7 | 1.89× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 379.0 | 200.5 | 1.89× faster |
| integer operator.greater equal | 1,024 elements, int64 | 355.8 | 188.2 | 1.89× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 30,833.3 | 16,300.0 | 1.89× faster |
| Array protocol: reversed | 1,024 int64 elements | 16,394.0 | 8,665.1 | 1.89× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 221.0 | 116.7 | 1.89× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,839.7 | 971.8 | 1.89× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 85,833.3 | 45,333.3 | 1.89× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 115,198.0 | 60,836.0 | 1.89× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 11,342.9 | 5,985.7 | 1.89× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 201,680.0 | 106,400.0 | 1.90× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 179.2 | 94.5 | 1.90× faster |
| log | 3 elements | 198.2 | 104.5 | 1.90× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 3,863.6 | 2,036.4 | 1.90× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 310.2 | 163.5 | 1.90× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 294,440.0 | 155,080.0 | 1.90× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 6,387.5 | 3,362.5 | 1.90× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 259.0 | 136.3 | 1.90× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,000.0 | 3,154.5 | 1.90× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 178,562.5 | 93,878.7 | 1.90× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 413.0 | 217.0 | 1.90× faster |
| arctan | 3 elements | 197.5 | 103.7 | 1.90× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,457.1 | 6,542.9 | 1.90× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 316.7 | 166.3 | 1.91× faster |
| size | 1,024 elements | 121.0 | 63.5 | 1.91× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 295,340.0 | 154,880.0 | 1.91× faster |
| integer operator.invert | 1,024 elements, int64 | 400.1 | 209.7 | 1.91× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 5,391.7 | 2,825.0 | 1.91× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 336,240.0 | 176,100.0 | 1.91× faster |
| nvarray | 3 elements | 105.4 | 55.2 | 1.91× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 402.2 | 210.5 | 1.91× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 587.5 | 307.4 | 1.91× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 23,740.0 | 12,420.0 | 1.91× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 7,400.0 | 3,871.4 | 1.91× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,636,660.0 | 856,240.2 | 1.91× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 284.5 | 148.8 | 1.91× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 180,986.5 | 94,620.0 | 1.91× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 242.5 | 126.8 | 1.91× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 827,140.0 | 432,260.0 | 1.91× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,038.1 | 2,109.5 | 1.91× faster |
| around.decimals | 1,024 elements | 1,766.0 | 922.3 | 1.91× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 600.0 | 1.92× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 558.6 | 291.4 | 1.92× faster |
| exp | 3 elements | 226.7 | 118.3 | 1.92× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 17,133.3 | 8,933.3 | 1.92× faster |
| arange: fractional step | 10,000 elements | 3,114.2 | 1,623.7 | 1.92× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 179,259.5 | 93,451.7 | 1.92× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 275.8 | 143.7 | 1.92× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 247.5 | 129.0 | 1.92× faster |
| variable-count repeat | 512 elements, float64, reversed | 8,250.0 | 4,300.0 | 1.92× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 425.3 | 221.5 | 1.92× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 8,966.7 | 4,666.7 | 1.92× faster |
| log2 | 3 elements | 199.5 | 103.7 | 1.92× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 404.0 | 210.0 | 1.92× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 360.8 | 187.5 | 1.92× faster |
| power | 3 elements | 233.6 | 121.3 | 1.92× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 3,754.2 | 1,950.0 | 1.93× faster |
| not equal | 1,024 elements | 378.9 | 196.8 | 1.93× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,405.1 | 1,768.4 | 1.93× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,661,180.2 | 862,660.0 | 1.93× faster |
| integer not equal | 1,024 elements, int64 | 383.1 | 198.9 | 1.93× faster |
| Array method: flatten | 1,024 elements | 286.5 | 148.7 | 1.93× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,400.0 | 1.93× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 326.5 | 169.2 | 1.93× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 410.0 | 212.5 | 1.93× faster |
| variable-count repeat | 512 elements, int64, reversed | 8,200.0 | 4,250.0 | 1.93× faster |
| operator.xor | 1,024 elements | 422.6 | 219.0 | 1.93× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 387.0 | 200.5 | 1.93× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 430.5 | 223.0 | 1.93× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 87,066.7 | 45,100.0 | 1.93× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,128.6 | 2,138.1 | 1.93× faster |
| count nonzero | 3 elements | 161.7 | 83.8 | 1.93× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 62,657.5 | 32,419.5 | 1.93× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,296.5 | 1,187.7 | 1.93× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 296.1 | 153.1 | 1.93× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 2,980.2 | 1,540.5 | 1.93× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 228,100.0 | 117,880.0 | 1.94× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 201,140.0 | 103,940.0 | 1.94× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,897,720.2 | 980,020.2 | 1.94× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 285.0 | 147.0 | 1.94× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 248.7 | 128.2 | 1.94× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 226.5 | 116.7 | 1.94× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 3,760.0 | 1,938.0 | 1.94× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 28,200.0 | 14,533.3 | 1.94× faster |
| pow | 3 elements | 237.2 | 122.2 | 1.94× faster |
| Contour: same column | 1,000 × 2, float64 | 115.5 | 59.5 | 1.94× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 1,816.7 | 935.5 | 1.94× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 681.8 | 351.0 | 1.94× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,187.0 | 5,243.5 | 1.94× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 387.2 | 199.3 | 1.94× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 28,433.3 | 14,600.0 | 1.95× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 390.5 | 200.5 | 1.95× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 330.7 | 169.7 | 1.95× faster |
| Arguments: sort descending | 512 × 3, float64 | 5,965.0 | 3,060.0 | 1.95× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 226.8 | 116.2 | 1.95× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 8,875.0 | 4,550.0 | 1.95× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 6,787.5 | 3,475.0 | 1.95× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 418.0 | 214.0 | 1.95× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,865.5 | 1,466.7 | 1.95× faster |
| in-place mod | 1,024 elements | 2,150.0 | 1,100.0 | 1.95× faster |
| arange: float stop | 10,000 elements | 3,123.0 | 1,597.5 | 1.95× faster |
| bitwise xor | 1,024 elements | 443.1 | 226.6 | 1.95× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 414.5 | 212.0 | 1.96× faster |
| Column-major output: add | 15 × 9, int64, transposed | 327.5 | 167.5 | 1.96× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,540.3 | 1,299.0 | 1.96× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 268.0 | 137.0 | 1.96× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 371.0 | 189.5 | 1.96× faster |
| Arguments: bincount weights | 8 elements | 277.2 | 141.5 | 1.96× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 7, float64 | 134,596.0 | 68,650.0 | 1.96× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 303,320.2 | 154,680.0 | 1.96× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 3,764.5 | 1,919.0 | 1.96× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 1,994.7 | 1,016.6 | 1.96× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 325.2 | 165.8 | 1.96× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 3,729.2 | 1,900.0 | 1.96× faster |
| arange: float stop | 576 elements | 401.0 | 204.3 | 1.96× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 134,746.0 | 68,612.0 | 1.96× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 326.5 | 166.3 | 1.96× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,307.4 | 1,683.6 | 1.96× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 3,929.2 | 2,000.0 | 1.96× faster |
| frombuffer | 1,024 elements | 133.3 | 67.7 | 1.97× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 395.5 | 201.0 | 1.97× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,342.1 | 1,189.5 | 1.97× faster |
| arange: descending float | 10,000 elements | 3,145.2 | 1,595.5 | 1.97× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 352.5 | 178.8 | 1.97× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,851,680.4 | 1,952,960.0 | 1.97× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 206,320.0 | 104,600.0 | 1.97× faster |
| ndim | 1,024 elements | 107.5 | 54.5 | 1.97× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 245.3 | 124.3 | 1.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 387.0 | 196.0 | 1.97× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 28,633.3 | 14,500.0 | 1.97× faster |
| integer operator.not equal | 1,024 elements, int64 | 372.5 | 188.6 | 1.97× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 242,520.0 | 122,740.0 | 1.98× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,542.0 | 1,286.5 | 1.98× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,121.0 | 5,121.0 | 1.98× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 434.0 | 219.6 | 1.98× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,590.0 | 1,310.0 | 1.98× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 348.0 | 176.0 | 1.98× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 279.5 | 141.2 | 1.98× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 436.0 | 220.3 | 1.98× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,385.7 | 6,257.1 | 1.98× faster |
| arctan2 | 3 elements | 230.2 | 116.3 | 1.98× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 397.0 | 200.5 | 1.98× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 404.0 | 204.0 | 1.98× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 203,480.0 | 102,720.0 | 1.98× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,114.3 | 6,114.3 | 1.98× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,114.3 | 2,076.2 | 1.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 380.0 | 191.8 | 1.98× faster |
| round.decimals | 1,024 elements | 1,753.2 | 884.5 | 1.98× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 86,366.7 | 43,566.7 | 1.98× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 289.5 | 146.0 | 1.98× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 85,866.7 | 43,300.0 | 1.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 413.0 | 208.3 | 1.98× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 267.8 | 135.0 | 1.98× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 284.0 | 143.0 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 188.2 | 94.8 | 1.99× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 247,740.0 | 124,680.0 | 1.99× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 484.0 | 243.5 | 1.99× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 284.8 | 143.3 | 1.99× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 5,450.0 | 2,741.7 | 1.99× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,074.0 | 1,043.2 | 1.99× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 7,357.1 | 3,700.0 | 1.99× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 87,700.0 | 44,100.0 | 1.99× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 10,217.3 | 5,136.0 | 1.99× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 304.7 | 153.1 | 1.99× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 304.7 | 153.1 | 1.99× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 1,724.6 | 866.7 | 1.99× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 12,314.3 | 6,185.7 | 1.99× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 302.5 | 151.8 | 1.99× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,881.5 | 1,445.3 | 1.99× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 441.0 | 221.1 | 1.99× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 245.0 | 122.8 | 2.00× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 249.3 | 124.8 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 700.0 | 2.00× faster |
| Arguments: eye dtype | 512 × 3, int64 | 720.0 | 360.0 | 2.00× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 1,800.0 | 900.0 | 2.00× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 279.0 | 139.5 | 2.00× faster |
| size | 3 elements | 122.0 | 61.0 | 2.00× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 32,404.0 | 16,193.0 | 2.00× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 302.2 | 151.0 | 2.00× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 466.5 | 233.0 | 2.00× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 300.5 | 150.0 | 2.00× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 290.0 | 144.8 | 2.00× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,352.4 | 2,171.4 | 2.00× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 82,833.3 | 41,300.0 | 2.01× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 4,783.3 | 2,383.3 | 2.01× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 295.0 | 146.8 | 2.01× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 288.0 | 143.3 | 2.01× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 11,928.6 | 5,928.6 | 2.01× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 13,645.5 | 6,781.8 | 2.01× faster |
| concatenate | 1,024 elements | 583.0 | 289.5 | 2.01× faster |
| Output reuse: add | 15 × 9, float64, column-major input and output | 290.5 | 144.2 | 2.01× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,278.9 | 1,131.6 | 2.01× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 298.3 | 148.0 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,397.3 | 693.4 | 2.02× faster |
| Contour: same column | 40 × 2, float64 | 132.0 | 65.5 | 2.02× faster |
| Output reuse: divide | 15 × 9, float64, column-major input and output | 251.5 | 124.7 | 2.02× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,452.0 | 1,214.3 | 2.02× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 414.0 | 205.0 | 2.02× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 400.0 | 198.0 | 2.02× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 400.0 | 198.0 | 2.02× faster |
| Column-major output: square | 15 × 9, float64, transposed | 274.2 | 135.8 | 2.02× faster |
| Output reuse: fmin: paired column views, independent, separate | 512 rows, parent width 8, float64 | 490.0 | 242.5 | 2.02× faster |
| arange: float dtype | 10,000 elements | 3,155.5 | 1,560.5 | 2.02× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 376.8 | 186.2 | 2.02× faster |
| Column-major output: add | 15 × 9, float64, transposed | 300.5 | 148.5 | 2.02× faster |
| tan | 3 elements | 200.4 | 99.0 | 2.02× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,911.0 | 1,437.5 | 2.03× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 258.3 | 127.5 | 2.03× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 488.5 | 241.0 | 2.03× faster |
| Output reuse: fmin: paired column views, independent, separate | 512 rows, parent width 9, float64 | 522.0 | 257.5 | 2.03× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 144,264.0 | 71,156.0 | 2.03× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 407.0 | 200.5 | 2.03× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 300.8 | 148.0 | 2.03× faster |
| Output reuse: minimum | 512 × 3, float64 | 639.2 | 314.5 | 2.03× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 349.0 | 171.5 | 2.03× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 406.5 | 199.5 | 2.04× faster |
| minimum | 512 × 1, float64 | 360.2 | 176.7 | 2.04× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 6,054.0 | 2,970.0 | 2.04× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 1,649.1 | 808.8 | 2.04× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 3,479.2 | 1,704.2 | 2.04× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,816.5 | 1,377.7 | 2.04× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 11,936.4 | 5,836.4 | 2.05× faster |
| Arguments: bincount minlength | 8 elements | 248.5 | 121.5 | 2.05× faster |
| frombuffer.writable | 1,024 elements | 144.7 | 70.7 | 2.05× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 261.5 | 127.8 | 2.05× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 29,700.0 | 14,500.0 | 2.05× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 302.2 | 147.5 | 2.05× faster |
| Output reuse: minimum: paired column views, shared, separate | 512 rows, parent width 8, float64 | 403.0 | 196.5 | 2.05× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,533.8 | 1,233.0 | 2.05× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 239.0 | 116.2 | 2.06× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,827.3 | 1,374.5 | 2.06× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 569.5 | 276.6 | 2.06× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,328.6 | 2,100.0 | 2.06× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 351.5 | 170.5 | 2.06× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 3,516.7 | 1,704.2 | 2.06× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,192.7 | 1,547.0 | 2.06× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 325.7 | 157.7 | 2.07× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 301.5 | 146.0 | 2.07× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,923.0 | 1,413.5 | 2.07× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 12,072.7 | 5,836.4 | 2.07× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,927.5 | 1,415.2 | 2.07× faster |
| sin | 3 elements | 198.2 | 95.8 | 2.07× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 354.0 | 171.0 | 2.07× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 279.0 | 134.8 | 2.07× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,955.5 | 1,426.3 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,220.0 | 3,000.0 | 2.07× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 3,991.7 | 1,925.0 | 2.07× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 76,233.3 | 36,733.3 | 2.08× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 358.0 | 172.5 | 2.08× faster |
| Output reuse: less equal | 512 × 3, float64 | 439.0 | 211.5 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,336.7 | 642.6 | 2.08× faster |
| Output reuse: greater equal | 512 × 3, float64 | 437.7 | 210.3 | 2.08× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 259.7 | 124.7 | 2.08× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 363.5 | 174.5 | 2.08× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 1,590.9 | 763.6 | 2.08× faster |
| cos | 3 elements | 200.4 | 96.2 | 2.08× faster |
| Output reuse: less | 512 × 3, float64 | 437.0 | 209.8 | 2.08× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 1,954.2 | 937.5 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,390.2 | 666.4 | 2.09× faster |
| Contour: fill rows | 40 × 2, float64 | 378.0 | 181.0 | 2.09× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 377.0 | 180.5 | 2.09× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 259.3 | 124.0 | 2.09× faster |
| Output reuse: equal | 512 × 3, float64 | 436.5 | 208.8 | 2.09× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 355.5 | 170.0 | 2.09× faster |
| isscalar | 1,024 elements | 349.0 | 166.7 | 2.09× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 356.0 | 170.0 | 2.09× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 4,816.7 | 2,300.0 | 2.09× faster |
| Output reuse: greater | 512 × 3, float64 | 440.7 | 210.3 | 2.10× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,813.3 | 1,342.0 | 2.10× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 357.5 | 170.5 | 2.10× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 229,600.0 | 109,500.0 | 2.10× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 240,700.0 | 114,760.0 | 2.10× faster |
| isnan | 1,024 elements | 316.5 | 150.8 | 2.10× faster |
| Column-major output: less | 15 × 9, float64, transposed | 268.2 | 127.7 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 447.3 | 212.9 | 2.10× faster |
| Output reuse: sign | 512 × 3, float64 | 758.5 | 361.0 | 2.10× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 4, float64 | 399.5 | 190.0 | 2.10× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 476.0 | 226.0 | 2.11× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 425.5 | 202.0 | 2.11× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,138.0 | 7,184.0 | 2.11× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 22,525.0 | 10,687.5 | 2.11× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 391.0 | 185.5 | 2.11× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 14,823.5 | 7,032.0 | 2.11× faster |
| Output reuse: maximum | 512 × 3, float64 | 640.8 | 303.7 | 2.11× faster |
| ndim | 3 elements | 99.3 | 47.0 | 2.11× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,311.0 | 620.0 | 2.11× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 154,482.0 | 72,998.0 | 2.12× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,188.0 | 7,171.0 | 2.12× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 331.0 | 156.3 | 2.12× faster |
| Output reuse: concatenate | 8 × 3, float64 | 414.7 | 195.7 | 2.12× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,191.5 | 45,843.5 | 2.12× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 273.0 | 128.8 | 2.12× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 290.0 | 136.8 | 2.12× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 400.0 | 188.5 | 2.12× faster |
| frombuffer.writable | 3 elements | 143.3 | 67.5 | 2.12× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 292.5 | 137.7 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,509.4 | 1,180.9 | 2.13× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 440.0 | 207.0 | 2.13× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,433.5 | 2,084.5 | 2.13× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,342.9 | 5,800.0 | 2.13× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 4,419.8 | 2,076.5 | 2.13× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 289.0 | 135.7 | 2.13× faster |
| arccos | 3 elements | 199.9 | 93.9 | 2.13× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,306.7 | 45,641.2 | 2.13× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 295.0 | 138.3 | 2.13× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 11,657.1 | 5,457.1 | 2.14× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,700.0 | 2,200.0 | 2.14× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 8,242.9 | 3,857.1 | 2.14× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 251.3 | 117.5 | 2.14× faster |
| Contour: flatnonzero sparse | 16,384 elements | 2,408.3 | 1,125.0 | 2.14× faster |
| Column-major output: less | 16 × 8, float64, transposed | 280.0 | 130.7 | 2.14× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 290.7 | 135.7 | 2.14× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 418,333.3 | 195,300.0 | 2.14× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,000.0 | 1,400.0 | 2.14× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 12,400.0 | 5,785.7 | 2.14× faster |
| Array method: flatten | 3 elements | 134.7 | 62.8 | 2.14× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 155,790.0 | 72,652.0 | 2.14× faster |
| frombuffer | 3 elements | 133.5 | 62.2 | 2.14× faster |
| ones like | 1,024 elements | 771.7 | 359.5 | 2.15× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 319.0 | 148.5 | 2.15× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,896.0 | 1,347.5 | 2.15× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 603.5 | 280.8 | 2.15× faster |
| Arguments: sort axis | 8 × 3, float64 | 639.0 | 297.3 | 2.15× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 288.2 | 134.0 | 2.15× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 405.5 | 188.5 | 2.15× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,054.0 | 45,093.5 | 2.15× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 5,739.2 | 2,666.2 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,038.3 | 946.9 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,034.8 | 943.7 | 2.16× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 609.3 | 282.5 | 2.16× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 2,175.0 | 1,008.3 | 2.16× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,293,140.4 | 1,989,560.2 | 2.16× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 99,124.0 | 45,924.0 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,530.5 | 709.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,708.6 | 1,718.0 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,462.5 | 1,140.6 | 2.16× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 291.5 | 135.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,724.2 | 1,723.8 | 2.16× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 292.3 | 135.2 | 2.16× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 271.2 | 125.5 | 2.16× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 609.7 | 282.0 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,030.1 | 938.7 | 2.16× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 11,842.9 | 5,471.4 | 2.16× faster |
| ravel multi index | 1,024 elements | 3,550.5 | 1,639.8 | 2.17× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 127,200.0 | 58,733.3 | 2.17× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 273.5 | 126.3 | 2.17× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 286.5 | 132.3 | 2.17× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 30,266.7 | 13,966.7 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 566.4 | 261.3 | 2.17× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 315.0 | 145.2 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,619.9 | 746.9 | 2.17× faster |
| Contour: readonly view | 1,000 × 2, float64 | 147.5 | 68.0 | 2.17× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,080.2 | 44,744.2 | 2.17× faster |
| squared length | 128 values, packed bool | 127.0 | 58.5 | 2.17× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,128,420.2 | 980,100.0 | 2.17× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 321.5 | 148.0 | 2.17× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 2,990.5 | 1,376.2 | 2.17× faster |
| Output reuse: clip | 512 × 3, float64 | 1,363.8 | 627.2 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,506.6 | 693.0 | 2.17× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 72,333.3 | 33,266.7 | 2.17× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,925.8 | 1,345.5 | 2.17× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 5,383.3 | 2,475.0 | 2.18× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 5,383.3 | 2,475.0 | 2.18× faster |
| arange: descending float | 576 elements | 430.8 | 198.0 | 2.18× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 402.5 | 185.0 | 2.18× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,044.5 | 939.5 | 2.18× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 6,146.0 | 2,824.0 | 2.18× faster |
| Contour: readonly view | 12 × 2, float64 | 148.0 | 68.0 | 2.18× faster |
| arange: fractional step | 576 elements | 431.3 | 198.0 | 2.18× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 166,560.0 | 76,470.0 | 2.18× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 299.0 | 137.2 | 2.18× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,004.3 | 919.9 | 2.18× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 228,180.0 | 104,680.0 | 2.18× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 559.0 | 256.2 | 2.18× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 318.5 | 145.8 | 2.19× faster |
| Arguments: array dtype | 512 × 3, int64 | 70,445.0 | 32,200.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,586.3 | 725.0 | 2.19× faster |
| count nonzero | 1,024 elements | 385.3 | 176.0 | 2.19× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,300.0 | 1,050.0 | 2.19× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 301.3 | 137.5 | 2.19× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 299.2 | 136.5 | 2.19× faster |
| Output reuse: rint | 8 × 3, float64 | 171.7 | 78.3 | 2.19× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 92,248.0 | 42,000.0 | 2.20× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 10,769.2 | 4,891.7 | 2.20× faster |
| fromiter | 3 elements | 316.5 | 143.7 | 2.20× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 401.0 | 182.0 | 2.20× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 221.3 | 100.3 | 2.21× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 99,186.0 | 44,928.0 | 2.21× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,605.2 | 727.0 | 2.21× faster |
| Array method: copy | 3 elements | 132.6 | 60.1 | 2.21× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,790.0 | 4,882.5 | 2.21× faster |
| integer operator.power | 3 elements, int64 | 229.0 | 103.6 | 2.21× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 132,766.0 | 60,042.0 | 2.21× faster |
| fabs | 3 elements | 190.5 | 86.0 | 2.22× faster |
| Array method: readonly_view | 1,024 elements | 125.2 | 56.5 | 2.22× faster |
| Output reuse: left shift | 512 × 3, int64 | 619.8 | 279.5 | 2.22× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 2,904.8 | 1,309.5 | 2.22× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 343,620.0 | 154,780.0 | 2.22× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 2,709.5 | 1,219.0 | 2.22× faster |
| nonzero | 3 elements | 303.5 | 136.5 | 2.22× faster |
| Array protocol: contains | 1,024 int64 elements | 913.1 | 410.5 | 2.22× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 339.2 | 152.5 | 2.22× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 71,247.5 | 32,014.0 | 2.23× faster |
| Output reuse: signbit | 8 × 3, float64 | 194.7 | 87.5 | 2.23× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 6,446.0 | 2,896.0 | 2.23× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 30,866.7 | 13,866.7 | 2.23× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,931.5 | 8,945.0 | 2.23× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,735.0 | 778.5 | 2.23× faster |
| isscalar | 3 elements | 353.2 | 158.5 | 2.23× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 426,000.3 | 191,033.3 | 2.23× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 2,676.2 | 1,200.0 | 2.23× faster |
| Output reuse: sqrt | 8 × 3, float64 | 169.5 | 76.0 | 2.23× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 713,160.2 | 319,720.0 | 2.23× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 282.5 | 126.5 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 359.0 | 160.7 | 2.23× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 36,696.5 | 16,428.0 | 2.23× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 86,825.5 | 38,853.5 | 2.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,144.5 | 959.4 | 2.24× faster |
| empty like | 3 elements | 148.8 | 66.5 | 2.24× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,153.9 | 962.9 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 294.5 | 131.6 | 2.24× faster |
| Array protocol: pickle | 1,024 int64 elements | 2,671.2 | 1,193.7 | 2.24× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 133,332.0 | 59,582.0 | 2.24× faster |
| reshape | 1,024 elements | 350.3 | 156.5 | 2.24× faster |
| Arguments: full array fill | 8 × 3, float64 | 368.7 | 164.7 | 2.24× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 8, float64 | 469.0 | 209.5 | 2.24× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 231.5 | 103.2 | 2.24× faster |
| Output reuse: fmax: paired column views, independent, separate | 512 rows, parent width 8, float64 | 497.0 | 221.5 | 2.24× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 414.0 | 184.5 | 2.24× faster |
| concatenate | 3 elements | 307.8 | 137.0 | 2.25× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 332.5 | 148.0 | 2.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 3,023.8 | 1,342.9 | 2.25× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 2,685.7 | 1,190.5 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 542.6 | 240.2 | 2.26× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,044.2 | 42,923.0 | 2.26× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 2,681.0 | 1,185.7 | 2.26× faster |
| count nonzero | 128 values, packed bool | 125.5 | 55.5 | 2.26× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,290.7 | 1,897.0 | 2.26× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 89,025.5 | 39,356.0 | 2.26× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 138,678.0 | 61,300.0 | 2.26× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 24,212.5 | 10,700.0 | 2.26× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 96,669.5 | 42,718.5 | 2.26× faster |
| fmax | 3 elements | 235.0 | 103.8 | 2.27× faster |
| sign | 1,024 elements | 642.5 | 283.5 | 2.27× faster |
| Output reuse: square | 8 × 3, float64 | 190.5 | 84.0 | 2.27× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 127,700.0 | 56,266.7 | 2.27× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 361.5 | 159.3 | 2.27× faster |
| Output reuse: assign int to bool | 576 elements | 274.8 | 121.0 | 2.27× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,034,180.2 | 895,740.2 | 2.27× faster |
| Arguments: fromiter count | 8 Python integers | 391.8 | 172.5 | 2.27× faster |
| Output reuse: right shift | 512 × 3, int64 | 635.5 | 279.7 | 2.27× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| Arguments: reshape copy | 512 × 3, float64 | 750.0 | 330.0 | 2.27× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 122,733.3 | 54,000.0 | 2.27× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 308.0 | 135.5 | 2.27× faster |
| square | 3 elements | 193.3 | 85.0 | 2.27× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 23,875.0 | 10,500.0 | 2.27× faster |
| 2D tile | 48 × 64, reps (2, 3) | 4,890.5 | 2,150.5 | 2.27× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 97,451.5 | 42,845.2 | 2.27× faster |
| around | 1,024 elements | 666.8 | 293.0 | 2.28× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 12,918.0 | 5,676.0 | 2.28× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 96,302.5 | 42,308.5 | 2.28× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 543.4 | 238.7 | 2.28× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 78,433.3 | 34,433.3 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,170.3 | 952.7 | 2.28× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,745.5 | 766.0 | 2.28× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 292.3 | 128.2 | 2.28× faster |
| signbit | 3 elements | 190.5 | 83.5 | 2.28× faster |
| Output reuse: assign float to bool | 576 elements | 264.7 | 116.0 | 2.28× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,304.8 | 1,885.7 | 2.28× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 520.5 | 228.0 | 2.28× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 96,338.0 | 42,199.5 | 2.28× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 258,016.0 | 112,996.0 | 2.28× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 91,800.0 | 40,200.0 | 2.28× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 96,655.2 | 42,314.2 | 2.28× faster |
| Contour: readonly view | 100 × 2, float64 | 132.5 | 58.0 | 2.28× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 91,744.0 | 40,128.0 | 2.29× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 256,624.0 | 112,210.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 812.1 | 355.1 | 2.29× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 293.5 | 128.2 | 2.29× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 231,380.0 | 101,100.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 563.3 | 246.1 | 2.29× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 96,573.5 | 42,185.5 | 2.29× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 870.0 | 380.0 | 2.29× faster |
| shape | 3 elements | 108.8 | 47.5 | 2.29× faster |
| Output reuse: assign bool to bool | 576 elements | 280.5 | 122.5 | 2.29× faster |
| Array method: readonly_view | 3 elements | 128.2 | 56.0 | 2.29× faster |
| vector norm: ord=1, axis=0 | 512 elements | 938.5 | 409.8 | 2.29× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 104,818.0 | 45,740.0 | 2.29× faster |
| Output reuse: not equal | 512 × 3, float64 | 479.0 | 209.0 | 2.29× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 346.8 | 151.3 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 599.2 | 261.3 | 2.29× faster |
| Contour: isfinite all | 2,048 elements | 716.5 | 312.4 | 2.29× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 96,289.7 | 41,971.5 | 2.29× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 96,776.2 | 42,181.0 | 2.29× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,263.5 | 1,857.5 | 2.30× faster |
| Arguments: index tuple | 8 × 3, float64 | 744.5 | 324.3 | 2.30× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 6,462.0 | 2,810.0 | 2.30× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,214.7 | 42,260.0 | 2.30× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 2,742.9 | 1,190.5 | 2.30× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 528.0 | 229.0 | 2.31× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,375.0 | 1,030.0 | 2.31× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 505.0 | 219.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 650.0 | 2.31× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 2,790.9 | 1,209.1 | 2.31× faster |
| unravel index | 3 elements | 442.8 | 191.7 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,183.2 | 944.9 | 2.31× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 3,604.2 | 1,558.3 | 2.31× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,809.5 | 1,214.3 | 2.31× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,096,220.4 | 1,770,380.2 | 2.31× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,660.5 | 717.0 | 2.32× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,033.3 | 1,309.5 | 2.32× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 234.0 | 101.0 | 2.32× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 68,001.5 | 29,337.5 | 2.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,476.6 | 636.7 | 2.32× faster |
| Output reuse: fmax: paired column views, independent, separate | 512 rows, parent width 9, float64 | 547.5 | 236.0 | 2.32× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 331.7 | 143.0 | 2.32× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,800.0 | 775.0 | 2.32× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,613.7 | 101,852.7 | 2.32× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,950.0 | 1,700.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,300.0 | 1,850.0 | 2.32× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 5,390.9 | 2,318.2 | 2.33× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,731.5 | 744.2 | 2.33× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 232.7 | 100.0 | 2.33× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,581.0 | 1,966.7 | 2.33× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 5,400.0 | 2,318.2 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,203.1 | 945.7 | 2.33× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 96,125.0 | 41,260.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,216.0 | 950.8 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 600.0 | 257.4 | 2.33× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,245.5 | 2,679.5 | 2.33× faster |
| fmin | 3 elements | 243.7 | 104.5 | 2.33× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 3,658.3 | 1,566.7 | 2.34× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 86,966.7 | 37,233.3 | 2.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 2,774.2 | 1,187.5 | 2.34× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,558.5 | 1,951.0 | 2.34× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 338.2 | 144.7 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 325.0 | 139.1 | 2.34× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,343.0 | 1,858.0 | 2.34× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 273,888.0 | 117,130.0 | 2.34× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 7,926.2 | 3,389.0 | 2.34× faster |
| isinf | 3 elements | 195.5 | 83.5 | 2.34× faster |
| array | 3 elements | 176.8 | 75.5 | 2.34× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,319.0 | 1,842.9 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 326.2 | 139.1 | 2.35× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,383.5 | 1,016.0 | 2.35× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 1,831.6 | 780.7 | 2.35× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,871.0 | 1,649.0 | 2.35× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 270,246.0 | 115,112.0 | 2.35× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,176.2 | 1,352.4 | 2.35× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,095.6 | 1,317.7 | 2.35× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,319.0 | 1,838.1 | 2.35× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,762.5 | 750.0 | 2.35× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 5,427.3 | 2,309.1 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,277.7 | 968.7 | 2.35× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 72,666.7 | 30,900.0 | 2.35× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 5,409.1 | 2,300.0 | 2.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 2,698.0 | 1,146.9 | 2.35× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 8,320.0 | 3,533.8 | 2.35× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 1,467.7 | 623.1 | 2.36× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,185.7 | 1,352.4 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,794.1 | 1,185.9 | 2.36× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,650.0 | 700.0 | 2.36× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,650.0 | 700.0 | 2.36× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,650.0 | 700.0 | 2.36× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,650.0 | 700.0 | 2.36× faster |
| Output reuse: radians | 8 × 3, float64 | 206.3 | 87.5 | 2.36× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,650.0 | 700.0 | 2.36× faster |
| Output reuse: positive | 8 × 3, float64 | 178.0 | 75.5 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 632.0 | 268.0 | 2.36× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,466.2 | 621.5 | 2.36× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,466.2 | 621.5 | 2.36× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 256,788.0 | 108,838.0 | 2.36× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 98,008.0 | 41,532.0 | 2.36× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 9,833.3 | 4,166.7 | 2.36× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 9,833.3 | 4,166.7 | 2.36× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,181.0 | 1,347.6 | 2.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 569.9 | 241.4 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 2,722.7 | 1,153.1 | 2.36× faster |
| copysign | 3 elements | 243.2 | 103.0 | 2.36× faster |
| hypot | 3 elements | 213.9 | 90.6 | 2.36× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 311.8 | 132.0 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 585.9 | 248.0 | 2.36× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 6,726.0 | 2,846.0 | 2.36× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,100.0 | 2.36× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,185.7 | 1,347.6 | 2.36× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,185.7 | 1,347.6 | 2.36× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,185.7 | 1,347.6 | 2.36× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 9,850.0 | 4,166.7 | 2.36× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 9,850.0 | 4,166.7 | 2.36× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 9,850.0 | 4,166.7 | 2.36× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 9,850.0 | 4,166.7 | 2.36× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 9,850.0 | 4,166.7 | 2.36× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 9,850.0 | 4,166.7 | 2.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 437.1 | 184.8 | 2.37× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 12,609.1 | 5,327.3 | 2.37× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 65,033.7 | 27,466.7 | 2.37× faster |
| Output reuse: isinf | 8 × 3, float64 | 206.0 | 87.0 | 2.37× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,705.0 | 720.0 | 2.37× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,464.6 | 618.5 | 2.37× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 2,785.7 | 1,176.2 | 2.37× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 380.8 | 160.7 | 2.37× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 5,472.7 | 2,309.1 | 2.37× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 258,278.0 | 108,956.0 | 2.37× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 5,454.5 | 2,300.0 | 2.37× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 5,500.0 | 2,318.2 | 2.37× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 14,522.9 | 6,118.1 | 2.37× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 6,458.0 | 2,720.5 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 607.4 | 255.9 | 2.37× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,759.3 | 741.0 | 2.37× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,033.0 | 14,755.5 | 2.37× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 1,938.7 | 816.4 | 2.37× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 2,795.2 | 1,176.2 | 2.38× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 328.7 | 138.2 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,210.5 | 929.3 | 2.38× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,648.5 | 693.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 618.0 | 259.8 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 548.4 | 230.5 | 2.38× faster |
| result type | 1,024 elements | 106.4 | 44.7 | 2.38× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 267,196.0 | 112,272.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,203.5 | 925.8 | 2.38× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,000.0 | 4,200.0 | 2.38× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,674.0 | 703.0 | 2.38× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,490.5 | 1,885.7 | 2.38× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 32,000.0 | 13,433.3 | 2.38× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 241,282.0 | 101,278.2 | 2.38× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,233.3 | 1,357.1 | 2.38× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,766.0 | 741.2 | 2.38× faster |
| copysign | 1,024 elements | 684.5 | 287.2 | 2.38× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 5,481.8 | 2,300.0 | 2.38× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 14,575.8 | 6,113.2 | 2.38× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 2,804.8 | 1,176.2 | 2.38× faster |
| result type | 3 elements | 106.2 | 44.5 | 2.39× faster |
| isnan | 3 elements | 197.5 | 82.8 | 2.39× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 740.0 | 310.0 | 2.39× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,062.0 | 2,538.5 | 2.39× faster |
| atleast 1d | 3 elements | 141.5 | 59.2 | 2.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,300.0 | 1,800.0 | 2.39× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 8,384.0 | 3,508.5 | 2.39× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 247,880.2 | 103,700.0 | 2.39× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,250.8 | 523.1 | 2.39× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 14,533.2 | 6,077.3 | 2.39× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 14,560.2 | 6,088.3 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 586.7 | 245.3 | 2.39× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,763.0 | 737.0 | 2.39× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,472.3 | 615.4 | 2.39× faster |
| bincount | 3 elements | 235.7 | 98.5 | 2.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 802.3 | 335.2 | 2.39× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,457.0 | 608.0 | 2.40× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,478.5 | 616.9 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,211.7 | 922.7 | 2.40× faster |
| Output reuse: logical not | 8 × 3, float64 | 178.0 | 74.2 | 2.40× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 432.8 | 180.5 | 2.40× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,209.5 | 1,338.1 | 2.40× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 415.0 | 173.0 | 2.40× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 5,126.0 | 2,136.0 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,800.0 | 750.0 | 2.40× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 286.3 | 119.3 | 2.40× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 14,600.1 | 6,078.8 | 2.40× faster |
| shape | 1,024 elements | 111.7 | 46.5 | 2.40× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 14,603.1 | 6,073.9 | 2.40× faster |
| column stack | 1,024 elements | 1,407.7 | 585.5 | 2.40× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,100.0 | 4,200.0 | 2.40× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 273,222.0 | 113,594.0 | 2.41× faster |
| Output reuse: negative | 8 × 3, float64 | 207.0 | 86.0 | 2.41× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 324.4 | 134.7 | 2.41× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,782.5 | 739.7 | 2.41× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 627.0 | 260.2 | 2.41× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,036.5 | 3,334.3 | 2.41× faster |
| Output reuse: abs | 8 × 3, float64 | 209.5 | 86.8 | 2.41× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,493.8 | 618.5 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,205.9 | 912.9 | 2.42× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,431.2 | 592.2 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,194.9 | 906.6 | 2.42× faster |
| Output reuse: sign | 8 × 3, float64 | 199.8 | 82.5 | 2.42× faster |
| positive | 1,024 elements | 526.6 | 217.3 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 299.2 | 123.4 | 2.42× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 17,133.3 | 7,066.7 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 777.7 | 320.7 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 435.9 | 179.7 | 2.43× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 150,303.7 | 61,935.7 | 2.43× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 1,781.0 | 733.5 | 2.43× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,210.5 | 1,734.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: diag offset | 512 × 3, float64 | 510.0 | 210.0 | 2.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 14,867.6 | 6,117.9 | 2.43× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,160.0 | 1,300.0 | 2.43× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 95,446.0 | 39,256.0 | 2.43× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 150,215.7 | 61,749.8 | 2.43× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 300.5 | 123.5 | 2.43× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 2,828.6 | 1,161.9 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 551.6 | 226.6 | 2.43× faster |
| Array protocol: repr | 1,024 int64 elements | 12,105.0 | 4,970.9 | 2.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,294.9 | 941.4 | 2.44× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 14,872.0 | 6,098.7 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 637.5 | 261.3 | 2.44× faster |
| Output reuse: invert | 8 × 3, int64 | 191.7 | 78.5 | 2.44× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,145.8 | 1,287.5 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,223.4 | 909.0 | 2.45× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 616.0 | 251.8 | 2.45× faster |
| arange: integer step | 576 elements | 428.3 | 175.0 | 2.45× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,276.2 | 930.1 | 2.45× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,223.8 | 907.0 | 2.45× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,474.0 | 601.0 | 2.45× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 9,566.7 | 3,900.0 | 2.45× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,759.7 | 716.0 | 2.46× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| trunc | 3 elements | 217.2 | 88.2 | 2.46× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 322.5 | 131.0 | 2.46× faster |
| Array protocol: pickle | 3 int64 elements | 2,336.0 | 948.6 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 439.8 | 178.5 | 2.46× faster |
| arange: float dtype | 576 elements | 417.7 | 169.5 | 2.46× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 6,935.0 | 2,812.0 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,171.9 | 880.5 | 2.47× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 628.5 | 254.7 | 2.47× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 3,954.7 | 1,602.2 | 2.47× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,479.0 | 1,814.0 | 2.47× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 90,826.5 | 36,754.0 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,344.9 | 948.4 | 2.47× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,779.7 | 719.7 | 2.47× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,003.3 | 405.5 | 2.47× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,716.7 | 95,651.5 | 2.47× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 68,800.0 | 27,800.0 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,102.7 | 849.6 | 2.47× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,090.9 | 4,881.8 | 2.48× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,137.5 | 1,266.7 | 2.48× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,504.0 | 607.0 | 2.48× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 31,400.0 | 12,666.7 | 2.48× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 90,361.5 | 36,440.7 | 2.48× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,057.9 | 829.8 | 2.48× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 90,473.7 | 36,431.7 | 2.48× faster |
| integer mod | 3 elements, int64 | 206.8 | 83.2 | 2.48× faster |
| integer remainder | 3 elements, int64 | 206.3 | 83.0 | 2.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 2,831.6 | 1,139.5 | 2.49× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,057.1 | 1,228.6 | 2.49× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 80,400.0 | 32,300.0 | 2.49× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,290.9 | 4,936.4 | 2.49× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,917.5 | 1,974.5 | 2.49× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,189.8 | 878.9 | 2.49× faster |
| Output reuse: degrees | 8 × 3, float64 | 196.5 | 78.8 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 584.8 | 234.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 600.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 600.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| where(condition): 1d | 512 elements | 950.0 | 380.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| deg2rad | 3 elements | 186.9 | 74.7 | 2.50× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,197,080.2 | 478,520.0 | 2.50× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 315.3 | 126.0 | 2.50× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 2,147.4 | 857.9 | 2.50× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,065.5 | 2,023.5 | 2.50× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 17,133.3 | 6,833.3 | 2.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 2,895.3 | 1,154.3 | 2.51× faster |
| integer floor divide | 3 elements, int64 | 207.2 | 82.6 | 2.51× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 80,866.7 | 32,233.3 | 2.51× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 8,533.3 | 3,400.0 | 2.51× faster |
| mod | 3 elements | 224.1 | 89.3 | 2.51× faster |
| Arguments: index tuple | 512 × 3, float64 | 905.0 | 360.0 | 2.51× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 438.3 | 174.2 | 2.52× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 258.5 | 102.8 | 2.52× faster |
| random.rand | 1,024 elements | 3,607.5 | 1,433.8 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 573.0 | 227.7 | 2.52× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 81,366.7 | 32,333.3 | 2.52× faster |
| where(condition): 2d | 512 × 2 | 3,500.0 | 1,390.0 | 2.52× faster |
| remainder | 3 elements | 223.3 | 88.7 | 2.52× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,289,220.2 | 909,100.0 | 2.52× faster |
| Arguments: tile reps | 512 × 3, float64 | 7,230.1 | 2,870.0 | 2.52× faster |
| atleast 1d | 1,024 elements | 146.8 | 58.2 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 621.5 | 246.5 | 2.52× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,145.6 | 850.9 | 2.52× faster |
| Arguments: index memoryview | 8 × 3, float64 | 734.5 | 291.2 | 2.52× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 9,500.0 | 3,766.7 | 2.52× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,760.7 | 697.8 | 2.52× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 161.7 | 64.1 | 2.52× faster |
| Contour: readonly view | 36 × 2, float64 | 149.0 | 59.0 | 2.53× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,427.3 | 4,918.2 | 2.53× faster |
| Output reuse: trunc | 8 × 3, float64 | 180.3 | 71.3 | 2.53× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,480.0 | 2,166.0 | 2.53× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 81,600.0 | 32,233.3 | 2.53× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 2,857.1 | 1,128.6 | 2.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,375.4 | 937.9 | 2.53× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,651.5 | 2,626.0 | 2.53× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,049.1 | 808.8 | 2.53× faster |
| Output reuse: isfinite | 8 × 3, float64 | 190.7 | 75.3 | 2.53× faster |
| rad2deg | 3 elements | 189.1 | 74.6 | 2.53× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,160,800.0 | 457,820.0 | 2.54× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,166.7 | 854.4 | 2.54× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,472.7 | 4,918.2 | 2.54× faster |
| copy | 1,024 elements | 377.3 | 148.7 | 2.54× faster |
| floor divide | 3 elements | 228.4 | 90.0 | 2.54× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,545.5 | 609.1 | 2.54× faster |
| Arguments: full array fill | 512 × 3, float64 | 1,700.0 | 670.0 | 2.54× faster |
| degrees | 3 elements | 188.6 | 74.3 | 2.54× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 275,750.6 | 108,641.7 | 2.54× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,650.0 | 650.0 | 2.54× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,650.0 | 650.0 | 2.54× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 567.2 | 223.4 | 2.54× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,554.5 | 4,945.5 | 2.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 537.5 | 211.7 | 2.54× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 242,127.5 | 95,359.7 | 2.54× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 12,590.9 | 4,954.5 | 2.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 443.0 | 174.2 | 2.54× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,228.0 | 1,662.5 | 2.54× faster |
| Output reuse: hypot | 8 × 3, float64 | 374.0 | 147.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 575.0 | 225.8 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 628.9 | 246.9 | 2.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,336.9 | 524.6 | 2.55× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 23,350.0 | 9,162.5 | 2.55× faster |
| radians | 3 elements | 188.5 | 74.0 | 2.55× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,576.0 | 1,795.0 | 2.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 558.2 | 218.8 | 2.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 554.3 | 217.2 | 2.55× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,166,900.2 | 457,200.2 | 2.55× faster |
| empty like | 1,024 elements | 180.0 | 70.5 | 2.55× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,252,380.2 | 490,300.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 301.6 | 118.0 | 2.56× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,773.3 | 693.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,250.0 | 2.56× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,481.8 | 4,872.7 | 2.56× faster |
| rint | 3 elements | 222.5 | 86.7 | 2.56× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 24,366.7 | 9,500.0 | 2.56× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 86,100.0 | 33,566.7 | 2.57× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 93,699,645.5 | 36,521,698.2 | 2.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,327.3 | 907.0 | 2.57× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,141.0 | 834.0 | 2.57× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,770.0 | 689.3 | 2.57× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,442.1 | 561.4 | 2.57× faster |
| transpose | 16 × 64 | 213.3 | 83.0 | 2.57× faster |
| Output reuse: isnan | 8 × 3, float64 | 206.3 | 80.2 | 2.57× faster |
| Arguments: sort axis | 512 × 3, float64 | 22,080.0 | 8,590.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 605.5 | 235.5 | 2.57× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,816.7 | 706.7 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 425.8 | 165.6 | 2.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 785.2 | 305.1 | 2.57× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 62,333.3 | 24,200.0 | 2.58× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 2,866.7 | 1,112.5 | 2.58× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 2,866.7 | 1,112.5 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,206.3 | 854.7 | 2.58× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,124.3 | 435.2 | 2.58× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 2,818.2 | 1,090.9 | 2.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,550.0 | 600.0 | 2.58× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 9,908.5 | 3,835.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 594.5 | 230.1 | 2.58× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 2,875.0 | 1,112.5 | 2.58× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 389.0 | 150.5 | 2.58× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 457.4 | 177.0 | 2.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,413.7 | 933.2 | 2.59× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,654.5 | 4,890.9 | 2.59× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 161.7 | 62.5 | 2.59× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,846.0 | 1,484.7 | 2.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,389.1 | 921.9 | 2.59× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 2,883.3 | 1,112.5 | 2.59× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 544.1 | 209.8 | 2.59× faster |
| Arguments: argsort axis | 8 × 3, float64 | 768.7 | 296.3 | 2.59× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,336,180.2 | 900,180.0 | 2.60× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,244.0 | 1,635.3 | 2.60× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 19,143.8 | 7,370.7 | 2.60× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,445.5 | 4,790.9 | 2.60× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 2,879.2 | 1,108.3 | 2.60× faster |
| clip | 1,024 elements | 1,354.7 | 521.2 | 2.60× faster |
| arange | 3 elements | 206.3 | 79.4 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,128.5 | 818.8 | 2.60× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 552,840.2 | 212,480.0 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 544.9 | 209.4 | 2.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 607.0 | 233.2 | 2.60× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 17,100.0 | 6,566.7 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 629.7 | 241.8 | 2.60× faster |
| Output reuse: fabs | 8 × 3, float64 | 213.7 | 82.0 | 2.61× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,429.5 | 1,696.5 | 2.61× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 8,533.3 | 3,266.7 | 2.61× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 13,681.8 | 5,236.4 | 2.61× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 31,633.3 | 12,100.0 | 2.61× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 650.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 2,920.8 | 1,116.7 | 2.62× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 165.6 | 63.3 | 2.62× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 383,140.0 | 146,320.0 | 2.62× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 12,965.5 | 4,950.5 | 2.62× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 276,395.5 | 105,531.0 | 2.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 419.5 | 160.2 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,321.5 | 885.5 | 2.62× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,718.7 | 655.5 | 2.62× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 2,950.0 | 1,125.0 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 429.3 | 163.7 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,287.9 | 872.3 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,446.1 | 932.4 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 425.4 | 162.1 | 2.62× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 83,200.0 | 31,700.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 434.8 | 165.6 | 2.63× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,034.2 | 774.5 | 2.63× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,321.0 | 2,783.5 | 2.63× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 72,166.7 | 27,433.3 | 2.63× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 2,916.7 | 1,108.3 | 2.63× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 8,784.4 | 3,338.0 | 2.63× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,870.5 | 2,229.7 | 2.63× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 425.8 | 161.7 | 2.63× faster |
| logical xor | 1,024 elements | 781.1 | 296.5 | 2.63× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,284.5 | 1,626.2 | 2.63× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,509.1 | 572.7 | 2.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,248.0 | 852.7 | 2.64× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 83,762.0 | 31,762.0 | 2.64× faster |
| Contour: flatnonzero sparse | 10,000 elements | 1,940.0 | 735.0 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,331.2 | 882.4 | 2.64× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 428.8 | 162.3 | 2.64× faster |
| abs | 3 elements | 180.8 | 68.4 | 2.64× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,191.7 | 2,721.3 | 2.64× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 74,900.0 | 28,333.3 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 597.7 | 225.8 | 2.65× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 83,526.0 | 31,554.0 | 2.65× faster |
| integer greater equal | 3 elements, int64 | 208.7 | 78.9 | 2.65× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,373.7 | 896.5 | 2.65× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 165.6 | 62.5 | 2.65× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,045.6 | 771.9 | 2.65× faster |
| fromiter | 1,024 elements | 13,618.0 | 5,133.7 | 2.65× faster |
| sqrt | 3 elements | 189.4 | 71.4 | 2.65× faster |
| Output reuse: ceil | 8 × 3, float64 | 201.7 | 76.0 | 2.65× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 2,710.0 | 1,020.0 | 2.66× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 27,061,982.0 | 10,181,782.8 | 2.66× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 274,696.1 | 103,206.2 | 2.66× faster |
| Output reuse: divmod | 512 × 3, float64 | 11,346.3 | 4,256.5 | 2.67× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 1,635,100.3 | 613,266.7 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 26,666.7 | 10,000.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 750.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,211.3 | 1,578.7 | 2.67× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,776.7 | 4,039.2 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 443.0 | 166.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 441.0 | 165.2 | 2.67× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 1,652.4 | 619.0 | 2.67× faster |
| bitwise invert | 3 elements | 182.9 | 68.5 | 2.67× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 18,967.5 | 7,103.7 | 2.67× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 664.3 | 248.8 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 603.1 | 225.8 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,280.1 | 853.5 | 2.67× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 274,652.2 | 102,740.2 | 2.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 167.2 | 62.5 | 2.67× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 26,600.0 | 9,933.3 | 2.68× faster |
| integer multiply | 3 elements, int64 | 206.6 | 77.1 | 2.68× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 1,969.0 | 734.5 | 2.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,335.2 | 870.3 | 2.68× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,287.1 | 852.3 | 2.68× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 26,666.7 | 9,933.3 | 2.68× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,563.3 | 954.7 | 2.68× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 436.3 | 162.5 | 2.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 523.4 | 194.9 | 2.69× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,533.3 | 570.8 | 2.69× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 39,701.0 | 14,779.0 | 2.69× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,732.8 | 645.0 | 2.69× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 26,700.0 | 9,933.3 | 2.69× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 274,831.0 | 102,233.2 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,564.1 | 953.5 | 2.69× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 26,633.3 | 9,900.0 | 2.69× faster |
| integer minimum | 3 elements, int64 | 189.1 | 70.3 | 2.69× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 361.7 | 134.4 | 2.69× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,938.8 | 1,463.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,582.4 | 958.2 | 2.70× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 4,583.3 | 1,700.0 | 2.70× faster |
| positive | 3 elements | 190.7 | 70.7 | 2.70× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 26,633.3 | 9,866.7 | 2.70× faster |
| Output reuse: floor | 8 × 3, float64 | 201.3 | 74.5 | 2.70× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 445.3 | 164.8 | 2.70× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,166.7 | 801.8 | 2.70× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 26,666.7 | 9,866.7 | 2.70× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 426.6 | 157.8 | 2.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 441.4 | 163.3 | 2.70× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 20,555.5 | 7,602.0 | 2.70× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,088.0 | 402.2 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,573.4 | 951.2 | 2.71× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| logical and | 1,024 elements | 692.9 | 256.0 | 2.71× faster |
| integer positive | 3 elements, int64 | 191.1 | 70.6 | 2.71× faster |
| transpose | 1 × 3 | 224.0 | 82.7 | 2.71× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 39,597.5 | 14,626.5 | 2.71× faster |
| logical xor | 3 elements | 203.1 | 75.0 | 2.71× faster |
| squeeze | 1 × 3 | 165.2 | 61.0 | 2.71× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 9,714.3 | 3,585.7 | 2.71× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 85,154.0 | 31,430.0 | 2.71× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 362.1 | 133.6 | 2.71× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 16,633.3 | 6,133.3 | 2.71× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 447.3 | 164.8 | 2.71× faster |
| integer add | 3 elements, int64 | 202.2 | 74.5 | 2.71× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 483.0 | 178.0 | 2.71× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 4,975.0 | 1,833.3 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,400.0 | 2.71× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 26,600.0 | 9,800.0 | 2.71× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,220.0 | 449.2 | 2.72× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,349.1 | 864.9 | 2.72× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 2,154.4 | 793.0 | 2.72× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,332.0 | 857.8 | 2.72× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 74,700.0 | 27,466.7 | 2.72× faster |
| divmod | 1,024 elements | 7,582.8 | 2,787.3 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,564.8 | 942.2 | 2.72× faster |
| frombuffer.offset | 1,024 elements | 277.8 | 102.0 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 432.0 | 158.6 | 2.72× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 373.3 | 137.0 | 2.72× faster |
| frombuffer.offset | 3 elements | 270.5 | 99.3 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,209.4 | 810.5 | 2.73× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 8,633.3 | 3,166.7 | 2.73× faster |
| Arguments: full like array fill | 512 × 3, float64 | 1,800.0 | 660.0 | 2.73× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,475.0 | 540.0 | 2.73× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,170.0 | 43,572.0 | 2.74× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,328.9 | 850.4 | 2.74× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 13,800.0 | 5,036.4 | 2.74× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 429.3 | 156.6 | 2.74× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,745.5 | 636.0 | 2.74× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 27,833.3 | 10,133.3 | 2.75× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 20,914.5 | 7,611.0 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 550.8 | 200.4 | 2.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 537.1 | 195.3 | 2.75× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 4,583.3 | 1,666.7 | 2.75× faster |
| integer negative | 3 elements, int64 | 188.7 | 68.6 | 2.75× faster |
| round | 1,024 elements | 670.8 | 243.7 | 2.75× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,456.0 | 529.0 | 2.75× faster |
| divide | 3 elements | 204.8 | 74.4 | 2.75× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,694.5 | 1,704.7 | 2.75× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 201.8 | 73.2 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,717.2 | 986.3 | 2.75× faster |
| reshape | 3 elements | 374.0 | 135.8 | 2.76× faster |
| diag | 32 elements | 794.0 | 288.0 | 2.76× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,673.7 | 607.0 | 2.76× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 495.5 | 179.5 | 2.76× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,164.9 | 784.2 | 2.76× faster |
| true divide | 3 elements | 204.2 | 74.0 | 2.76× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 13,181.8 | 4,772.7 | 2.76× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,324,020.0 | 478,960.0 | 2.76× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 426.6 | 154.3 | 2.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,715.6 | 1,704.7 | 2.77× faster |
| add | 3 elements | 209.7 | 75.8 | 2.77× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 431.2 | 155.9 | 2.77× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,431.5 | 43,129.0 | 2.77× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,367.7 | 493.8 | 2.77× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 465.2 | 168.0 | 2.77× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 432.8 | 156.2 | 2.77× faster |
| bitwise not | 3 elements | 190.9 | 68.9 | 2.77× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 8,500.0 | 3,066.7 | 2.77× faster |
| Arguments: transpose axes | 8 × 3, float64 | 270.2 | 97.5 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,050.0 | 1,100.0 | 2.77× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 31,266.7 | 11,266.7 | 2.78× faster |
| logical not | 3 elements | 193.0 | 69.5 | 2.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 427.3 | 153.9 | 2.78× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 9,533.3 | 3,433.3 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| multiply | 3 elements | 207.4 | 74.6 | 2.78× faster |
| 2D vector absolute value | pre-existing rows | 190.2 | 68.4 | 2.78× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 825.0 | 296.5 | 2.78× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 459.8 | 165.2 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 1,759.8 | 632.4 | 2.78× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 8,533.3 | 3,066.7 | 2.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 442.6 | 159.0 | 2.78× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,261.4 | 812.3 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 424.2 | 152.3 | 2.78× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 8,633.3 | 3,100.0 | 2.78× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 426.6 | 153.1 | 2.79× faster |
| bitwise or | 3 elements | 205.0 | 73.6 | 2.79× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,763.0 | 2,786.0 | 2.79× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 1,747.9 | 627.1 | 2.79× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 427.3 | 153.1 | 2.79× faster |
| bitwise and | 3 elements | 205.3 | 73.5 | 2.79× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 621.5 | 222.5 | 2.79× faster |
| integer operator.remainder | 3 elements, int64 | 210.6 | 75.4 | 2.79× faster |
| Arguments: take clip | 8 × 3, float64 | 520.5 | 186.2 | 2.79× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,608.3 | 933.3 | 2.79× faster |
| floor | 3 elements | 194.7 | 69.7 | 2.80× faster |
| logical or | 3 elements | 214.1 | 76.6 | 2.80× faster |
| operator.floordiv | 3 elements | 212.1 | 75.8 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 430.5 | 153.9 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 478.9 | 171.1 | 2.80× faster |
| Arguments: diag offset | 8 × 3, float64 | 512.3 | 183.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| integer absolute | 3 elements, int64 | 192.4 | 68.7 | 2.80× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,341.0 | 96,185.5 | 2.80× faster |
| Arguments: interp boundaries | 8 elements | 791.2 | 282.5 | 2.80× faster |
| 3D vector absolute value | pre-existing rows | 193.6 | 69.0 | 2.80× faster |
| integer subtract | 3 elements, int64 | 205.8 | 73.4 | 2.80× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 1,758.3 | 627.1 | 2.80× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 88,633.3 | 31,600.0 | 2.80× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 438.3 | 156.3 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 427.3 | 152.3 | 2.81× faster |
| diff | 1,024 elements | 1,157.3 | 412.5 | 2.81× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 446.1 | 159.0 | 2.81× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,595.8 | 925.0 | 2.81× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 631.5 | 225.0 | 2.81× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 421.1 | 150.0 | 2.81× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 456.3 | 162.5 | 2.81× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,270.8 | 452.3 | 2.81× faster |
| minimum | 3 elements | 207.5 | 73.8 | 2.81× faster |
| integer abs | 3 elements, int64 | 193.2 | 68.7 | 2.81× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 16,400.0 | 5,833.3 | 2.81× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 9,466.7 | 3,366.7 | 2.81× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,288.5 | 813.8 | 2.81× faster |
| right shift | 3 elements | 204.7 | 72.8 | 2.81× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,163.0 | 768.8 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 430.9 | 153.1 | 2.81× faster |
| logical and | 3 elements | 216.0 | 76.7 | 2.81× faster |
| subtract | 3 elements | 208.0 | 73.8 | 2.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 171.9 | 60.9 | 2.82× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 1,745.8 | 618.7 | 2.82× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 1,752.1 | 620.8 | 2.82× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,617.0 | 572.7 | 2.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 4,206.8 | 1,489.8 | 2.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 428.1 | 151.6 | 2.82× faster |
| Arguments: fromiter count | 512 Python integers | 6,610.0 | 2,340.0 | 2.82× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 1,754.2 | 620.8 | 2.83× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 613.3 | 217.0 | 2.83× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,737.8 | 3,798.8 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 465.6 | 164.5 | 2.83× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 1,752.1 | 618.7 | 2.83× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 13,795.0 | 4,870.0 | 2.83× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 1,764.6 | 622.9 | 2.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 1,754.2 | 618.7 | 2.84× faster |
| ceil | 3 elements | 192.2 | 67.8 | 2.84× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 540.6 | 190.6 | 2.84× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,600.0 | 916.7 | 2.84× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,177.5 | 415.0 | 2.84× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 4,740.0 | 1,670.0 | 2.84× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 17,033.3 | 6,000.0 | 2.84× faster |
| fmin.different | 3 elements | 249.2 | 87.7 | 2.84× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 4,975.0 | 1,750.0 | 2.84× faster |
| negative | 3 elements | 197.8 | 69.6 | 2.84× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 1,652.4 | 581.0 | 2.84× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 11,300.0 | 3,971.4 | 2.85× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,608.3 | 916.7 | 2.85× faster |
| absolute | 3 elements | 196.1 | 68.9 | 2.85× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,032.5 | 1,416.5 | 2.85× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 442,500.0 | 155,400.0 | 2.85× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 438.3 | 153.9 | 2.85× faster |
| Array method: prod | 3 elements | 372.5 | 130.8 | 2.85× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,075.2 | 1,429.5 | 2.85× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,112.5 | 1,091.7 | 2.85× faster |
| squared distance | 1,024 elements | 1,047.9 | 367.5 | 2.85× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,046.0 | 1,418.5 | 2.85× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 970.0 | 340.0 | 2.85× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,501.8 | 526.3 | 2.85× faster |
| logical or | 1,024 elements | 730.5 | 255.9 | 2.86× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 23,033.3 | 8,066.7 | 2.86× faster |
| bitwise xor | 3 elements | 209.0 | 73.2 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,684.4 | 939.8 | 2.86× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 13,581.8 | 4,754.5 | 2.86× faster |
| sign | 3 elements | 196.1 | 68.6 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,426.3 | 849.1 | 2.86× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 439.8 | 153.9 | 2.86× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,142.3 | 749.5 | 2.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 567.2 | 198.4 | 2.86× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,754.0 | 1,663.0 | 2.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 443.4 | 155.1 | 2.86× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 23,066.7 | 8,066.7 | 2.86× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,338.6 | 817.5 | 2.86× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,612.5 | 912.5 | 2.86× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 23,100.0 | 8,066.7 | 2.86× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 23,100.0 | 8,066.7 | 2.86× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 23,100.0 | 8,066.7 | 2.86× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 23,100.0 | 8,066.7 | 2.86× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 427.3 | 149.2 | 2.86× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,926.6 | 1,021.9 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 351.6 | 122.7 | 2.87× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 13,749.5 | 4,793.0 | 2.87× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 65,700.0 | 22,900.0 | 2.87× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,004.2 | 350.0 | 2.87× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 23,066.7 | 8,033.3 | 2.87× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 29,100.0 | 10,133.3 | 2.87× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 262,506.6 | 91,392.5 | 2.87× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 437.9 | 152.3 | 2.87× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.87× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,533.3 | 533.3 | 2.87× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 23,100.0 | 8,033.3 | 2.88× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 653,420.0 | 227,160.0 | 2.88× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,166.3 | 752.7 | 2.88× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 1,671.9 | 580.7 | 2.88× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 41,273.0 | 14,332.0 | 2.88× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 72,000.0 | 24,966.7 | 2.88× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,620.8 | 908.3 | 2.89× faster |
| Arguments: eye dtype | 8 × 3, int64 | 624.0 | 216.2 | 2.89× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 11,471.4 | 3,971.4 | 2.89× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 262,205.1 | 90,741.5 | 2.89× faster |
| diagonal | 32 × 32 | 374.5 | 129.5 | 2.89× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,455.5 | 848.8 | 2.89× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 573.5 | 198.2 | 2.89× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 403.5 | 139.3 | 2.90× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 17,462.5 | 6,025.0 | 2.90× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,320.0 | 455.4 | 2.90× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 79,533.3 | 27,433.3 | 2.90× faster |
| left shift | 3 elements | 208.8 | 72.0 | 2.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 558.2 | 192.2 | 2.90× faster |
| diagonal | 1 × 3 | 376.5 | 129.5 | 2.91× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,171.4 | 2,466.7 | 2.91× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,383.8 | 5,289.0 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 121,062.0 | 41,594.7 | 2.91× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 430.1 | 147.7 | 2.91× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,658.3 | 912.5 | 2.91× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,145.8 | 1,079.2 | 2.92× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 121,868.5 | 41,792.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| Arguments: searchsorted right | 512 elements | 525.0 | 180.0 | 2.92× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 17,924.9 | 6,143.5 | 2.92× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 9,214.3 | 3,157.1 | 2.92× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,530.0 | 524.0 | 2.92× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 555.1 | 189.8 | 2.92× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 17,815.7 | 6,092.7 | 2.92× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 425.0 | 145.3 | 2.92× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,435.4 | 490.8 | 2.92× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,633.3 | 900.0 | 2.93× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,181.2 | 1,429.0 | 2.93× faster |
| atleast 2d | 1,024 elements | 297.0 | 101.5 | 2.93× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 17,909.6 | 6,119.5 | 2.93× faster |
| arange: integer step | 10,000 elements | 2,819.3 | 963.3 | 2.93× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 23,433.3 | 8,000.0 | 2.93× faster |
| Arguments: reshape copy | 8 × 3, float64 | 549.3 | 187.5 | 2.93× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,043.7 | 356.3 | 2.93× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 17,907.2 | 6,109.5 | 2.93× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 3,366.7 | 1,147.6 | 2.93× faster |
| Arguments: repeat counts | 8 × 3, float64 | 466.0 | 158.8 | 2.94× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 514.5 | 175.3 | 2.94× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 448.4 | 152.7 | 2.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,350.0 | 800.0 | 2.94× faster |
| fliplr | 1,024 elements | 212.2 | 72.2 | 2.94× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 1,701.8 | 578.9 | 2.94× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 432.0 | 146.9 | 2.94× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,307.0 | 784.2 | 2.94× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 764.2 | 259.7 | 2.94× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,763.6 | 1,618.2 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,688.7 | 913.3 | 2.94× faster |
| arange | 1,024 elements | 497.7 | 169.0 | 2.94× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 431.6 | 146.5 | 2.95× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 4,666.7 | 1,583.3 | 2.95× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,379.2 | 1,485.5 | 2.95× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 429.7 | 145.7 | 2.95× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 430.9 | 146.1 | 2.95× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 432.0 | 146.5 | 2.95× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 23,500.0 | 7,966.7 | 2.95× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 28,333.3 | 9,600.0 | 2.95× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,182.8 | 739.2 | 2.95× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 563.3 | 190.6 | 2.95× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 4,583.3 | 1,550.0 | 2.96× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 4,583.3 | 1,550.0 | 2.96× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,471.4 | 2,523.8 | 2.96× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 1,128.5 | 381.0 | 2.96× faster |
| divmod | 3 elements | 486.4 | 164.2 | 2.96× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 3,414.3 | 1,152.4 | 2.96× faster |
| round.decimals | 3 elements | 1,226.5 | 413.8 | 2.96× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,336.9 | 450.8 | 2.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,687.1 | 905.9 | 2.97× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,341.0 | 1,463.3 | 2.97× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 2,439.5 | 822.3 | 2.97× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 18,287.5 | 6,162.5 | 2.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,800.0 | 3,300.0 | 2.97× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,690.2 | 43,949.2 | 2.97× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,673.0 | 898.8 | 2.97× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 18,775.0 | 6,312.5 | 2.97× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 52,733.7 | 17,700.0 | 2.98× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 9,157.1 | 3,071.4 | 2.98× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 23,766.7 | 7,966.7 | 2.98× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,250.0 | 3,100.0 | 2.98× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,180.0 | 43,625.2 | 2.98× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 3,969.3 | 1,329.0 | 2.99× faster |
| invert | 3 elements | 203.1 | 68.0 | 2.99× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 4,783.3 | 1,600.0 | 2.99× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,060.0 | 1,357.7 | 2.99× faster |
| around.decimals | 3 elements | 1,247.2 | 417.0 | 2.99× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,270.3 | 1,427.0 | 2.99× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 18,762.5 | 6,262.5 | 3.00× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,219.0 | 1,407.2 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,647.3 | 882.8 | 3.00× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 3,700.0 | 1,233.5 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 7,242.9 | 2,414.3 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 462.9 | 154.3 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 9,257.1 | 3,085.7 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,354.7 | 1,451.0 | 3.00× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 53,233.3 | 17,733.3 | 3.00× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 262,445.2 | 87,366.5 | 3.00× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 80,800.0 | 26,866.7 | 3.01× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 467.6 | 155.5 | 3.01× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,281.3 | 1,423.2 | 3.01× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 503.1 | 167.2 | 3.01× faster |
| bool | scalar 1,024 | 159.5 | 53.0 | 3.01× faster |
| array equal | 1,024 elements | 880.2 | 292.2 | 3.01× faster |
| atleast 2d | 3 elements | 293.0 | 97.2 | 3.01× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 454.3 | 150.8 | 3.01× faster |
| bool | scalar 3 | 158.2 | 52.5 | 3.01× faster |
| 2D vector component-wise division | pre-existing rows | 202.3 | 67.1 | 3.02× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 23,966.7 | 7,933.3 | 3.02× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 1,793.7 | 593.7 | 3.02× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,400.0 | 8,075.0 | 3.02× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 367.2 | 121.5 | 3.02× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 264,084.5 | 87,311.7 | 3.02× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 7,376.2 | 2,438.1 | 3.03× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,361.9 | 2,433.3 | 3.03× faster |
| integer maximum | 3 elements, int64 | 201.8 | 66.7 | 3.03× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 565.2 | 186.7 | 3.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,000.0 | 3,300.0 | 3.03× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 4,975.0 | 1,641.7 | 3.03× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 7,381.0 | 2,433.3 | 3.03× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,406.2 | 1,452.5 | 3.03× faster |
| integer not equal | 3 elements, int64 | 206.8 | 68.2 | 3.03× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,233.3 | 1,395.2 | 3.03× faster |
| integer less equal | 3 elements, int64 | 206.8 | 68.1 | 3.03× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 555.1 | 182.8 | 3.04× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,637.5 | 8,112.5 | 3.04× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,370.0 | 451.0 | 3.04× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,531.0 | 504.0 | 3.04× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,771.0 | 1,570.5 | 3.04× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 562.5 | 185.2 | 3.04× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 26,233.3 | 8,633.3 | 3.04× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,331.7 | 1,425.0 | 3.04× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 456,033.3 | 149,933.3 | 3.04× faster |
| Output reuse: copysign | 512 × 3, float64 | 891.7 | 293.0 | 3.04× faster |
| integer equal | 3 elements, int64 | 207.1 | 68.0 | 3.04× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 512.1 | 168.0 | 3.05× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,347.0 | 1,425.0 | 3.05× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 531.6 | 174.2 | 3.05× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,555.0 | 509.0 | 3.06× faster |
| integer less | 3 elements, int64 | 207.7 | 68.0 | 3.06× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,090.0 | 1,663.5 | 3.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,100.0 | 3,300.0 | 3.06× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 53,166.7 | 17,366.7 | 3.06× faster |
| integer greater | 3 elements, int64 | 208.9 | 68.2 | 3.06× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,307.3 | 1,406.3 | 3.06× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 607.8 | 198.4 | 3.06× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,371.0 | 447.5 | 3.06× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,098.5 | 1,337.3 | 3.06× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,200.0 | 3,000.0 | 3.07× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,200.0 | 3,000.0 | 3.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 750.0 | 3.07× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 218,966.7 | 71,400.0 | 3.07× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 302.3 | 98.5 | 3.07× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 53,200.0 | 17,333.3 | 3.07× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,937.5 | 8,125.0 | 3.07× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,955.5 | 1,614.5 | 3.07× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 220,440.0 | 71,780.0 | 3.07× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,150.9 | 700.0 | 3.07× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,381.0 | 449.0 | 3.08× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,088.5 | 1,329.0 | 3.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,000.0 | 650.0 | 3.08× faster |
| flip | 3 elements | 257.0 | 83.5 | 3.08× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,399.3 | 1,428.8 | 3.08× faster |
| where | 3 elements | 404.0 | 131.2 | 3.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 3D vector component-wise division | pre-existing rows | 200.5 | 65.0 | 3.09× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 18,400.0 | 5,962.5 | 3.09× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 504.3 | 163.3 | 3.09× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,321.0 | 1,397.5 | 3.09× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 53,100.0 | 17,166.7 | 3.09× faster |
| flip | 1,024 elements | 264.7 | 85.5 | 3.10× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,937.5 | 8,050.0 | 3.10× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,587.7 | 835.1 | 3.10× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 53,200.0 | 17,166.7 | 3.10× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 222,300.0 | 71,720.0 | 3.10× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 3,981.8 | 1,284.0 | 3.10× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,796.5 | 2,513.5 | 3.10× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,000.0 | 2,900.0 | 3.10× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,000.0 | 2,900.0 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,912.1 | 937.9 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,975.4 | 957.8 | 3.11× faster |
| 3D vector component-wise multiplication | pre-existing rows | 206.4 | 66.4 | 3.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,969.9 | 955.5 | 3.11× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,432.5 | 1,426.0 | 3.11× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 71,100.0 | 22,866.7 | 3.11× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 221,540.0 | 71,240.0 | 3.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 660.9 | 212.5 | 3.11× faster |
| greater | 3 elements | 213.3 | 68.6 | 3.11× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 18,312.5 | 5,887.5 | 3.11× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,309.0 | 1,385.2 | 3.11× faster |
| operator.divmod | 3 elements | 486.8 | 156.5 | 3.11× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 476.6 | 153.1 | 3.11× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 276,179.0 | 88,725.2 | 3.11× faster |
| interp.periodic | 1,024 elements | 26,862.2 | 8,628.7 | 3.11× faster |
| equal | 3 elements | 213.2 | 68.5 | 3.11× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 247.0 | 79.2 | 3.12× faster |
| less equal | 3 elements | 214.6 | 68.9 | 3.12× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,013.0 | 1,287.3 | 3.12× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 504.3 | 161.7 | 3.12× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 222,260.0 | 71,200.0 | 3.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 580.9 | 185.9 | 3.12× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 477.3 | 152.7 | 3.13× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 276,424.5 | 88,391.0 | 3.13× faster |
| trace | 1 × 3 | 557.5 | 178.3 | 3.13× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 78,766.7 | 25,166.7 | 3.13× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 2,706.2 | 864.6 | 3.13× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 507.4 | 162.1 | 3.13× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 276,119.7 | 88,195.0 | 3.13× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,987.5 | 1,273.3 | 3.13× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 78,833.3 | 25,166.7 | 3.13× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 43,096.5 | 13,756.0 | 3.13× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 487.1 | 155.5 | 3.13× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,920.3 | 932.0 | 3.13× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 503.5 | 160.5 | 3.14× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 571.1 | 182.0 | 3.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 483.2 | 153.9 | 3.14× faster |
| not equal | 3 elements | 214.1 | 68.2 | 3.14× faster |
| 2D vector negation | pre-existing rows | 194.2 | 61.8 | 3.14× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 92,633.3 | 29,466.7 | 3.14× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 275,073.7 | 87,479.5 | 3.14× faster |
| integer operator.negative | 3 elements, int64 | 195.3 | 62.1 | 3.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,954.3 | 939.1 | 3.15× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 275,891.0 | 87,694.5 | 3.15× faster |
| integer operator.positive | 3 elements, int64 | 196.7 | 62.5 | 3.15× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 474.6 | 150.8 | 3.15× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 505.9 | 160.5 | 3.15× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,927.3 | 1,563.6 | 3.15× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 274,391.5 | 87,033.5 | 3.15× faster |
| 2D vector unary plus | pre-existing rows | 193.8 | 61.4 | 3.15× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,262.5 | 400.0 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 465.2 | 147.3 | 3.16× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 609.8 | 193.0 | 3.16× faster |
| greater equal | 3 elements | 217.2 | 68.7 | 3.16× faster |
| intp | scalar 3 | 157.3 | 49.7 | 3.16× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 223,000.0 | 70,533.3 | 3.16× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 276,337.7 | 87,401.7 | 3.16× faster |
| 3D vector unary plus | pre-existing rows | 195.4 | 61.8 | 3.16× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 505.5 | 159.8 | 3.16× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 276,537.7 | 87,388.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 483.6 | 152.7 | 3.17× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 275,636.7 | 87,046.2 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 611.3 | 193.0 | 3.17× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,758.8 | 554.8 | 3.17× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 253,175.1 | 79,855.5 | 3.17× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 275,903.7 | 87,013.2 | 3.17× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 277,248.5 | 87,428.5 | 3.17× faster |
| Arguments: full like array fill | 8 × 3, float64 | 468.7 | 147.8 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 490.2 | 154.3 | 3.18× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 475.4 | 149.6 | 3.18× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,194.5 | 1,319.8 | 3.18× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 55,533.3 | 17,466.7 | 3.18× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 55,533.3 | 17,466.7 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,935.5 | 922.7 | 3.18× faster |
| vector norm: ord=3, axis=0 | 8 elements | 1,750.0 | 550.0 | 3.18× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 276,705.5 | 86,926.0 | 3.18× faster |
| sort | 3 elements, non-monotonic | 466.8 | 146.5 | 3.19× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 55,033.3 | 17,266.7 | 3.19× faster |
| integer operator.invert | 3 elements, int64 | 198.2 | 62.2 | 3.19× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,060.3 | 646.3 | 3.19× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 73,466.7 | 23,033.3 | 3.19× faster |
| integer operator.absolute | 3 elements, int64 | 198.2 | 62.1 | 3.19× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 253,606.0 | 79,461.3 | 3.19× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 2,883.1 | 903.1 | 3.19× faster |
| cumprod | 1,024 elements | 3,537.5 | 1,107.3 | 3.19× faster |
| unique: return index | 512 elements | 7,260.0 | 2,270.0 | 3.20× faster |
| 3D vector negation | pre-existing rows | 198.4 | 62.0 | 3.20× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 270,900.0 | 84,620.0 | 3.20× faster |
| Array method: max | 1,024 elements | 381.5 | 119.1 | 3.20× faster |
| array | 1,024 elements | 16,528.0 | 5,160.5 | 3.20× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 3,676.2 | 1,147.6 | 3.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,450.0 | 2,950.0 | 3.20× faster |
| operator.xor | 3 elements | 211.9 | 66.1 | 3.20× faster |
| integer divmod | 3 elements, int64 | 463.8 | 144.7 | 3.21× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 485.9 | 151.6 | 3.21× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 11,271.4 | 3,514.3 | 3.21× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 253,171.2 | 78,876.7 | 3.21× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 268,740.0 | 83,700.0 | 3.21× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,980.7 | 1,239.8 | 3.21× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 509.8 | 158.6 | 3.21× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 28,500.0 | 8,866.7 | 3.21× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 2,701.5 | 840.0 | 3.22× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,701.5 | 840.0 | 3.22× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 81,800.0 | 25,433.3 | 3.22× faster |
| Output reuse: argmax | 8 × 3, float64 | 448.0 | 139.3 | 3.22× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,756,520.2 | 545,860.0 | 3.22× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 512.9 | 159.4 | 3.22× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 55,566.7 | 17,266.7 | 3.22× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,287.5 | 400.0 | 3.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 493.4 | 153.1 | 3.22× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 435.0 | 135.0 | 3.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 496.5 | 153.9 | 3.23× faster |
| Array method: sum | 1,024 elements | 437.5 | 135.6 | 3.23× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 520.7 | 161.3 | 3.23× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 821.5 | 254.5 | 3.23× faster |
| Array method: min | 1,024 elements | 384.9 | 119.2 | 3.23× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 539.8 | 167.2 | 3.23× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 634.5 | 196.5 | 3.23× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 46,894.5 | 14,494.0 | 3.24× faster |
| vecdot | 1,024 elements | 761.3 | 235.0 | 3.24× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 18,587.5 | 5,737.5 | 3.24× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,042.9 | 1,247.6 | 3.24× faster |
| random.uniform | 1,024 elements | 4,532.2 | 1,398.3 | 3.24× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 78,800.0 | 24,300.0 | 3.24× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 833.5 | 257.0 | 3.24× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 7,261.9 | 2,238.1 | 3.24× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 55,600.0 | 17,133.3 | 3.25× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 92,533.3 | 28,500.0 | 3.25× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 11,271.4 | 3,471.4 | 3.25× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 3,612.5 | 1,112.5 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 477.0 | 146.9 | 3.25× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 2,904.0 | 894.0 | 3.25× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 11,185.7 | 3,442.9 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 1,881.7 | 579.0 | 3.25× faster |
| Arguments: randint dtype | 512 Boolean elements | 2,520.0 | 775.0 | 3.25× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 75,366.7 | 23,166.7 | 3.25× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 615.0 | 189.0 | 3.25× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,790,840.2 | 550,040.0 | 3.26× faster |
| Contour: add row in-place | 31 × 3, float64 | 451.0 | 138.5 | 3.26× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,133.2 | 1,269.0 | 3.26× faster |
| Arguments: argsort axis | 512 × 3, float64 | 25,165.0 | 7,720.0 | 3.26× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 400,160.2 | 122,680.0 | 3.26× faster |
| fliplr | 3 elements | 215.5 | 66.0 | 3.27× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 17,094.5 | 5,234.8 | 3.27× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 509.0 | 155.9 | 3.27× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 844.3 | 258.5 | 3.27× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 2,769.2 | 847.7 | 3.27× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 878,280.0 | 268,700.2 | 3.27× faster |
| integer operator.bitwise and | 3 elements, int64 | 214.9 | 65.7 | 3.27× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,447.0 | 1,359.0 | 3.27× faster |
| copy | 3 elements | 237.2 | 72.5 | 3.27× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 87,666.7 | 26,766.7 | 3.28× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 501.6 | 153.1 | 3.28× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 93,466.7 | 28,533.3 | 3.28× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 647.0 | 197.5 | 3.28× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 498.0 | 152.0 | 3.28× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,640.0 | 500.0 | 3.28× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 892,160.0 | 271,940.0 | 3.28× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 75,900.0 | 23,133.3 | 3.28× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 747.3 | 227.7 | 3.28× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 6,938.1 | 2,114.3 | 3.28× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| Arguments: take wrap | 8 × 3, float64 | 522.8 | 159.0 | 3.29× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 29,500.0 | 8,966.7 | 3.29× faster |
| Array protocol: iter | 3 int64 elements | 267.9 | 81.4 | 3.29× faster |
| distance | 1,024 elements | 1,375.4 | 417.9 | 3.29× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 5,650.0 | 1,716.7 | 3.29× faster |
| array equiv | 1,024 elements | 971.2 | 295.0 | 3.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 504.3 | 153.1 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,023.4 | 614.1 | 3.30× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 1,780.0 | 540.0 | 3.30× faster |
| random.rand | 3 elements | 356.2 | 108.0 | 3.30× faster |
| 3D vector subtraction | pre-existing rows | 219.6 | 66.6 | 3.30× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 510.5 | 154.7 | 3.30× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,073.0 | 1,233.7 | 3.30× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,456.1 | 743.9 | 3.30× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 605.5 | 183.2 | 3.30× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 221,266.7 | 66,933.3 | 3.31× faster |
| operator.right shift | 3 elements | 219.3 | 66.3 | 3.31× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,430.0 | 1,340.0 | 3.31× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 13,472.7 | 4,072.7 | 3.31× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 890.8 | 269.2 | 3.31× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 610.2 | 184.4 | 3.31× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 11,585.7 | 3,500.0 | 3.31× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 512.1 | 154.7 | 3.31× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 568.0 | 171.5 | 3.31× faster |
| integer operator.add | 3 elements, int64 | 218.2 | 65.9 | 3.31× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 53,366.7 | 16,100.0 | 3.31× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 563.8 | 170.0 | 3.32× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 523.4 | 157.8 | 3.32× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 13,216.7 | 3,983.3 | 3.32× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 573.0 | 172.7 | 3.32× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,083.0 | 1,229.7 | 3.32× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 1,791.7 | 539.6 | 3.32× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 687.5 | 207.0 | 3.32× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 52,700.0 | 15,866.7 | 3.32× faster |
| Contour: column slice add | 40 × 2, float64 | 463.5 | 139.5 | 3.32× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 486.7 | 146.5 | 3.32× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,946.7 | 1,187.8 | 3.32× faster |
| 2D vector addition | pre-existing rows | 220.1 | 66.2 | 3.32× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 488.3 | 146.9 | 3.32× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 703.5 | 211.5 | 3.33× faster |
| integer operator.multiply | 3 elements, int64 | 219.8 | 66.0 | 3.33× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 18,975.0 | 5,700.0 | 3.33× faster |
| integer operator.subtract | 3 elements, int64 | 219.9 | 66.0 | 3.33× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 609.5 | 183.0 | 3.33× faster |
| operator.left shift | 3 elements | 220.5 | 66.2 | 3.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,192.0 | 1,258.5 | 3.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 607.8 | 182.4 | 3.33× faster |
| 2D vector subtraction | pre-existing rows | 220.5 | 66.2 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 3,625.0 | 1,087.5 | 3.33× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 284,320.0 | 85,240.0 | 3.34× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 498.8 | 149.5 | 3.34× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 243,000.0 | 72,820.0 | 3.34× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 265,067.7 | 79,423.2 | 3.34× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 53,066.7 | 15,900.0 | 3.34× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,191.5 | 357.0 | 3.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,261.3 | 677.3 | 3.34× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 13,366.7 | 4,000.0 | 3.34× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,979.5 | 7,175.5 | 3.34× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 924.2 | 276.5 | 3.34× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 284,960.0 | 85,200.0 | 3.34× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 13,333.3 | 3,983.3 | 3.35× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 679.5 | 203.0 | 3.35× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 493.0 | 147.3 | 3.35× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,209.5 | 2,152.4 | 3.35× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 13,400.0 | 4,000.0 | 3.35× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 640.0 | 191.0 | 3.35× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 402,780.2 | 120,100.0 | 3.35× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 13,416.7 | 4,000.0 | 3.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 636.3 | 189.5 | 3.36× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 13,383.3 | 3,983.3 | 3.36× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 3,890.5 | 1,157.1 | 3.36× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,275.0 | 379.2 | 3.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 746.1 | 221.9 | 3.36× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 242,620.0 | 72,140.0 | 3.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 549.2 | 163.3 | 3.36× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 263,498.7 | 78,312.2 | 3.36× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,182.0 | 945.5 | 3.37× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,832,520.2 | 544,400.0 | 3.37× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 739.2 | 219.6 | 3.37× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,168.5 | 1,237.5 | 3.37× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 2,941.7 | 872.7 | 3.37× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,183.0 | 944.2 | 3.37× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,514.0 | 745.6 | 3.37× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 513.7 | 152.3 | 3.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,150.0 | 3,900.0 | 3.37× faster |
| ix | 1,024 elements | 1,117.5 | 331.3 | 3.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 521.9 | 154.7 | 3.37× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 78,400.0 | 23,233.3 | 3.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| Array method: all | 1,024 elements | 637.9 | 189.0 | 3.38× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 264,289.0 | 78,247.5 | 3.38× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,376.2 | 1,295.2 | 3.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 495.3 | 146.5 | 3.38× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 13,754.5 | 4,063.6 | 3.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 546.1 | 161.3 | 3.38× faster |
| Contour: multiply row | 48 × 2, float64 | 550.5 | 162.5 | 3.39× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,228.6 | 2,133.3 | 3.39× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,235.5 | 364.5 | 3.39× faster |
| Output reuse: logical not | 512 × 3, float64 | 821.8 | 242.3 | 3.39× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 285,840.2 | 84,260.0 | 3.39× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,485.0 | 1,322.0 | 3.39× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 14,928.3 | 4,399.7 | 3.39× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 4,950.0 | 1,458.3 | 3.39× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 2,900.2 | 853.7 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 581.3 | 171.1 | 3.40× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,068.0 | 903.0 | 3.40× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 61,113.5 | 17,984.5 | 3.40× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| trace | 32 × 32 | 586.8 | 172.5 | 3.40× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,185.6 | 348.5 | 3.40× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,726.3 | 507.0 | 3.40× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 13,566.7 | 3,983.3 | 3.41× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 721.0 | 211.5 | 3.41× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 78,333.3 | 22,966.7 | 3.41× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,701,040.4 | 1,084,880.2 | 3.41× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 621.5 | 182.0 | 3.41× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 13,600.0 | 3,983.3 | 3.41× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 553.9 | 162.1 | 3.42× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,200.0 | 350.9 | 3.42× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 534.4 | 156.2 | 3.42× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,188.0 | 1,224.5 | 3.42× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,205.8 | 936.7 | 3.42× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,421.1 | 707.0 | 3.42× faster |
| diag | 3 elements | 608.0 | 177.5 | 3.43× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 261,449.0 | 76,304.5 | 3.43× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 4,941.7 | 1,441.7 | 3.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 700.0 | 3.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 575.0 | 167.6 | 3.43× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,005.0 | 1,750.0 | 3.43× faster |
| vstack | 1,024 elements | 1,385.5 | 403.7 | 3.43× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 790.0 | 230.0 | 3.43× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 54,500.0 | 15,866.7 | 3.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 536.7 | 156.2 | 3.44× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,750.0 | 800.0 | 3.44× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,311.8 | 672.5 | 3.44× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 53,400.0 | 15,533.3 | 3.44× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,475.0 | 429.0 | 3.44× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 5,016.7 | 1,458.3 | 3.44× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 292,220.2 | 84,940.0 | 3.44× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,476.5 | 8,567.0 | 3.44× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,514.0 | 440.0 | 3.44× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 53,566.7 | 15,566.7 | 3.44× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 54,500.0 | 15,833.3 | 3.44× faster |
| Contour: assign row | 40 × 2, float64 | 151.5 | 44.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| intp | scalar 1,024 | 162.0 | 47.0 | 3.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,211.5 | 1,221.7 | 3.45× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,508.3 | 437.5 | 3.45× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 5,033.3 | 1,458.3 | 3.45× faster |
| less | 3 elements | 232.9 | 67.4 | 3.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,400.0 | 3,300.0 | 3.45× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,510.0 | 8,541.0 | 3.46× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 1,770.8 | 512.5 | 3.46× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 12,342.9 | 3,571.4 | 3.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 633.2 | 183.2 | 3.46× faster |
| integer operator.bitwise or | 3 elements, int64 | 220.3 | 63.7 | 3.46× faster |
| Output reuse: logical xor | 512 × 3, float64 | 913.5 | 264.0 | 3.46× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 262,764.7 | 75,927.7 | 3.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,250.0 | 650.0 | 3.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 632.8 | 182.8 | 3.46× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 262,738.5 | 75,898.2 | 3.46× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 54,133.3 | 15,633.3 | 3.46× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 53,333.3 | 15,400.0 | 3.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 535.9 | 154.7 | 3.46× faster |
| broadcast arrays | 1,024 elements | 702.0 | 202.5 | 3.47× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,208.2 | 348.5 | 3.47× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 30,633.3 | 8,833.3 | 3.47× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 52,966.7 | 15,266.7 | 3.47× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,350.0 | 5,575.0 | 3.47× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 531.6 | 153.1 | 3.47× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 18,012.5 | 5,187.5 | 3.47× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 41,456.7 | 11,933.2 | 3.47× faster |
| rollaxis | 16 × 64 | 318.8 | 91.8 | 3.47× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 578.1 | 166.4 | 3.47× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 2,827.7 | 813.8 | 3.47× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 12,400.0 | 3,566.7 | 3.48× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 2,550.0 | 733.3 | 3.48× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 265,787.5 | 76,386.5 | 3.48× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,441.0 | 414.0 | 3.48× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 560.5 | 160.9 | 3.48× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 53,767.0 | 15,433.3 | 3.48× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 7,433.3 | 2,133.3 | 3.48× faster |
| nonzero | 1,024 elements | 1,880.7 | 539.8 | 3.48× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.0 | 164.5 | 3.48× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 53,133.3 | 15,233.3 | 3.49× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 31,342.5 | 8,983.5 | 3.49× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 262,653.2 | 75,281.2 | 3.49× faster |
| Contour: add row in-place | 47 × 2, float64 | 488.5 | 140.0 | 3.49× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 264,689.2 | 75,801.2 | 3.49× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 265,457.0 | 76,006.5 | 3.49× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 486,666.7 | 139,266.7 | 3.49× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 490,166.7 | 139,900.0 | 3.50× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,801.8 | 514.0 | 3.51× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 528.5 | 150.8 | 3.51× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 808.0 | 230.5 | 3.51× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,595.2 | 2,166.7 | 3.51× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,403.0 | 400.0 | 3.51× faster |
| hstack | 1,024 elements | 1,054.5 | 300.4 | 3.51× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 482.8 | 137.5 | 3.51× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 263,350.7 | 74,988.7 | 3.51× faster |
| integer operator.greater | 3 elements, int64 | 214.8 | 61.1 | 3.51× faster |
| integer operator.greater equal | 3 elements, int64 | 216.0 | 61.4 | 3.52× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 645.5 | 183.5 | 3.52× faster |
| Output reuse: take | 8 × 3, float64 | 787.3 | 223.8 | 3.52× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 54,066.7 | 15,366.7 | 3.52× faster |
| broadcast arrays | 3 elements | 660.7 | 187.8 | 3.52× faster |
| integer operator.equal | 3 elements, int64 | 216.2 | 61.4 | 3.52× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 27,700.0 | 7,866.7 | 3.52× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 53,666.7 | 15,233.3 | 3.52× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 53,800.0 | 15,266.7 | 3.52× faster |
| integer operator.less | 3 elements, int64 | 212.7 | 60.3 | 3.52× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 30,666.7 | 8,700.0 | 3.52× faster |
| Output reuse: argmin | 8 × 3, float64 | 471.5 | 133.8 | 3.53× faster |
| integer operator.less equal | 3 elements, int64 | 216.4 | 61.4 | 3.53× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 2,558.3 | 725.0 | 3.53× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,457.1 | 3,528.6 | 3.53× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,077.3 | 588.3 | 3.53× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,409.0 | 399.0 | 3.53× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,617,740.0 | 457,600.0 | 3.54× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 650.0 | 3.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 56,200.0 | 15,866.7 | 3.54× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 12,400.0 | 3,500.0 | 3.54× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 27,666.7 | 7,800.0 | 3.55× faster |
| rollaxis | 1 × 3 | 319.2 | 90.0 | 3.55× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 490.6 | 138.3 | 3.55× faster |
| ix | 3 elements | 1,097.2 | 309.2 | 3.55× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 315.0 | 88.7 | 3.55× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,824.5 | 1,359.0 | 3.55× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 11,190.0 | 3,150.0 | 3.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 2,826.2 | 795.4 | 3.55× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 519.5 | 146.1 | 3.56× faster |
| Arguments: full dtype | 8 × 3, int64 | 489.2 | 137.5 | 3.56× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 215,100.0 | 60,400.0 | 3.56× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,198.2 | 898.0 | 3.56× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,163.5 | 888.0 | 3.56× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,671.8 | 749.8 | 3.56× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 698.5 | 196.0 | 3.56× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,496.9 | 420.0 | 3.56× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 820.0 | 230.0 | 3.57× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,280.0 | 1,200.0 | 3.57× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,083.7 | 864.5 | 3.57× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,152.5 | 883.8 | 3.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 566.0 | 158.6 | 3.57× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 13,833.2 | 3,872.0 | 3.57× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 1,779.2 | 497.9 | 3.57× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,609.1 | 3,527.3 | 3.57× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,159.0 | 1,163.0 | 3.58× faster |
| Output reuse: fmax | 8 × 3, float64 | 321.0 | 89.8 | 3.58× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 83,100.0 | 23,233.3 | 3.58× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 13,784.0 | 3,852.5 | 3.58× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,463.6 | 3,481.8 | 3.58× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 70,666.7 | 19,733.3 | 3.58× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 710.5 | 198.0 | 3.59× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 544.5 | 151.6 | 3.59× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 532.0 | 148.0 | 3.59× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,018.2 | 839.7 | 3.59× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,472.0 | 409.0 | 3.60× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 27,966.7 | 7,766.7 | 3.60× faster |
| Contour: multiply row | 32 × 3, float64 | 511.5 | 142.0 | 3.60× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,275.0 | 5,350.0 | 3.60× faster |
| vecdot | 3 elements | 377.5 | 104.8 | 3.60× faster |
| 2D vector component-wise multiplication | pre-existing rows | 238.7 | 66.2 | 3.61× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,787.5 | 6,875.0 | 3.61× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,634,920.2 | 453,280.2 | 3.61× faster |
| 3D vector addition | pre-existing rows | 239.3 | 66.3 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 599.2 | 166.0 | 3.61× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 28,033.3 | 7,766.7 | 3.61× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 59,200.0 | 16,400.0 | 3.61× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,609.1 | 3,490.9 | 3.61× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 3,612.5 | 1,000.0 | 3.61× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 807.5 | 223.5 | 3.61× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,325.5 | 4,516.5 | 3.61× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 832.5 | 230.0 | 3.62× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,726.5 | 4,344.5 | 3.62× faster |
| Output reuse: all | 512 × 3, float64 | 4,356.8 | 1,202.7 | 3.62× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 3,625.0 | 1,000.0 | 3.62× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,787.5 | 6,837.5 | 3.63× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,188.5 | 879.5 | 3.63× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 9,163.1 | 2,526.2 | 3.63× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,444.0 | 398.0 | 3.63× faster |
| Output reuse: divide | 8 × 3, float64 | 300.3 | 82.8 | 3.63× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 553.5 | 152.3 | 3.63× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 267,160.0 | 73,400.0 | 3.64× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,377.7 | 53,674.7 | 3.64× faster |
| Output reuse: add | 8 × 3, float64 | 299.5 | 82.3 | 3.64× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 801,520.0 | 220,040.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,100.0 | 1,400.0 | 3.64× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,410.0 | 387.0 | 3.64× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 374,742.0 | 102,835.2 | 3.64× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 59,400.0 | 16,300.0 | 3.64× faster |
| Output reuse: maximum | 8 × 3, float64 | 300.8 | 82.5 | 3.65× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,791.2 | 491.2 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 730.0 | 200.0 | 3.65× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 541.8 | 148.4 | 3.65× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 31,033.3 | 8,500.0 | 3.65× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,918.2 | 3,536.4 | 3.65× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,658.5 | 4,286.0 | 3.65× faster |
| Output reuse: remainder | 8 × 3, float64 | 433.0 | 118.5 | 3.65× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 2,968.0 | 812.2 | 3.65× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,473.0 | 403.0 | 3.66× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 264,097.5 | 72,228.5 | 3.66× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,514.3 | 1,233.3 | 3.66× faster |
| Contour: flatnonzero sparse | 2,048 elements | 856.7 | 234.0 | 3.66× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,762.5 | 6,762.5 | 3.66× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 265,006.5 | 72,328.2 | 3.66× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 194,406.7 | 53,028.0 | 3.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,400.0 | 1,200.0 | 3.67× faster |
| Contour: add row in-place | 48 × 2, float64 | 479.0 | 130.5 | 3.67× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,423.8 | 1,204.8 | 3.67× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 807,240.0 | 219,840.2 | 3.67× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,787.5 | 6,750.0 | 3.67× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 24,850.0 | 6,762.5 | 3.67× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 18,612.5 | 5,062.5 | 3.68× faster |
| Output reuse: subtract | 8 × 3, float64 | 302.5 | 82.3 | 3.68× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,422.0 | 386.0 | 3.68× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 2,983.1 | 809.2 | 3.69× faster |
| Output reuse: multiply | 8 × 3, float64 | 309.8 | 84.0 | 3.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,862.9 | 505.1 | 3.69× faster |
| diff | 3 elements | 917.8 | 248.8 | 3.69× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,070.3 | 560.7 | 3.69× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 25,075.0 | 6,787.5 | 3.69× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 317.8 | 86.0 | 3.69× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 2,650.8 | 716.9 | 3.70× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,196.9 | 323.7 | 3.70× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 4,366.7 | 1,181.0 | 3.70× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,080.5 | 832.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 1,883.2 | 508.6 | 3.70× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,164.5 | 854.2 | 3.70× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 25,112.5 | 6,775.0 | 3.71× faster |
| logical not | 1,024 elements | 616.0 | 166.2 | 3.71× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,113.8 | 300.5 | 3.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,195.3 | 591.8 | 3.71× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 278,174.7 | 74,988.0 | 3.71× faster |
| dot | 1,024 elements | 634.6 | 171.0 | 3.71× faster |
| eye | 32 × 32 | 835.0 | 225.0 | 3.71× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,347.6 | 1,171.4 | 3.71× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 24,600.0 | 6,625.0 | 3.71× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,200.5 | 861.8 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 2,915.4 | 784.6 | 3.72× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,828.0 | 3,448.0 | 3.72× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 25,025.0 | 6,725.0 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 354.7 | 95.3 | 3.72× faster |
| int64 | scalar 1,024 | 167.5 | 45.0 | 3.72× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 1,903.5 | 511.2 | 3.72× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,687.5 | 5,287.5 | 3.72× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,043.5 | 817.3 | 3.72× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,044.5 | 817.3 | 3.73× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 2,779.5 | 746.0 | 3.73× faster |
| Output reuse: fmin | 8 × 3, float64 | 313.2 | 84.0 | 3.73× faster |
| Contour: add row in-place | 36 × 2, float64 | 455.0 | 122.0 | 3.73× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,832.2 | 1,027.5 | 3.73× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,412.0 | 52,361.2 | 3.73× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 1,939.8 | 519.7 | 3.73× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,408.2 | 377.3 | 3.73× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,535.0 | 411.0 | 3.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 1,871.1 | 500.8 | 3.74× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 25,175.0 | 6,737.5 | 3.74× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 356.2 | 95.3 | 3.74× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 111,766.7 | 29,900.0 | 3.74× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 860.0 | 230.0 | 3.74× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 2,830.8 | 756.9 | 3.74× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 59,466.7 | 15,900.0 | 3.74× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,763.1 | 738.5 | 3.74× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 111,766.7 | 29,866.7 | 3.74× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,917.2 | 52,349.0 | 3.74× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 111,833.7 | 29,866.7 | 3.74× faster |
| Contour: multiply row | 47 × 2, float64 | 530.0 | 141.5 | 3.75× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 111,866.7 | 29,866.7 | 3.75× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 251,400.0 | 67,100.0 | 3.75× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 592.0 | 158.0 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 498.0 | 132.8 | 3.75× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 594.0 | 158.2 | 3.75× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 357.8 | 95.3 | 3.75× faster |
| Arguments: diff order axis | 8 × 3, float64 | 1,841.5 | 490.0 | 3.76× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,197.9 | 318.6 | 3.76× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 309,222.2 | 82,211.0 | 3.76× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,929.2 | 1,044.5 | 3.76× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,078.5 | 552.0 | 3.77× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 852.0 | 226.0 | 3.77× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,151.3 | 835.5 | 3.77× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,761.9 | 2,057.1 | 3.77× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 5,853.0 | 1,550.3 | 3.78× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,900.0 | 15,066.7 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,179.5 | 841.3 | 3.78× faster |
| Output reuse: floor divide | 8 × 3, float64 | 447.0 | 118.2 | 3.78× faster |
| int64 | scalar 3 | 172.0 | 45.5 | 3.78× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 52,933.3 | 14,000.0 | 3.78× faster |
| 2D vector cross product | pre-existing rows | 238.4 | 63.0 | 3.78× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 259,960.0 | 68,680.2 | 3.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,866.4 | 493.0 | 3.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,893.4 | 500.0 | 3.79× faster |
| array equal | 3 elements | 642.0 | 169.5 | 3.79× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,205.0 | 1,110.0 | 3.79× faster |
| flatnonzero | 3 elements | 577.8 | 152.5 | 3.79× faster |
| Contour: multiply row | 36 × 2, float64 | 511.5 | 135.0 | 3.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 1,946.5 | 513.7 | 3.79× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 27,652.5 | 7,290.5 | 3.79× faster |
| Contour: multiply row | 40 × 2, float64 | 523.5 | 138.0 | 3.79× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 361.7 | 95.3 | 3.80× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 880.4 | 232.0 | 3.80× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 1,969.5 | 518.8 | 3.80× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,909.7 | 1,029.8 | 3.80× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,025.0 | 533.2 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 558.6 | 146.9 | 3.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 564.8 | 148.4 | 3.81× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,124.6 | 3,184.4 | 3.81× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,199.6 | 1,102.0 | 3.81× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 363.3 | 95.3 | 3.81× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 1,903.5 | 499.2 | 3.81× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 505.1 | 132.4 | 3.81× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,010.8 | 789.2 | 3.81× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 27,605.5 | 7,235.0 | 3.82× faster |
| eye | 2 × 2 | 603.2 | 158.0 | 3.82× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,211.2 | 841.0 | 3.82× faster |
| Contour: multiply row | 31 × 3, float64 | 527.0 | 138.0 | 3.82× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,214.4 | 317.5 | 3.82× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,530.0 | 400.0 | 3.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 364.8 | 95.3 | 3.83× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 935.5 | 244.3 | 3.83× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 2,881.5 | 752.3 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| unique: return counts | 512 elements | 5,610.0 | 1,460.0 | 3.84× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 189,335.0 | 49,229.2 | 3.85× faster |
| Contour: add row in-place | 32 × 3, float64 | 497.0 | 129.0 | 3.85× faster |
| argsort | 3 elements, non-monotonic | 566.7 | 147.0 | 3.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 504.7 | 130.9 | 3.86× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,006.3 | 260.4 | 3.86× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,578.0 | 408.0 | 3.87× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 401,232.5 | 103,643.0 | 3.87× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 490.2 | 126.6 | 3.87× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,466.7 | 1,152.4 | 3.88× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,121.7 | 805.3 | 3.88× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 872.3 | 224.6 | 3.88× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 519.5 | 133.6 | 3.89× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,443.0 | 1,655.5 | 3.89× faster |
| flatnonzero | 1,024 elements | 2,186.5 | 561.8 | 3.89× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 2,800.0 | 718.5 | 3.90× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,238.6 | 317.5 | 3.90× faster |
| Output reuse: copysign | 8 × 3, float64 | 319.3 | 81.8 | 3.91× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 492.6 | 125.8 | 3.92× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 123,231.5 | 31,460.7 | 3.92× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 122,730.5 | 31,332.5 | 3.92× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 546.5 | 139.5 | 3.92× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,088.7 | 788.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,100.0 | 1,300.0 | 3.92× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 177,804.5 | 45,308.7 | 3.92× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 120,166.7 | 30,600.0 | 3.93× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,316.0 | 335.0 | 3.93× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,287.5 | 49,675.5 | 3.93× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,545.5 | 3,190.9 | 3.93× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,543.0 | 392.0 | 3.94× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,942.7 | 493.5 | 3.94× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,712.5 | 5,260.0 | 3.94× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 19,200.0 | 4,875.0 | 3.94× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,051.5 | 774.5 | 3.94× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 196,247.7 | 49,796.7 | 3.94× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,304.8 | 1,852.4 | 3.94× faster |
| 2D vector addition | indexed row, tuple as right operand | 425.4 | 107.8 | 3.95× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,946.3 | 746.0 | 3.95× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,362.5 | 4,900.0 | 3.95× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,700.0 | 6,500.0 | 3.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,350.0 | 1,100.0 | 3.95× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,582.0 | 400.0 | 3.96× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,092.0 | 781.3 | 3.96× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 2,700.0 | 681.8 | 3.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,604.7 | 49,380.0 | 3.96× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 484.4 | 122.3 | 3.96× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,821.2 | 963.5 | 3.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 5,950.0 | 1,500.0 | 3.97× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,361.2 | 847.3 | 3.97× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 2,709.1 | 681.8 | 3.97× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,071.5 | 772.7 | 3.97× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,065.2 | 268.0 | 3.98× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,510.8 | 380.0 | 3.98× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 120,066.7 | 30,200.0 | 3.98× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,397.9 | 351.5 | 3.98× faster |
| Output reuse: prod | 512 × 3, float64 | 3,729.5 | 937.8 | 3.98× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 22,921.2 | 5,759.8 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 488.3 | 122.7 | 3.98× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 31,333.3 | 7,866.7 | 3.98× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 541.8 | 135.9 | 3.99× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 456.3 | 114.5 | 3.99× faster |
| Arguments: full like dtype | 8 × 3, int64 | 608.0 | 152.5 | 3.99× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 30,966.7 | 7,766.7 | 3.99× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 1,652.4 | 414.3 | 3.99× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,168.5 | 1,796.0 | 3.99× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 31,000.0 | 7,766.7 | 3.99× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 1,877.5 | 470.2 | 3.99× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,029.2 | 758.5 | 3.99× faster |
| Arguments: index range | 512 × 3, float64 | 15,820.1 | 3,960.0 | 3.99× faster |
| Output reuse: any | 512 × 3, float64 | 4,580.0 | 1,146.0 | 4.00× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 251,266.7 | 62,866.7 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 445.5 | 111.4 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 960.0 | 240.0 | 4.00× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,680.0 | 420.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| normalize | 1,024 elements | 1,495.0 | 373.2 | 4.01× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 12,653.3 | 3,157.3 | 4.01× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 120,380.0 | 30,020.0 | 4.01× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,196.5 | 298.2 | 4.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,153.7 | 786.0 | 4.01× faster |
| 2D vector addition | indexed row, tuple as left operand | 437.7 | 109.1 | 4.01× faster |
| repeat | 1,024 elements | 1,491.0 | 371.2 | 4.02× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,582.5 | 5,124.0 | 4.02× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 2,915.5 | 725.7 | 4.02× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 593.8 | 147.8 | 4.02× faster |
| Contour: add row in-place | 40 × 2, float64 | 508.5 | 126.5 | 4.02× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 243,455.4 | 60,550.2 | 4.02× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,055.3 | 511.0 | 4.02× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,433.0 | 356.0 | 4.03× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 120,100.0 | 29,833.3 | 4.03× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 31,266.7 | 7,766.7 | 4.03× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,248.0 | 310.0 | 4.03× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 120,133.3 | 29,833.3 | 4.03× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,084.8 | 269.3 | 4.03× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,056.5 | 758.3 | 4.03× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,200.0 | 4,762.5 | 4.03× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,152.0 | 1,772.5 | 4.03× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 243,439.9 | 60,272.0 | 4.04× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,510.8 | 373.8 | 4.04× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 444.0 | 109.8 | 4.04× faster |
| Output reuse: minimum | 8 × 3, float64 | 331.7 | 82.0 | 4.05× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,148.0 | 283.8 | 4.05× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 243,908.4 | 60,270.2 | 4.05× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 12,824.8 | 3,161.6 | 4.06× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 440.7 | 108.6 | 4.06× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 253,300.0 | 62,400.0 | 4.06× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 364,740.2 | 89,760.0 | 4.06× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,600.0 | 3,100.0 | 4.06× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 245,244.6 | 60,313.0 | 4.07× faster |
| zeros like: dtype=bool | 512 elements | 610.0 | 150.0 | 4.07× faster |
| 3D vector addition | indexed row, tuple as right operand | 453.4 | 111.5 | 4.07× faster |
| Arguments: identity dtype | 8 × 8, int64 | 926.0 | 227.5 | 4.07× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 631.3 | 155.1 | 4.07× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 741.0 | 182.0 | 4.07× faster |
| zeros like: dtype=int | 8 elements | 570.0 | 140.0 | 4.07× faster |
| zeros like: dtype=bool | 8 elements | 570.0 | 140.0 | 4.07× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 196,551.7 | 48,274.0 | 4.07× faster |
| Arguments: searchsorted right | 8 elements | 496.7 | 122.0 | 4.07× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 2,877.0 | 706.5 | 4.07× faster |
| matmul | 1,024 elements | 729.0 | 178.9 | 4.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,790.2 | 439.1 | 4.08× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 12,861.5 | 3,153.1 | 4.08× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 24,720.0 | 6,060.0 | 4.08× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 2,550.0 | 625.0 | 4.08× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 2,886.2 | 706.8 | 4.08× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 6,646.5 | 1,627.5 | 4.08× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 440.7 | 107.9 | 4.08× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 12,859.7 | 3,147.0 | 4.09× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,976.5 | 728.0 | 4.09× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 900.0 | 220.0 | 4.09× faster |
| 3D vector addition | indexed row, tuple as left operand | 459.9 | 112.4 | 4.09× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 9,705.0 | 2,370.0 | 4.09× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 181,261.5 | 44,262.7 | 4.10× faster |
| interp | 3 elements | 457.0 | 111.5 | 4.10× faster |
| integer operator.not equal | 3 elements, int64 | 238.3 | 58.1 | 4.10× faster |
| Arguments: stack axis | 512 × 3, float64 | 2,870.0 | 700.0 | 4.10× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,114,100.2 | 271,580.0 | 4.10× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,948.2 | 718.5 | 4.10× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,502.0 | 366.0 | 4.10× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,037.3 | 740.0 | 4.10× faster |
| Array method: max | 3 elements | 297.9 | 72.6 | 4.10× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 453.7 | 110.5 | 4.11× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 2,566.7 | 625.0 | 4.11× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,784.0 | 1,651.0 | 4.11× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,432.0 | 348.5 | 4.11× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,452.5 | 47,550.5 | 4.11× faster |
| Output reuse: not equal | 8 × 3, float64 | 311.5 | 75.7 | 4.11× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 196,699.5 | 47,815.7 | 4.11× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,234.2 | 47,455.7 | 4.11× faster |
| ptp | 1,024 elements | 1,262.7 | 306.8 | 4.12× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 462.8 | 112.4 | 4.12× faster |
| Output reuse: less | 8 × 3, float64 | 307.7 | 74.8 | 4.12× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 441.4 | 107.2 | 4.12× faster |
| Arguments: full like shape | 8 × 3, float64 | 631.3 | 153.2 | 4.12× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 51,552.3 | 12,514.5 | 4.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,300.0 | 2,500.0 | 4.12× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,109.8 | 511.7 | 4.12× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 14,655.0 | 3,553.5 | 4.12× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 990.0 | 240.0 | 4.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.13× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,793.0 | 434.4 | 4.13× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 462.7 | 112.1 | 4.13× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,006.3 | 243.8 | 4.13× faster |
| Array method: min | 3 elements | 300.2 | 72.7 | 4.13× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,466.0 | 355.0 | 4.13× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 503.5 | 121.9 | 4.13× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,196.9 | 289.7 | 4.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,926.8 | 707.5 | 4.14× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,025.0 | 731.0 | 4.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 1,792.6 | 432.8 | 4.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 1,815.6 | 438.3 | 4.14× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,255,280.2 | 544,340.0 | 4.14× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,068.7 | 739.5 | 4.15× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 14,744.0 | 3,549.5 | 4.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,400.0 | 1,300.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 7,461.9 | 1,795.2 | 4.16× faster |
| Arguments: ones like shape | 8 × 3, float64 | 629.8 | 151.5 | 4.16× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 454.3 | 109.2 | 4.16× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,000.0 | 2,400.0 | 4.17× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,000.0 | 2,400.0 | 4.17× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 15,079.3 | 3,614.2 | 4.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,064.1 | 494.5 | 4.17× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 5,687.5 | 1,362.5 | 4.17× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 196,100.7 | 46,973.7 | 4.17× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 196,952.2 | 47,160.5 | 4.18× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 2,976.5 | 712.2 | 4.18× faster |
| Output reuse: equal | 8 × 3, float64 | 318.7 | 76.2 | 4.18× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 15,406.8 | 3,685.3 | 4.18× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,533.3 | 366.7 | 4.18× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 1,921.5 | 459.4 | 4.18× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,208.2 | 288.7 | 4.19× faster |
| Arguments: isclose atol | 512 × 3, float64 | 8,500.0 | 2,030.0 | 4.19× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,050.0 | 2,400.0 | 4.19× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 8,480.0 | 2,025.0 | 4.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,760.0 | 420.0 | 4.19× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 175,232.5 | 41,783.5 | 4.19× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,709.5 | 1,838.1 | 4.19× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,720.0 | 410.0 | 4.20× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,456.0 | 347.0 | 4.20× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 175,139.0 | 41,717.0 | 4.20× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,194.8 | 284.5 | 4.20× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,842.6 | 438.7 | 4.20× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 196,420.2 | 46,759.7 | 4.20× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 404,258.0 | 96,195.0 | 4.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 660.2 | 157.0 | 4.20× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,196.9 | 284.5 | 4.21× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 1,642.9 | 390.5 | 4.21× faster |
| column stack | 3 elements | 914.5 | 217.2 | 4.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,050.0 | 3,100.0 | 4.21× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,068.3 | 728.7 | 4.21× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,297,140.0 | 545,600.2 | 4.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 950.0 | 4.21× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 5,845.5 | 1,388.0 | 4.21× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,239.0 | 46,346.5 | 4.21× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 655.1 | 155.5 | 4.21× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,529.2 | 362.5 | 4.22× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 1,893.3 | 448.8 | 4.22× faster |
| zeros like: dtype=float | 8 elements | 570.0 | 135.0 | 4.22× faster |
| squared length | 1,024 elements | 668.6 | 158.0 | 4.23× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 121,718.5 | 28,737.8 | 4.24× faster |
| argmax | 1,024 elements | 794.7 | 187.5 | 4.24× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,420.0 | 335.0 | 4.24× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,025.5 | 713.8 | 4.24× faster |
| Array method: sum | 3 elements | 300.8 | 70.9 | 4.24× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,645.7 | 44,222.2 | 4.24× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| Output reuse: greater equal | 8 × 3, float64 | 322.0 | 75.7 | 4.25× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,950.5 | 458.2 | 4.26× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,815.2 | 44,082.5 | 4.26× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,709.1 | 2,981.8 | 4.26× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,705.0 | 400.0 | 4.26× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,282.5 | 1,473.5 | 4.26× faster |
| cumsum | 1,024 elements | 3,591.2 | 842.2 | 4.26× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 1,866.8 | 437.8 | 4.26× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,540.0 | 361.0 | 4.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,800.0 | 3,000.0 | 4.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 618.8 | 145.0 | 4.27× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,750.0 | 410.0 | 4.27× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 662.1 | 155.1 | 4.27× faster |
| vector norm: ord=1, axis=0 | 8 elements | 770.0 | 180.0 | 4.28× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 122,763.0 | 28,662.2 | 4.28× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 10,665.1 | 2,490.0 | 4.28× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,963.7 | 690.7 | 4.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,300.0 | 2,400.0 | 4.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,300.0 | 2,400.0 | 4.29× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 1,888.3 | 439.5 | 4.30× faster |
| inner | 1,024 elements | 755.5 | 175.8 | 4.30× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 201,600.0 | 46,840.0 | 4.30× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 1,927.3 | 447.7 | 4.31× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 4,037.5 | 937.5 | 4.31× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,929.0 | 912.0 | 4.31× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 123,584.5 | 28,675.7 | 4.31× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,605.5 | 1,532.0 | 4.31× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,548.0 | 359.0 | 4.31× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,636.3 | 611.3 | 4.31× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,020.0 | 700.0 | 4.31× faster |
| integer divide | 1,024 elements, int64 | 1,067.0 | 247.3 | 4.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 1,957.0 | 453.1 | 4.32× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 646.5 | 149.6 | 4.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,050.0 | 1,400.0 | 4.32× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,597,480.2 | 369,360.0 | 4.32× faster |
| Output reuse: greater | 8 × 3, float64 | 331.0 | 76.5 | 4.33× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,116.3 | 719.5 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,961.0 | 682.7 | 4.34× faster |
| Output reuse: less equal | 8 × 3, float64 | 329.7 | 76.0 | 4.34× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 38,100.0 | 8,780.0 | 4.34× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 3,950.0 | 910.0 | 4.34× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 5,969.8 | 1,375.0 | 4.34× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 1,911.7 | 440.2 | 4.34× faster |
| logical and: int64 / float scalar first | 10,000 elements | 5,860.8 | 1,348.5 | 4.35× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 1,898.0 | 436.7 | 4.35× faster |
| Output reuse: round | 8 × 3, float64 | 490.3 | 112.7 | 4.35× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 123,437.3 | 28,366.3 | 4.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 1,778.1 | 408.6 | 4.35× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 3,245.5 | 745.5 | 4.35× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,448.5 | 332.2 | 4.36× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,942.8 | 674.5 | 4.36× faster |
| integer true divide | 1,024 elements, int64 | 1,081.4 | 247.6 | 4.37× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 1,912.5 | 437.9 | 4.37× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,975.5 | 681.2 | 4.37× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,121,840.2 | 256,580.0 | 4.37× faster |
| identity | 32 × 32 | 1,085.5 | 248.3 | 4.37× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,012.5 | 231.2 | 4.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 1,938.3 | 442.6 | 4.38× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 123,197.5 | 28,118.7 | 4.38× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 741.2 | 169.1 | 4.38× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 86,146.8 | 19,629.8 | 4.39× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 1,901.5 | 433.3 | 4.39× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 878.5 | 200.0 | 4.39× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 1,922.7 | 437.1 | 4.40× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 489.4 | 111.3 | 4.40× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 1,987.1 | 451.6 | 4.40× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 479.4 | 108.9 | 4.40× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 450.2 | 102.3 | 4.40× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,103.0 | 250.2 | 4.41× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 875.4 | 198.5 | 4.41× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,500.0 | 340.0 | 4.41× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,684.3 | 834.7 | 4.41× faster |
| stack | 1,024 elements | 1,430.6 | 324.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,118.4 | 2,743.7 | 4.42× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 2,604.6 | 589.2 | 4.42× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 362.5 | 82.0 | 4.42× faster |
| array equiv | 3 elements | 755.0 | 170.8 | 4.42× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,072.7 | 42,453.0 | 4.43× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,555.0 | 351.0 | 4.43× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 38,265.0 | 8,636.0 | 4.43× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 6,919.5 | 1,561.5 | 4.43× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 204,000.0 | 46,020.0 | 4.43× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,950.5 | 665.2 | 4.44× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 9,495.0 | 2,140.0 | 4.44× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 122,943.8 | 27,707.8 | 4.44× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,932.5 | 660.7 | 4.44× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,912.0 | 656.0 | 4.44× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 22,301.3 | 5,023.8 | 4.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,993.5 | 673.5 | 4.44× faster |
| Arguments: allclose atol | 512 × 3, float64 | 9,470.0 | 2,130.0 | 4.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 11,966.8 | 2,691.0 | 4.45× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,817.5 | 42,221.5 | 4.45× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,751.6 | 393.7 | 4.45× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,126.2 | 2,725.4 | 4.45× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 38,164.5 | 8,577.5 | 4.45× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,917.8 | 655.5 | 4.45× faster |
| logical and: int64 / int scalar first | 10,000 elements | 5,925.3 | 1,330.5 | 4.45× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,752.3 | 393.4 | 4.45× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,925.5 | 432.0 | 4.46× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,613.0 | 42,081.3 | 4.46× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,360.0 | 305.0 | 4.46× faster |
| Arguments: ones dtype | 8 × 3, int64 | 462.7 | 103.8 | 4.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,137.9 | 479.3 | 4.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 1,977.0 | 443.0 | 4.46× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,016.0 | 42,113.5 | 4.46× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 1,966.5 | 440.3 | 4.47× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,904.0 | 649.3 | 4.47× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 3,525.0 | 787.5 | 4.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,300.0 | 2,300.0 | 4.48× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,757.8 | 392.2 | 4.48× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 2,975.5 | 663.2 | 4.49× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 668.0 | 148.8 | 4.49× faster |
| deg2rad | 1,024 elements | 1,007.9 | 224.5 | 4.49× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 752.2 | 167.5 | 4.49× faster |
| radians | 1,024 elements | 1,007.5 | 224.3 | 4.49× faster |
| interp.unordered | 3 elements | 488.8 | 108.8 | 4.49× faster |
| logical and: int64 / float scalar | 10,000 elements | 5,853.8 | 1,302.2 | 4.50× faster |
| rad2deg | 1,024 elements | 1,008.7 | 224.3 | 4.50× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 1,896.0 | 421.5 | 4.50× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 204,040.0 | 45,360.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,050.0 | 900.0 | 4.50× faster |
| around | 3 elements | 513.0 | 114.0 | 4.50× faster |
| zeros like: dtype=int | 512 elements | 720.0 | 160.0 | 4.50× faster |
| degrees | 1,024 elements | 1,006.8 | 223.7 | 4.50× faster |
| logical and: int64 / int scalar | 10,000 elements | 5,840.0 | 1,295.5 | 4.51× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 5,975.3 | 1,324.5 | 4.51× faster |
| argsort | 16 × 64, bool, strided axis 0 | 11,255.0 | 2,492.8 | 4.52× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 11,956.6 | 2,648.0 | 4.52× faster |
| repeat | 3 elements | 474.3 | 105.0 | 4.52× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,101.5 | 686.5 | 4.52× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 2,070.8 | 458.3 | 4.52× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,793.5 | 1,280.0 | 4.53× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 4,608.8 | 1,017.5 | 4.53× faster |
| full | 3 elements | 376.5 | 83.0 | 4.54× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 897.9 | 197.9 | 4.54× faster |
| Output reuse: left shift | 8 × 3, int64 | 364.2 | 80.3 | 4.54× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 11,970.3 | 2,636.3 | 4.54× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 21,069.0 | 4,630.8 | 4.55× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,617.5 | 1,014.0 | 4.55× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 179,591.9 | 39,432.0 | 4.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,595.0 | 350.0 | 4.56× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,313.0 | 288.0 | 4.56× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 27,531.8 | 6,035.5 | 4.56× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 189,340.0 | 41,500.0 | 4.56× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,740.3 | 600.3 | 4.57× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,573.8 | 563.1 | 4.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 10,385.7 | 2,271.5 | 4.57× faster |
| outer | 1,024 elements | 5,974.0 | 1,305.5 | 4.58× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 2,137.5 | 466.7 | 4.58× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,590.0 | 347.0 | 4.58× faster |
| inner | 3 elements | 417.5 | 91.0 | 4.59× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 785,040.2 | 170,800.0 | 4.60× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,281.0 | 496.0 | 4.60× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,380.0 | 300.0 | 4.60× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 1,791.8 | 389.5 | 4.60× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,606.0 | 349.0 | 4.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,486.3 | 2,713.3 | 4.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 2,764.6 | 600.0 | 4.61× faster |
| sum method: out | 8 × 4 × 3, float64 | 830.0 | 180.0 | 4.61× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 2,809.1 | 609.1 | 4.61× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 181,669.7 | 39,368.5 | 4.61× faster |
| identity | 2 × 2 | 824.0 | 178.5 | 4.62× faster |
| Array method: any | 3 elements | 587.0 | 127.0 | 4.62× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 185,384.4 | 40,058.0 | 4.63× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,723.4 | 588.3 | 4.63× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 204,820.0 | 44,180.0 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 4,856.6 | 1,046.9 | 4.64× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 187,175.9 | 40,341.5 | 4.64× faster |
| operator.matmul | 1,024 elements | 734.8 | 158.2 | 4.64× faster |
| indices | 32 × 32 | 1,994.5 | 429.5 | 4.64× faster |
| all | 1,024 elements | 990.9 | 213.2 | 4.65× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 383.5 | 82.5 | 4.65× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 4,725.0 | 1,015.0 | 4.66× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,540.0 | 1,190.0 | 4.66× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 1,958.0 | 420.0 | 4.66× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,474.0 | 1,603.0 | 4.66× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 83,280.0 | 17,860.0 | 4.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,823.4 | 391.0 | 4.66× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,786.2 | 40,460.7 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 20,147.0 | 4,316.0 | 4.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,590.0 | 340.0 | 4.68× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,043.7 | 436.7 | 4.68× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,807.7 | 39,916.7 | 4.68× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,845.3 | 393.7 | 4.69× faster |
| full like | 3 elements | 471.0 | 100.5 | 4.69× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 1,835.2 | 391.4 | 4.69× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,285.0 | 274.0 | 4.69× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,330.0 | 40,154.7 | 4.69× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 114,793.5 | 24,458.3 | 4.69× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 28,660.0 | 6,100.0 | 4.70× faster |
| ptp | 3 elements | 1,079.8 | 229.8 | 4.70× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 185,983.7 | 39,571.2 | 4.70× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,670.0 | 355.0 | 4.70× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 114,703.2 | 24,380.8 | 4.70× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,580.7 | 39,813.0 | 4.71× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,898.3 | 615.0 | 4.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,719.3 | 1,000.0 | 4.72× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,020.7 | 39,771.2 | 4.73× faster |
| Output reuse: right shift | 8 × 3, int64 | 383.0 | 81.0 | 4.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,088.3 | 441.4 | 4.73× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,891.0 | 611.0 | 4.73× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,623.1 | 553.8 | 4.74× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,628.8 | 39,818.3 | 4.74× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 4,580.7 | 966.7 | 4.74× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,093.0 | 441.4 | 4.74× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,404.7 | 506.6 | 4.75× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,873.5 | 394.5 | 4.75× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,027.5 | 426.8 | 4.75× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 25,537.5 | 5,375.0 | 4.75× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 1,871.5 | 393.7 | 4.75× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 4,728.1 | 994.7 | 4.75× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,855.8 | 39,449.5 | 4.76× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,878.9 | 394.5 | 4.76× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,022.5 | 4,620.0 | 4.77× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,581.5 | 541.5 | 4.77× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 20,068.0 | 4,209.5 | 4.77× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,570.8 | 538.5 | 4.77× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,004.5 | 629.2 | 4.77× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,831.0 | 39,486.0 | 4.78× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,584.2 | 957.9 | 4.79× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 26,087.5 | 5,450.0 | 4.79× faster |
| zeros like: dtype=float | 512 elements | 720.0 | 150.0 | 4.80× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,900.0 | 395.3 | 4.81× faster |
| Arguments: flip axis | 512 × 3, float64 | 770.0 | 160.0 | 4.81× faster |
| Contour: bound column add | 40 × 2, float64 | 269.5 | 56.0 | 4.81× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,220.0 | 253.0 | 4.82× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,399.0 | 1,326.5 | 4.82× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,417.6 | 500.8 | 4.83× faster |
| 3D vector addition | existing row, tuple as left operand | 383.7 | 79.4 | 4.83× faster |
| searchsorted | 3 elements | 451.2 | 93.3 | 4.84× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 381.4 | 78.8 | 4.84× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,897.3 | 391.8 | 4.84× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,896.5 | 391.4 | 4.85× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 379.9 | 78.4 | 4.85× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,945.5 | 401.0 | 4.85× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,354.0 | 691.2 | 4.85× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,250.0 | 463.7 | 4.85× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,933.7 | 36,454.7 | 4.85× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,937.2 | 399.0 | 4.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,936.7 | 398.8 | 4.86× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 362.9 | 74.7 | 4.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D vector addition | existing row, tuple as left operand | 369.0 | 76.0 | 4.86× faster |
| 2D vector subtraction | existing row, tuple as left operand | 368.9 | 75.9 | 4.86× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,134.5 | 5,786.0 | 4.86× faster |
| take | 3 elements | 503.8 | 103.5 | 4.87× faster |
| 3D vector subtraction | existing row, tuple as left operand | 385.3 | 79.1 | 4.87× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,074.0 | 36,156.5 | 4.87× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 372.7 | 76.5 | 4.87× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 26,862.5 | 5,512.5 | 4.87× faster |
| Arguments: index range | 8 × 3, float64 | 1,003.5 | 205.8 | 4.88× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,192.5 | 244.2 | 4.88× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 365.3 | 74.7 | 4.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,661.7 | 339.5 | 4.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,242.6 | 457.8 | 4.90× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 41,696.2 | 8,511.2 | 4.90× faster |
| 2D vector subtraction | existing row, tuple as right operand | 367.4 | 75.0 | 4.90× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,719.0 | 759.0 | 4.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,800.0 | 2,000.0 | 4.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,800.0 | 2,000.0 | 4.90× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,138.0 | 232.0 | 4.91× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,570.2 | 931.6 | 4.91× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 26,875.0 | 5,462.5 | 4.92× faster |
| 2D vector addition | existing row, tuple as right operand | 368.5 | 74.9 | 4.92× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,643.9 | 333.3 | 4.93× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 17,387.5 | 3,525.0 | 4.93× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,938.7 | 393.0 | 4.93× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 18,200.0 | 3,687.5 | 4.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 371.0 | 75.2 | 4.94× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,023.0 | 409.8 | 4.94× faster |
| Output reuse: radians | 512 × 3, float64 | 1,372.5 | 277.7 | 4.94× faster |
| 3D vector subtraction | existing row, tuple as right operand | 385.2 | 77.9 | 4.94× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,227.5 | 854.8 | 4.95× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,373.3 | 277.5 | 4.95× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,272.0 | 660.0 | 4.96× faster |
| 3D vector addition | existing row, tuple as right operand | 385.6 | 77.8 | 4.96× faster |
| linspace: dtype=int64 | 512 samples | 3,130.0 | 630.0 | 4.97× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,010.8 | 1,008.2 | 4.97× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,450.0 | 1,700.0 | 4.97× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 2,586.2 | 520.0 | 4.97× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,929.7 | 588.5 | 4.98× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 428,420.0 | 86,000.0 | 4.98× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 406.5 | 81.5 | 4.99× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,450.0 | 290.0 | 5.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,500.0 | 1,700.0 | 5.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,250.0 | 2,050.0 | 5.00× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 227,900.0 | 45,560.0 | 5.00× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,966.5 | 35,375.0 | 5.00× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 2,860.0 | 570.8 | 5.01× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,652.6 | 928.1 | 5.01× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 12,232.0 | 2,438.7 | 5.02× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 18,437.5 | 3,675.0 | 5.02× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 177,161.7 | 35,298.0 | 5.02× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 180,193.9 | 35,841.7 | 5.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,024.3 | 600.8 | 5.03× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 1,656.3 | 329.0 | 5.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,412.8 | 677.7 | 5.04× faster |
| interp.unordered | 1,024 elements | 32,977.2 | 6,541.0 | 5.04× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,845.3 | 762.5 | 5.04× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 390.3 | 77.3 | 5.05× faster |
| meshgrid | two 32-element vectors | 6,182.0 | 1,223.2 | 5.05× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,890.5 | 373.7 | 5.06× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,784.2 | 945.6 | 5.06× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,288,520.2 | 254,560.0 | 5.06× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 18,612.5 | 3,675.0 | 5.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,220.3 | 438.3 | 5.07× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 180,304.7 | 35,589.5 | 5.07× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 29,586.5 | 5,836.0 | 5.07× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,334.0 | 263.0 | 5.07× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 18,525.0 | 3,637.5 | 5.09× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,739.5 | 1,516.5 | 5.10× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 10,322.0 | 2,020.7 | 5.11× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 181,042.7 | 35,438.7 | 5.11× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 2,735.4 | 535.4 | 5.11× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 26,062.5 | 5,100.0 | 5.11× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,350.0 | 264.0 | 5.11× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,316.0 | 257.0 | 5.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,239.5 | 436.7 | 5.13× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 191,400.0 | 37,320.0 | 5.13× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 26,312.5 | 5,125.0 | 5.13× faster |
| coplanar: integer points | 10,000 elements | 63,256.8 | 12,302.3 | 5.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,261.7 | 439.5 | 5.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,300.0 | 2,000.0 | 5.15× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,554.4 | 301.8 | 5.15× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 165,805.4 | 32,165.0 | 5.15× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 2,715.4 | 526.2 | 5.16× faster |
| Arguments: unique options | 512 elements | 13,070.0 | 2,530.0 | 5.17× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 7,214.3 | 1,395.2 | 5.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,800.0 | 1,700.0 | 5.18× faster |
| Arguments: argsort descending | 8 × 3, float64 | 932.5 | 179.8 | 5.19× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 17,525.0 | 3,375.0 | 5.19× faster |
| vector norm: ord=2, axis=0 | 8 elements | 935.0 | 180.0 | 5.19× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 1,875.0 | 360.7 | 5.20× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,555.0 | 33,924.7 | 5.20× faster |
| Arguments: interp period | 512 elements | 9,215.0 | 1,770.0 | 5.21× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,205.5 | 423.5 | 5.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,500.0 | 2,400.0 | 5.21× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 245,740.0 | 47,180.0 | 5.21× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,558.7 | 33,893.3 | 5.21× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,898.0 | 364.0 | 5.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,281.6 | 437.5 | 5.22× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,991.5 | 33,922.7 | 5.22× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,805.7 | 33,852.0 | 5.22× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 227,000.2 | 43,440.0 | 5.23× faster |
| remainder | 1,024 elements | 7,295.0 | 1,395.0 | 5.23× faster |
| mod | 1,024 elements | 7,292.8 | 1,394.0 | 5.23× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,209.0 | 231.0 | 5.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,900.0 | 1,700.0 | 5.24× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 115,185.3 | 21,995.0 | 5.24× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,295.3 | 438.3 | 5.24× faster |
| floor divide | 1,024 elements | 7,305.4 | 1,394.9 | 5.24× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,203.5 | 993.0 | 5.24× faster |
| moveaxis | 1 × 3 | 1,278.5 | 243.8 | 5.25× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 54,966.7 | 10,466.7 | 5.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,030.9 | 196.1 | 5.26× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,303.9 | 437.9 | 5.26× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,420.0 | 840.0 | 5.26× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,304.7 | 437.5 | 5.27× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,258.0 | 238.7 | 5.27× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 2,878.5 | 546.2 | 5.27× faster |
| round | 3 elements | 498.9 | 94.6 | 5.27× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 12,215.6 | 2,316.0 | 5.27× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,292.3 | 245.0 | 5.27× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 2,995.5 | 567.7 | 5.28× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,311.7 | 437.9 | 5.28× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 114,917.5 | 21,748.5 | 5.28× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| integer operator.matmul | 3 elements, int64 | 383.1 | 72.4 | 5.29× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 26,250.0 | 4,962.5 | 5.29× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,124.0 | 2,857.5 | 5.29× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 117,012.8 | 22,105.7 | 5.29× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,195.9 | 225.6 | 5.30× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,241.0 | 234.0 | 5.30× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 193,060.0 | 36,400.0 | 5.30× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 29,000.0 | 5,462.5 | 5.31× faster |
| moveaxis | 16 × 64 | 1,303.5 | 244.8 | 5.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,603.9 | 2,741.4 | 5.33× faster |
| unique: return index, return counts, return inverse | 512 elements | 13,535.0 | 2,540.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,800.0 | 2,400.0 | 5.33× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 178,183.7 | 33,365.0 | 5.34× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 12,265.3 | 2,295.7 | 5.34× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 7,238.1 | 1,352.4 | 5.35× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 246,180.0 | 45,940.0 | 5.36× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,729.8 | 882.5 | 5.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 72,100.0 | 13,450.0 | 5.36× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 12,223.8 | 2,280.1 | 5.36× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 2,938.5 | 547.7 | 5.37× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 115,049.7 | 21,438.5 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,640.6 | 2,728.1 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 12,563.7 | 2,339.1 | 5.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,412.5 | 634.5 | 5.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,345.0 | 250.0 | 5.38× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 114,524.5 | 21,279.2 | 5.38× faster |
| mean: empty rows | 576 elements | 3,210.8 | 594.2 | 5.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,417.5 | 632.3 | 5.41× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,874.0 | 32,555.5 | 5.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,050.0 | 2,400.0 | 5.44× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 12,474.6 | 2,292.6 | 5.44× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 115,532.0 | 21,212.8 | 5.45× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 176,100.0 | 32,299.5 | 5.45× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 115,246.0 | 21,117.5 | 5.46× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,218.5 | 32,265.3 | 5.46× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 177,333.5 | 32,456.8 | 5.46× faster |
| argwhere | 1,024 elements | 2,731.2 | 499.9 | 5.46× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 176,828.0 | 32,359.5 | 5.46× faster |
| Output reuse: remainder | 512 × 3, float64 | 10,907.0 | 1,995.7 | 5.47× faster |
| Arguments: std correction | 512 × 3, float64 | 13,555.0 | 2,480.0 | 5.47× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,397.0 | 255.0 | 5.48× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,605.0 | 840.0 | 5.48× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 25,540.7 | 4,655.7 | 5.49× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 12,529.7 | 2,282.0 | 5.49× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,571.9 | 831.6 | 5.50× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 190,820.0 | 34,680.0 | 5.50× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 12,175.4 | 2,212.1 | 5.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,405.9 | 437.1 | 5.50× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,289.0 | 234.0 | 5.51× faster |
| Output reuse: floor divide | 512 × 3, float64 | 10,908.0 | 1,977.2 | 5.52× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 12,211.3 | 2,210.5 | 5.52× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,624.6 | 836.8 | 5.53× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,132,580.2 | 204,940.0 | 5.53× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 177,553.5 | 32,121.2 | 5.53× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 177,026.0 | 31,921.5 | 5.55× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,534,860.2 | 456,580.0 | 5.55× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 205,440.2 | 37,000.0 | 5.55× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,469.7 | 264.5 | 5.56× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,551,920.2 | 458,840.0 | 5.56× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,700.0 | 843.9 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 385.9 | 69.2 | 5.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,354.7 | 601.8 | 5.57× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,291.5 | 768.5 | 5.58× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 12,463.7 | 2,229.7 | 5.59× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 1,690.6 | 302.3 | 5.59× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 904.7 | 161.7 | 5.59× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,400.0 | 250.0 | 5.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,271.9 | 226.6 | 5.61× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,306.5 | 232.5 | 5.62× faster |
| Output reuse: clip | 8 × 3, float64 | 1,066.8 | 189.7 | 5.62× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,060.5 | 188.2 | 5.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,002.7 | 355.5 | 5.63× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,544.0 | 628.0 | 5.64× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,225.0 | 217.0 | 5.65× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,316.0 | 233.0 | 5.65× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,794.7 | 847.4 | 5.66× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,678.9 | 826.3 | 5.66× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 6,719.0 | 1,185.7 | 5.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,360.0 | 240.0 | 5.67× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,096.5 | 722.5 | 5.67× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,730.0 | 657.5 | 5.67× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 266,349.2 | 46,947.7 | 5.67× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,752.5 | 661.0 | 5.68× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 114,086.7 | 19,976.3 | 5.71× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,721.1 | 826.3 | 5.71× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,756.1 | 831.6 | 5.72× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,150.0 | 900.0 | 5.72× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 336.3 | 58.8 | 5.72× faster |
| cross | 1,024 × 3 | 12,667.5 | 2,212.7 | 5.72× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,260.0 | 220.0 | 5.73× faster |
| vstack | 3 elements | 1,041.3 | 181.7 | 5.73× faster |
| tile | 1,024 elements | 1,611.5 | 281.3 | 5.73× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 113,387.3 | 19,784.8 | 5.73× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,763.0 | 656.5 | 5.73× faster |
| argmin | 1,024 elements | 794.5 | 138.2 | 5.75× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,533.8 | 266.8 | 5.75× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 338.0 | 58.8 | 5.75× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,663.2 | 810.5 | 5.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,300.4 | 225.8 | 5.76× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 7,104.8 | 1,233.3 | 5.76× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,226.8 | 212.8 | 5.77× faster |
| broadcast shapes | 1,024 elements | 679.0 | 117.8 | 5.77× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 448,940.2 | 77,840.0 | 5.77× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,740.4 | 821.1 | 5.77× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,200.0 | 900.0 | 5.78× faster |
| Array method: any | 1,024 elements | 720.0 | 124.5 | 5.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,100.0 | 1,400.0 | 5.79× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,787.7 | 826.3 | 5.79× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,624.0 | 623.5 | 5.81× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 29,325.0 | 5,037.5 | 5.82× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,150.0 | 1,400.0 | 5.82× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,269,360.2 | 217,880.0 | 5.83× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 42,601.5 | 7,312.0 | 5.83× faster |
| matmul | 3 elements | 383.4 | 65.8 | 5.83× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 206,920.0 | 35,500.0 | 5.83× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,001.2 | 171.7 | 5.83× faster |
| broadcast to | 1,024 elements | 1,157.5 | 198.5 | 5.83× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,302.5 | 737.0 | 5.84× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,237.8 | 212.0 | 5.84× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 598.5 | 102.5 | 5.84× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 6,928.6 | 1,185.7 | 5.84× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,217.5 | 891.2 | 5.85× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 204,680.2 | 34,960.0 | 5.85× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 856,012.3 | 146,203.2 | 5.85× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,694.7 | 798.2 | 5.88× faster |
| ones like | 3 elements | 548.8 | 93.3 | 5.88× faster |
| linalg.norm | 1,024 elements | 896.9 | 152.2 | 5.89× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,771.9 | 808.8 | 5.90× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 159,810.5 | 27,035.7 | 5.91× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,330.0 | 225.0 | 5.91× faster |
| operator.matmul | 3 elements | 365.2 | 61.8 | 5.91× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 42,589.0 | 7,200.0 | 5.92× faster |
| Output reuse: stack | 8 × 3, float64 | 1,176.2 | 198.8 | 5.92× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 171,253.7 | 28,909.7 | 5.92× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,300.0 | 1,400.0 | 5.93× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,300.0 | 1,400.0 | 5.93× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,470.2 | 247.5 | 5.94× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,030.0 | 510.0 | 5.94× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 56,500.0 | 9,500.0 | 5.95× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 172,764.7 | 29,037.7 | 5.95× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,466.7 | 1,252.4 | 5.96× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,719.3 | 791.2 | 5.96× faster |
| outer | 3 elements | 841.0 | 141.0 | 5.96× faster |
| integer divide | 3 elements, int64 | 442.5 | 74.2 | 5.97× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 53,200.0 | 8,900.0 | 5.98× faster |
| Arguments: split axis | 512 × 3, float64 | 2,810.0 | 470.0 | 5.98× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,793.0 | 634.0 | 5.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,400.0 | 1,400.0 | 6.00× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 172,585.4 | 28,734.0 | 6.01× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,743.9 | 787.7 | 6.02× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,712.3 | 782.5 | 6.02× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,050.0 | 3,162.5 | 6.02× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,315.0 | 218.0 | 6.03× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,479.5 | 245.3 | 6.03× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 54,766.7 | 9,066.7 | 6.04× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,450.0 | 240.0 | 6.04× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 5,608.5 | 926.5 | 6.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,100.0 | 1,500.0 | 6.07× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,109.5 | 1,171.4 | 6.07× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,062.5 | 3,137.5 | 6.08× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,176.2 | 1,176.2 | 6.10× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 54,966.7 | 9,000.0 | 6.11× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,566.7 | 1,238.1 | 6.11× faster |
| Array method: mean | 1,024 elements | 1,236.5 | 202.0 | 6.12× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 54,533.3 | 8,900.0 | 6.13× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 205,060.2 | 33,460.0 | 6.13× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 7,305.0 | 1,190.0 | 6.14× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 54,433.3 | 8,866.7 | 6.14× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,000.0 | 1,300.0 | 6.15× faster |
| linspace: dtype=bool | 512 samples | 2,800.0 | 455.0 | 6.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,000.0 | 1,300.0 | 6.15× faster |
| integer true divide | 3 elements, int64 | 459.5 | 74.4 | 6.18× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 55,000.0 | 8,900.0 | 6.18× faster |
| Output reuse: stack | 512 × 3, float64 | 4,238.3 | 685.8 | 6.18× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 7,433.3 | 1,200.0 | 6.19× faster |
| isclose | 1,024 elements | 8,571.5 | 1,375.7 | 6.23× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,457.0 | 232.8 | 6.26× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 7,140.0 | 1,140.0 | 6.26× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 22,255.5 | 3,551.5 | 6.27× faster |
| Output reuse: sum | 512 × 3, float64 | 4,200.3 | 669.7 | 6.27× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 22,380.0 | 3,564.0 | 6.28× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 17,050.0 | 2,712.5 | 6.29× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 27,380.0 | 4,350.0 | 6.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,450.0 | 1,500.0 | 6.30× faster |
| maximum | 3 elements | 486.2 | 77.2 | 6.30× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,215.1 | 2,095.0 | 6.31× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 17,050.0 | 2,700.0 | 6.31× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,498.7 | 237.2 | 6.32× faster |
| hstack | 3 elements | 702.9 | 111.2 | 6.32× faster |
| random.randint | 1,024 elements | 7,638.5 | 1,207.0 | 6.33× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,700.0 | 900.0 | 6.33× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 17,125.0 | 2,700.0 | 6.34× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 1,871.3 | 295.0 | 6.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,200.0 | 1,450.0 | 6.34× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 5,800.0 | 914.0 | 6.35× faster |
| allclose | 1,024 elements | 9,492.2 | 1,495.8 | 6.35× faster |
| isneginf | 1,024 elements | 970.3 | 152.5 | 6.36× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 201,400.0 | 31,640.0 | 6.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 800.0 | 6.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,100.0 | 800.0 | 6.38× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,750.0 | 900.0 | 6.39× faster |
| Output reuse: std | 512 × 3, float64 | 13,681.3 | 2,136.0 | 6.41× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,595.2 | 1,185.7 | 6.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,350.0 | 1,300.0 | 6.42× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 203,880.0 | 31,740.0 | 6.42× faster |
| unique: return index | 8 elements | 2,250.0 | 350.0 | 6.43× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,250.0 | 350.0 | 6.43× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 4,712.8 | 731.8 | 6.44× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 107,887.8 | 16,749.2 | 6.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 1,677.0 | 260.2 | 6.45× faster |
| logical and: int64 / int scalar | 576 elements | 928.7 | 144.0 | 6.45× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 5,856.5 | 907.5 | 6.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,871.2 | 599.7 | 6.45× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 50,133.3 | 7,766.7 | 6.45× faster |
| linspace: subnormal scalar endpoints | 512 samples | 2,980.0 | 460.0 | 6.48× faster |
| ones | 3 elements | 450.2 | 69.5 | 6.48× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 1,719.5 | 265.2 | 6.48× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 959.5 | 147.8 | 6.49× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,100.0 | 1,400.0 | 6.50× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,657.1 | 1,176.2 | 6.51× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 108,056.0 | 16,594.2 | 6.51× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,221.5 | 494.5 | 6.51× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,482.5 | 227.3 | 6.52× faster |
| Arguments: array split axis | 512 × 3, float64 | 2,610.0 | 400.0 | 6.53× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,489.5 | 228.2 | 6.53× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 58,800.0 | 9,000.0 | 6.53× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 58,766.7 | 8,966.7 | 6.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,200.0 | 1,400.0 | 6.57× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 6,040.0 | 915.0 | 6.60× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 17,787.5 | 2,687.5 | 6.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,600.0 | 1,450.0 | 6.62× faster |
| zeros like | 1,024 elements | 702.4 | 105.7 | 6.64× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 756.0 | 113.7 | 6.65× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,137.5 | 171.1 | 6.65× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 25,615.0 | 3,850.0 | 6.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 1,986.3 | 296.1 | 6.71× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 985.0 | 146.7 | 6.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,400.0 | 1,400.0 | 6.71× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,495.0 | 222.5 | 6.72× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,566.0 | 233.0 | 6.72× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 26,720.0 | 3,975.0 | 6.72× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 4,210.0 | 625.0 | 6.74× faster |
| argmax | 3 elements | 543.3 | 80.5 | 6.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,121.1 | 165.2 | 6.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,500.0 | 1,400.0 | 6.79× faster |
| expand dims | 1,024 elements | 795.7 | 117.3 | 6.79× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 53,633.3 | 7,900.0 | 6.79× faster |
| broadcast to | 3 elements | 1,203.7 | 177.2 | 6.79× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,515.0 | 2,135.0 | 6.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,450.0 | 800.0 | 6.81× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,693.0 | 688.5 | 6.82× faster |
| Output reuse: mean | 512 × 3, float64 | 5,296.0 | 773.7 | 6.84× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 5,900.1 | 860.0 | 6.86× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,235.0 | 180.0 | 6.86× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,193.7 | 465.3 | 6.86× faster |
| Output reuse: var | 512 × 3, float64 | 13,152.5 | 1,913.3 | 6.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 800.0 | 6.88× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,078.0 | 592.5 | 6.88× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 107,320.8 | 15,534.2 | 6.91× faster |
| linspace: dtype=int64 | 8 samples | 2,560.0 | 370.0 | 6.92× faster |
| logical and: int64 / float scalar | 576 elements | 903.2 | 130.5 | 6.92× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,091.0 | 591.0 | 6.92× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 27,510.0 | 3,970.0 | 6.93× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,029.3 | 148.4 | 6.93× faster |
| argmin | 3 elements | 532.2 | 76.8 | 6.93× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 107,082.2 | 15,440.5 | 6.94× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,021.5 | 146.8 | 6.96× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,302.0 | 618.0 | 6.96× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,736.5 | 679.0 | 6.98× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,049.2 | 150.4 | 6.98× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 28,365.0 | 4,055.0 | 7.00× faster |
| logical and: int64 / float scalar first | 576 elements | 917.0 | 131.0 | 7.00× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,019.0 | 288.2 | 7.00× faster |
| sum | 1,024 elements | 932.6 | 133.1 | 7.01× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,430.0 | 3,615.0 | 7.03× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 238,620.0 | 33,920.0 | 7.03× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,223.5 | 457.8 | 7.04× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,050.0 | 1,850.0 | 7.05× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 939.8 | 132.8 | 7.08× faster |
| meshgrid | two 3-element vectors | 5,569.8 | 785.8 | 7.09× faster |
| sort | 16 × 64, bool, strided axis 0 | 10,445.3 | 1,469.5 | 7.11× faster |
| Arguments: split axis | 8 × 3, float64 | 3,030.3 | 426.2 | 7.11× faster |
| broadcast shapes | 3 elements | 698.3 | 98.0 | 7.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,700.0 | 800.0 | 7.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,700.0 | 800.0 | 7.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,700.0 | 800.0 | 7.13× faster |
| Arguments: var correction | 512 × 3, float64 | 13,340.0 | 1,870.0 | 7.13× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 9,281.5 | 1,300.0 | 7.14× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,628.3 | 507.5 | 7.15× faster |
| Array method: all | 3 elements | 503.1 | 70.3 | 7.15× faster |
| amin | 1,024 elements | 788.8 | 110.2 | 7.16× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,211.5 | 588.0 | 7.16× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 27,440.0 | 3,830.0 | 7.16× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,515.0 | 490.0 | 7.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,104.3 | 153.9 | 7.18× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 956.3 | 133.3 | 7.18× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 3,419.0 | 476.2 | 7.18× faster |
| integer operator.true divide | 3 elements, int64 | 480.2 | 66.9 | 7.18× faster |
| amax | 1,024 elements | 787.8 | 109.5 | 7.19× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,256,000.0 | 174,266.7 | 7.21× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,026.2 | 142.3 | 7.21× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,188.5 | 579.0 | 7.23× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,018.4 | 140.6 | 7.24× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,500.0 | 345.0 | 7.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,800.0 | 800.0 | 7.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,800.0 | 800.0 | 7.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,800.0 | 800.0 | 7.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,021.9 | 140.6 | 7.27× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,327.2 | 457.5 | 7.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 700.0 | 7.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,100.0 | 700.0 | 7.29× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,741.8 | 512.7 | 7.30× faster |
| clip | 3 elements | 1,066.3 | 145.9 | 7.31× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 746.8 | 102.0 | 7.32× faster |
| Arguments: tile reps | 8 × 3, float64 | 1,664.3 | 227.2 | 7.32× faster |
| Output reuse: all | 8 × 3, float64 | 890.0 | 121.5 | 7.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,150.0 | 700.0 | 7.36× faster |
| Arguments: flip axis | 8 × 3, float64 | 773.5 | 105.0 | 7.37× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 29,055.0 | 3,940.0 | 7.37× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 113,688.3 | 15,412.0 | 7.38× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,380.8 | 187.0 | 7.38× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,241,066.7 | 168,000.0 | 7.39× faster |
| Output reuse: prod | 8 × 3, float64 | 885.2 | 119.8 | 7.39× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 980.5 | 132.0 | 7.43× faster |
| 3D vector dot product | pre-existing rows | 282.0 | 38.0 | 7.43× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,334.0 | 583.5 | 7.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| 2D vector dot product | pre-existing rows | 279.2 | 37.5 | 7.45× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,884.3 | 386.7 | 7.46× faster |
| linspace: endpoint=False | 512 samples | 2,240.0 | 300.0 | 7.47× faster |
| linspace: dtype=bool | 8 samples | 2,390.0 | 320.0 | 7.47× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,015.1 | 1,875.0 | 7.47× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,427.3 | 458.0 | 7.48× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,227.2 | 431.2 | 7.48× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 106,349.7 | 14,168.0 | 7.51× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 239,020.0 | 31,820.0 | 7.51× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 106,219.3 | 14,107.0 | 7.53× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,423.7 | 453.3 | 7.55× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,506.0 | 463.7 | 7.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,050.0 | 800.0 | 7.56× faster |
| logical and: int64 / int scalar first | 576 elements | 977.8 | 129.3 | 7.56× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,255.8 | 165.7 | 7.58× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 107,202.5 | 14,146.0 | 7.58× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,742,840.4 | 492,860.2 | 7.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,700.0 | 750.0 | 7.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,700.0 | 750.0 | 7.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 750.0 | 7.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 30,500.0 | 4,000.0 | 7.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,100.0 | 800.0 | 7.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,100.0 | 800.0 | 7.63× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 1,910.0 | 250.0 | 7.64× faster |
| isneginf | 3 elements | 638.2 | 83.5 | 7.64× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 240,300.0 | 31,360.0 | 7.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,590.0 | 3,205.0 | 7.67× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 238,840.0 | 31,120.0 | 7.67× faster |
| diagflat | 32 elements | 2,277.5 | 296.5 | 7.68× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,041.8 | 526.0 | 7.68× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,535.7 | 199.8 | 7.69× faster |
| indices | 2 × 2 | 1,364.2 | 177.0 | 7.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,400.0 | 700.0 | 7.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 700.0 | 7.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,400.0 | 700.0 | 7.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 700.0 | 7.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 700.0 | 7.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,400.0 | 700.0 | 7.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 700.0 | 7.71× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,304.3 | 428.0 | 7.72× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,411.5 | 182.7 | 7.72× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,240.0 | 160.0 | 7.75× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,396.0 | 695.3 | 7.76× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,760.3 | 483.2 | 7.78× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,640.0 | 3,295.0 | 7.78× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,790.0 | 230.0 | 7.78× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 230.0 | 7.78× faster |
| isposinf | 1,024 elements | 1,186.2 | 152.3 | 7.79× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 107,456.2 | 13,780.0 | 7.80× faster |
| fabs | 1,024 elements | 1,799.0 | 229.5 | 7.84× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 31,719.5 | 4,040.0 | 7.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 700.0 | 7.86× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,220.2 | 154.8 | 7.89× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,587.7 | 327.7 | 7.90× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 105,441.3 | 13,341.7 | 7.90× faster |
| Output reuse: any | 8 × 3, float64 | 912.8 | 115.3 | 7.92× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,583.1 | 326.2 | 7.92× faster |
| array split | 1,024 elements | 3,206.5 | 404.8 | 7.92× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,441.0 | 686.5 | 7.93× faster |
| Output reuse: sum | 8 × 3, float64 | 952.2 | 120.0 | 7.94× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,417.8 | 304.2 | 7.95× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,288.0 | 791.0 | 7.95× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 870.7 | 109.5 | 7.95× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 60,955.0 | 7,664.0 | 7.95× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,629.0 | 455.8 | 7.96× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,271.7 | 159.3 | 7.99× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 700.0 | 8.00× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,851,980.0 | 231,200.0 | 8.01× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 25,595.0 | 3,195.0 | 8.01× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,515.0 | 3,185.0 | 8.01× faster |
| random.uniform | 3 elements | 941.3 | 117.3 | 8.03× faster |
| linspace: retstep=True | 512 samples | 2,420.0 | 300.0 | 8.07× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,318.5 | 163.3 | 8.08× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,480.5 | 183.2 | 8.08× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,448.3 | 179.0 | 8.09× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,145.0 | 141.5 | 8.09× faster |
| split | 1,024 elements | 3,460.0 | 427.5 | 8.09× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,740.0 | 2,930.0 | 8.10× faster |
| expand dims | 3 elements | 798.0 | 98.2 | 8.12× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 5,130.0 | 630.0 | 8.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,700.0 | 700.0 | 8.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,700.0 | 700.0 | 8.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,700.0 | 700.0 | 8.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,700.0 | 700.0 | 8.14× faster |
| 2D vector squared length | pre-existing rows | 317.5 | 39.0 | 8.14× faster |
| 3D vector squared length | pre-existing rows | 320.1 | 39.2 | 8.16× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,970.0 | 485.5 | 8.18× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,880.0 | 2,915.0 | 8.19× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 3,785.7 | 461.9 | 8.20× faster |
| Output reuse: isneginf | 8 × 3, float64 | 614.7 | 75.0 | 8.20× faster |
| dot | 3 elements | 308.8 | 37.5 | 8.24× faster |
| determinant | 3 × 3 | 1,079.0 | 130.4 | 8.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,800.0 | 700.0 | 8.29× faster |
| stack | 3 elements | 986.7 | 118.9 | 8.30× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,191.8 | 143.5 | 8.30× faster |
| Array method: mean | 3 elements | 1,068.5 | 128.5 | 8.32× faster |
| mean function: out | 512 × 4 × 3, float64 | 25,780.0 | 3,100.0 | 8.32× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,455.0 | 2,940.0 | 8.32× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,651.7 | 439.0 | 8.32× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,410.0 | 530.0 | 8.32× faster |
| cumsum | 3 elements | 758.5 | 91.0 | 8.34× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,408.7 | 645.5 | 8.38× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,200.0 | 260.0 | 8.46× faster |
| Output reuse: logical or | 8 × 3, float64 | 775.0 | 91.0 | 8.52× faster |
| linspace: endpoint=False | 8 samples | 1,880.0 | 220.0 | 8.55× faster |
| Arguments: array split axis | 8 × 3, float64 | 2,766.5 | 323.5 | 8.55× faster |
| Output reuse: amax | 8 × 3, float64 | 981.8 | 114.7 | 8.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,000.0 | 700.0 | 8.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 700.0 | 8.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,000.0 | 700.0 | 8.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,000.0 | 700.0 | 8.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,000.0 | 700.0 | 8.57× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,675.5 | 428.5 | 8.58× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,775.2 | 439.0 | 8.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,085.0 | 2,910.0 | 8.62× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 10,605.0 | 1,230.0 | 8.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 800.0 | 8.63× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,300.0 | 2,930.0 | 8.63× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,529.0 | 638.8 | 8.66× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,389.5 | 160.5 | 8.66× faster |
| squared length | 3 elements | 347.5 | 40.1 | 8.66× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,520.5 | 174.5 | 8.71× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,072.3 | 465.5 | 8.75× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,640.0 | 2,920.0 | 8.78× faster |
| zeros like | 3 elements | 515.4 | 58.7 | 8.78× faster |
| Output reuse: cumsum | 8 × 3, float64 | 909.3 | 103.5 | 8.79× faster |
| linspace | 1,024 elements | 2,617.6 | 297.2 | 8.81× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,930.0 | 2,940.0 | 8.82× faster |
| roll | 1,024 elements | 3,098.5 | 350.8 | 8.83× faster |
| linspace: dtype=float64 | 512 samples | 2,565.0 | 290.0 | 8.84× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,080.0 | 235.0 | 8.85× faster |
| Output reuse: logical xor | 8 × 3, float64 | 727.7 | 81.7 | 8.90× faster |
| Output reuse: amin | 8 × 3, float64 | 1,022.2 | 114.8 | 8.91× faster |
| linspace: retstep=True | 8 samples | 2,050.0 | 230.0 | 8.91× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,361.7 | 711.2 | 8.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,205.0 | 1,140.0 | 8.95× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 922.7 | 103.0 | 8.96× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 1,648.0 | 183.5 | 8.98× faster |
| diagflat | 3 elements | 1,952.5 | 217.2 | 8.99× faster |
| prod | 3 elements | 733.0 | 81.5 | 8.99× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,070.0 | 230.0 | 9.00× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 24,140.0 | 2,670.0 | 9.04× faster |
| split | 3 elements | 2,859.8 | 316.3 | 9.04× faster |
| Arguments: interp period | 8 elements | 4,640.5 | 513.0 | 9.05× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,520.0 | 2,710.0 | 9.05× faster |
| mean | 1,024 elements | 1,421.5 | 156.5 | 9.08× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 36,650.5 | 4,025.0 | 9.11× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 9,242.9 | 1,014.3 | 9.11× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,335.0 | 145.0 | 9.21× faster |
| cumprod | 3 elements | 669.5 | 72.1 | 9.29× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 9,985.7 | 1,071.4 | 9.32× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,186,400.2 | 234,400.0 | 9.33× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 73,099.0 | 7,825.5 | 9.34× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,039.2 | 111.2 | 9.34× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,563.8 | 274.2 | 9.35× faster |
| isposinf | 3 elements | 806.5 | 86.2 | 9.35× faster |
| Output reuse: cumprod | 8 × 3, float64 | 926.0 | 99.0 | 9.35× faster |
| Arguments: size axis | 512 × 3, float64 | 1,030.0 | 110.0 | 9.36× faster |
| Output reuse: logical and | 8 × 3, float64 | 796.5 | 83.8 | 9.51× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,403,020.4 | 462,100.0 | 9.53× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 655,067.0 | 68,700.0 | 9.54× faster |
| mean method: out | 8 × 4 × 3, float64 | 1,820.0 | 190.0 | 9.58× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,545.0 | 160.2 | 9.64× faster |
| nanmin | 1,024 elements, finite/NaN | 1,559.5 | 161.5 | 9.66× faster |
| array split | 3 elements | 2,687.5 | 277.0 | 9.70× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,667.3 | 171.0 | 9.75× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,355.3 | 138.5 | 9.79× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 23,533.3 | 2,400.0 | 9.81× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,275.0 | 230.0 | 9.89× faster |
| linspace: dtype=float64 | 8 samples | 2,195.0 | 220.0 | 9.98× faster |
| sum method: out | 512 × 4 × 3, float64 | 23,735.0 | 2,370.0 | 10.01× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,868.8 | 585.7 | 10.02× faster |
| any | 3 elements | 851.0 | 84.8 | 10.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 24,466.7 | 2,433.3 | 10.05× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,075.8 | 501.0 | 10.13× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,085.0 | 2,375.0 | 10.14× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 5,454.0 | 534.0 | 10.21× faster |
| tile | 3 elements | 1,317.2 | 128.5 | 10.25× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 78,761.3 | 7,671.0 | 10.27× faster |
| interp.periodic | 3 elements | 4,467.0 | 434.8 | 10.27× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,098.3 | 495.2 | 10.29× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 101,734.3 | 9,859.8 | 10.32× faster |
| Output reuse: isposinf | 8 × 3, float64 | 779.2 | 75.2 | 10.36× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 102,157.5 | 9,829.5 | 10.39× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,100.0 | 200.0 | 10.50× faster |
| squared distance | 3 elements | 524.2 | 49.9 | 10.50× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 3,843.3 | 365.2 | 10.52× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,530.0 | 240.0 | 10.54× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 2,530.0 | 240.0 | 10.54× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,546.8 | 525.5 | 10.56× faster |
| amin | 3 elements | 691.3 | 65.3 | 10.59× faster |
| 3D vector squared distance | pre-existing rows | 526.0 | 49.6 | 10.61× faster |
| amax | 3 elements | 675.0 | 63.4 | 10.64× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 189,921.5 | 17,820.3 | 10.66× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,116.0 | 198.3 | 10.67× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 188,039.0 | 17,573.7 | 10.70× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 4,114.8 | 383.0 | 10.74× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 190,149.7 | 17,679.3 | 10.76× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 68,866.7 | 6,366.7 | 10.82× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 190,949.0 | 17,610.7 | 10.84× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 68,800.0 | 6,300.0 | 10.92× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,169.7 | 470.5 | 10.99× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,120.2 | 465.5 | 11.00× faster |
| argwhere | 3 elements | 1,095.8 | 99.6 | 11.00× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,950.0 | 1,356.2 | 11.02× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 5,686.0 | 515.0 | 11.04× faster |
| roll | 3 elements | 2,773.5 | 247.7 | 11.19× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,767.5 | 157.3 | 11.23× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 196,661.5 | 17,490.3 | 11.24× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 13,870.0 | 1,230.0 | 11.28× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 196,568.5 | 17,423.2 | 11.28× faster |
| Arguments: unique equal nan | 8 elements | 3,815.3 | 338.0 | 11.29× faster |
| nanmax | 1,024 elements, finite/NaN | 1,582.0 | 139.5 | 11.34× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,107.0 | 97.2 | 11.38× faster |
| 2D vector squared distance | pre-existing rows | 519.3 | 45.5 | 11.41× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,593.8 | 490.0 | 11.42× faster |
| Output reuse: ptp | 512 × 3, float64 | 14,383.3 | 1,257.0 | 11.44× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 6,075.0 | 530.0 | 11.46× faster |
| sum | 3 elements | 722.2 | 62.6 | 11.54× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 5,940.5 | 511.0 | 11.63× faster |
| 3D vector distance | pre-existing rows | 822.9 | 70.7 | 11.64× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 14,200.0 | 1,220.0 | 11.64× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 341,295.7 | 29,198.8 | 11.69× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,040.7 | 89.0 | 11.69× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 339,480.0 | 28,978.5 | 11.71× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 207,841.0 | 17,710.7 | 11.74× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 209,272.7 | 17,667.8 | 11.84× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 344,912.7 | 29,117.2 | 11.85× faster |
| distance | 3 elements | 847.7 | 71.5 | 11.86× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 207,356.7 | 17,472.3 | 11.87× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 346,502.5 | 29,177.5 | 11.88× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,857.7 | 156.0 | 11.91× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 209,683.2 | 17,607.5 | 11.91× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,342.5 | 111.0 | 12.09× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 225,480.0 | 18,640.0 | 12.10× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,989.8 | 659.3 | 12.12× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 6,723.8 | 552.4 | 12.17× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 7,700.0 | 630.0 | 12.22× faster |
| linalg.norm | 3 elements | 572.8 | 46.8 | 12.23× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 7,720.0 | 630.0 | 12.25× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,988.0 | 651.8 | 12.26× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 218,228.5 | 17,549.5 | 12.44× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 222,963.2 | 17,876.0 | 12.47× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 227,340.0 | 18,220.0 | 12.48× faster |
| 2D vector distance | pre-existing rows | 826.9 | 66.2 | 12.49× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 6,785.7 | 542.9 | 12.50× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 219,873.0 | 17,522.0 | 12.55× faster |
| 3D vector length (norm) | pre-existing rows | 577.1 | 46.0 | 12.55× faster |
| random.randint | 3 elements | 1,963.0 | 156.3 | 12.56× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 225,681.5 | 17,810.5 | 12.67× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 223,520.5 | 17,609.8 | 12.69× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,296.5 | 258.8 | 12.74× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 20,642.8 | 1,618.0 | 12.76× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 225,445.7 | 17,621.5 | 12.79× faster |
| 2D vector length (norm) | pre-existing rows | 575.3 | 44.8 | 12.85× faster |
| sum | 16,384 values, packed bool | 6,604.0 | 510.0 | 12.95× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 374,163.2 | 28,811.7 | 12.99× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 372,792.7 | 28,685.5 | 13.00× faster |
| any | 1,024 elements | 1,008.5 | 77.5 | 13.01× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 88,274.8 | 6,711.8 | 13.15× faster |
| linspace: subnormal scalar endpoints | 8 samples | 2,500.0 | 190.0 | 13.16× faster |
| linspace | 3 elements | 1,994.0 | 149.3 | 13.35× faster |
| mean | 3 elements | 1,210.3 | 89.7 | 13.48× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 237,621.5 | 17,566.2 | 13.53× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 236,103.2 | 17,419.2 | 13.55× faster |
| unique: axis=0, return counts | 512 × 2 | 110,925.0 | 8,160.0 | 13.59× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 6,273.5 | 456.0 | 13.76× faster |
| unique: return counts | 8 elements | 3,770.0 | 270.0 | 13.96× faster |
| sum | 128 values, packed bool | 941.5 | 66.5 | 14.16× faster |
| unique: axis=0, return index | 512 × 2 | 115,730.0 | 8,140.0 | 14.22× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 18,080.0 | 1,260.0 | 14.35× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 260,900.0 | 18,140.0 | 14.38× faster |
| all | 3 elements | 936.5 | 64.9 | 14.43× faster |
| Arguments: unique options | 8 elements | 6,729.8 | 466.0 | 14.44× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 121,750.0 | 8,400.0 | 14.49× faster |
| nanmin | 3 elements, finite/NaN | 1,446.5 | 99.5 | 14.54× faster |
| nanmax | 3 elements, finite/NaN | 1,464.0 | 100.5 | 14.57× faster |
| unique: return index, return counts, return inverse | 8 elements | 6,600.0 | 450.0 | 14.67× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 47,560.5 | 3,208.7 | 14.82× faster |
| Arguments: size axis | 8 × 3, float64 | 1,099.0 | 74.0 | 14.85× faster |
| isclose | 16 × 16, strided int64, broadcast column | 9,572.7 | 643.8 | 14.87× faster |
| normalize | 3 elements | 951.5 | 63.4 | 15.01× faster |
| linalg.det | 3 × 3 | 1,900.0 | 124.8 | 15.23× faster |
| isclose | 16 × 16, strided float64, broadcast column | 9,251.2 | 596.8 | 15.50× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 260,080.0 | 16,680.0 | 15.59× faster |
| 3D vector normalization | pre-existing rows | 969.8 | 62.0 | 15.63× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,339.8 | 149.5 | 15.65× faster |
| std | 1,024 elements | 5,061.8 | 323.0 | 15.67× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 51,740.0 | 3,240.0 | 15.97× faster |
| allclose | 16 × 16, strided float64, broadcast column | 10,352.2 | 647.5 | 15.99× faster |
| 2D vector normalization | pre-existing rows | 972.1 | 60.6 | 16.03× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 147,610.1 | 9,200.0 | 16.04× faster |
| Output reuse: amax | 512 × 3, float64 | 7,410.3 | 453.0 | 16.36× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,445.2 | 148.3 | 16.49× faster |
| Output reuse: amin | 512 × 3, float64 | 7,447.8 | 451.2 | 16.50× faster |
| Output reuse: mean | 8 × 3, float64 | 1,787.0 | 108.2 | 16.51× faster |
| linspace: array endpoints, axis=1 | 8 samples | 5,640.0 | 340.0 | 16.59× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 17,012.5 | 1,012.5 | 16.80× faster |
| var | 1,024 elements | 4,781.0 | 284.2 | 16.82× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 17,050.0 | 1,012.5 | 16.84× faster |
| Output reuse: var | 8 × 3, float64 | 4,276.8 | 251.5 | 17.00× faster |
| Arguments: var correction | 8 × 3, float64 | 4,445.0 | 255.8 | 17.38× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,424.5 | 253.5 | 17.45× faster |
| linspace: array endpoints, axis=1 | 512 samples | 9,715.0 | 550.0 | 17.66× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 325,985.7 | 18,063.8 | 18.05× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 321,167.7 | 17,782.8 | 18.06× faster |
| Output reuse: std | 8 × 3, float64 | 4,576.3 | 250.5 | 18.27× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 324,481.2 | 17,747.0 | 18.28× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 323,253.2 | 17,583.0 | 18.38× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,387.3 | 237.7 | 18.45× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,737.5 | 250.5 | 18.91× faster |
| nansum | 1,024 elements, finite/NaN | 3,728.5 | 197.0 | 18.93× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,908.6 | 153.1 | 18.99× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,675.3 | 243.2 | 19.22× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 50,100.0 | 2,600.0 | 19.27× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 50,366.7 | 2,600.0 | 19.37× faster |
| Arguments: std correction | 8 × 3, float64 | 4,720.5 | 241.8 | 19.53× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 350,930.5 | 17,617.5 | 19.92× faster |
| Array protocol: contains | 3 int64 elements | 759.2 | 38.1 | 19.94× faster |
| coplanar: integer points | 576 elements | 14,977.0 | 723.3 | 20.71× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 349,638.5 | 16,844.7 | 20.76× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,796.3 | 85.0 | 21.13× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,231.5 | 105.0 | 21.25× faster |
| nansum | 3 elements, finite/NaN | 1,875.3 | 86.3 | 21.74× faster |
| random.seed | seed value | 1,079.5 | 48.0 | 22.49× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,233.0 | 143.0 | 22.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 57,150.0 | 2,300.0 | 24.85× faster |
| unique: axis=0, return index | 8 × 2 | 10,675.0 | 380.0 | 28.09× faster |
| unique: axis=0, return counts | 8 × 2 | 12,060.0 | 410.0 | 29.41× faster |
| unique | 3 elements | 3,700.0 | 121.7 | 30.39× faster |
| var | 3 elements | 3,975.2 | 127.8 | 31.12× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 8,477.0 | 271.7 | 31.19× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 15,035.0 | 480.0 | 31.32× faster |
| Arguments: allclose atol | 8 × 3, float64 | 7,661.3 | 241.8 | 31.69× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 13,943.8 | 437.7 | 31.85× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 7,634.0 | 239.0 | 31.94× faster |
| allclose | 3 elements | 7,531.5 | 226.8 | 33.21× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 7,372.0 | 204.5 | 36.05× faster |
| std | 3 elements | 4,244.0 | 116.0 | 36.59× faster |
| Arguments: isclose atol | 8 × 3, float64 | 6,753.3 | 174.0 | 38.81× faster |
| isclose | 3 elements | 6,487.8 | 155.7 | 41.65× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 6,696.5 | 160.7 | 41.66× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 52,807.5 | 1,131.7 | 46.66× faster |
| 3D vector cross product | pre-existing rows | 7,755.2 | 55.6 | 139.42× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 19,191.2 | 136.0 | 141.11× faster |
| Array protocol: repr | 3 int64 elements | 8,617.4 | 59.8 | 144.03× faster |
| cross | 3 elements | 8,025.4 | 55.3 | 145.19× faster |
| coplanar | 4 points | 10,017.5 | 62.7 | 159.64× faster |
| coplanar | 1,024 points | 621,570.3 | 888.0 | 699.97× faster |
| get vector math | Python setting | — | 33.7 | — |
| set vector math | Python setting | — | 29.1 | — |
| vector math | Python setting | — | 592.7 | — |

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

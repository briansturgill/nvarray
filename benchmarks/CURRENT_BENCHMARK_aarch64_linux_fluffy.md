# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-28 14:12 MST on **fred**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4834/5042**
Output reuse at or above 2.0× NumPy: **834/1372**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **3.72× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 17,366.5 | 46,052.7 | 2.65× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 11,997.0 | 29,564.3 | 2.46× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,720.0 | 27,260.0 | 2.14× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 4,561.7 | 9,301.6 | 2.04× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 4,660.0 | 9,192.7 | 1.97× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,240.0 | 26,000.0 | 1.96× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 196.2 | 382.0 | 1.95× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,880.0 | 25,020.0 | 1.94× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,700.0 | 23,940.0 | 1.89× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 4,522.6 | 8,364.8 | 1.85× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,220.0 | 26,180.0 | 1.84× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 240.0 | 440.0 | 1.83× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 4,686.5 | 8,443.2 | 1.80× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,840.0 | 25,620.0 | 1.73× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,308.7 | 2,146.5 | 1.64× slower |
| interp **NumPy wins** | 1,024 elements | 2,991.5 | 4,906.0 | 1.64× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,480.0 | 23,340.0 | 1.61× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,580.0 | 22,580.0 | 1.55× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,620.0 | 17,220.0 | 1.48× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,600.0 | 18,200.0 | 1.44× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 43,440.0 | 61,380.0 | 1.41× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,480.0 | 16,220.0 | 1.41× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 4,900.0 | 1.40× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 1,864.0 | 2,597.2 | 1.39× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,940.0 | 16,380.0 | 1.37× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,000.0 | 17,820.0 | 1.37× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 6,300.0 | 1.37× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,520.0 | 17,040.0 | 1.36× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 1,255.4 | 1,706.6 | 1.36× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 1,795.0 | 2,425.0 | 1.35× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 5,522.4 | 7,401.7 | 1.34× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,300.0 | 4,400.0 | 1.33× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,560.0 | 17,900.0 | 1.32× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 41,020.0 | 53,940.0 | 1.31× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,044.1 | 1,353.8 | 1.30× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,680.0 | 16,400.0 | 1.29× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,000.0 | 15,520.0 | 1.29× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,940.0 | 15,280.0 | 1.28× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,179.7 | 6,626.0 | 1.28× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 4,500.0 | 5,750.0 | 1.28× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,820.0 | 16,300.0 | 1.27× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 2,010.0 | 2,555.0 | 1.27× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,055.8 | 1,339.4 | 1.27× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,420.0 | 16,960.0 | 1.26× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,960.0 | 17,640.0 | 1.26× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,322.9 | 6,680.2 | 1.25× slower |
| Column-major output: square **NumPy wins** | 99 × 331, float64, transposed | 5,240.8 | 6,562.5 | 1.25× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,262.3 | 6,568.2 | 1.25× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,200.0 | 16,440.0 | 1.25× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,820.0 | 16,980.0 | 1.23× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 13,600.0 | 16,640.0 | 1.22× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,460.0 | 17,680.0 | 1.22× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 41,160.0 | 50,280.0 | 1.22× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,520.0 | 17,720.0 | 1.22× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,380.0 | 16,320.0 | 1.22× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,060.0 | 15,920.0 | 1.22× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,940.0 | 18,160.0 | 1.22× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,280.0 | 17,340.0 | 1.21× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 1,409.6 | 1,703.8 | 1.21× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,120.0 | 18,220.0 | 1.21× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 30,920.0 | 37,220.0 | 1.20× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 31,240.0 | 37,520.0 | 1.20× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 13,260.0 | 15,920.0 | 1.20× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,620.0 | 15,020.0 | 1.19× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,440.0 | 17,180.0 | 1.19× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 33,880.0 | 40,120.0 | 1.18× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,880.0 | 18,560.0 | 1.17× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,920.0 | 16,180.0 | 1.16× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 33.4 | 38.6 | 1.16× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 31,880.0 | 36,780.0 | 1.15× slower |
| integer operator.power **NumPy wins** | 1,024 elements, int64 | 1,481.0 | 1,704.1 | 1.15× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,880.0 | 17,120.0 | 1.15× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,400.0 | 15,340.0 | 1.14× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 31,060.0 | 35,380.0 | 1.14× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 18,533.3 | 21,000.0 | 1.13× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 18,533.3 | 21,000.0 | 1.13× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 18,366.7 | 20,800.0 | 1.13× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,285.3 | 3,709.1 | 1.13× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 390.0 | 440.0 | 1.13× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 18,633.3 | 21,000.0 | 1.13× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 33,100.0 | 37,260.0 | 1.13× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 33.8 | 37.9 | 1.12× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,620.0 | 17,500.0 | 1.12× slower |
| fmin **NumPy wins** | 1,024 elements | 402.5 | 448.0 | 1.11× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,720.0 | 15,220.0 | 1.11× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,760.0 | 16,340.0 | 1.11× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,640.0 | 16,180.0 | 1.11× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 391,080.0 | 431,860.0 | 1.10× slower |
| in-place power **NumPy wins** | 1,024 elements | 1,000.0 | 1,100.0 | 1.10× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,820.0 | 16,300.0 | 1.10× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,278.5 | 3,594.8 | 1.10× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 404,060.0 | 441,940.2 | 1.09× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,204.7 | 3,495.6 | 1.09× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 14,620.0 | 15,880.0 | 1.09× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 29,766.7 | 32,300.0 | 1.09× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 19,066.7 | 20,666.7 | 1.08× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,720.0 | 14,840.0 | 1.08× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 33,860.0 | 36,580.0 | 1.08× slower |
| bitwise or: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 6,704.0 | 7,220.0 | 1.08× slower |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 6,894.0 | 7,392.0 | 1.07× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,060.0 | 18,280.0 | 1.07× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 129,260.0 | 138,420.0 | 1.07× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,760.0 | 14,720.0 | 1.07× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,100.0 | 10,800.0 | 1.07× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 14,900.0 | 15,920.0 | 1.07× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 6,878.0 | 7,336.0 | 1.07× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 6,704.0 | 7,148.0 | 1.07× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,042.8 | 5,368.6 | 1.06× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 34,620.0 | 36,760.0 | 1.06× slower |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 32,933.3 | 34,900.0 | 1.06× slower |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 7,878.0 | 8,316.0 | 1.06× slower |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,127.9 | 5,406.6 | 1.05× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 136,740.0 | 143,820.0 | 1.05× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,115.7 | 5,374.1 | 1.05× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,300.0 | 10,800.0 | 1.05× slower |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,195.3 | 5,442.1 | 1.05× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,071.9 | 5,309.5 | 1.05× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,222.0 | 1,278.0 | 1.05× slower |
| divide: rank 1, same shape, in-place **NumPy wins** | 300,000, float64 | 55,256.0 | 57,762.0 | 1.05× slower |
| Column-major output: floor **NumPy wins** | 99 × 331, float64, transposed | 5,075.8 | 5,304.6 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 45.7 | 47.8 | 1.04× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 7,388.0 | 7,704.0 | 1.04× slower |
| Column-major output: absolute **NumPy wins** | 99 × 331, float64, transposed | 5,170.3 | 5,381.7 | 1.04× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 7,882.0 | 8,200.0 | 1.04× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 21,860.0 | 22,740.0 | 1.04× slower |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,170.1 | 5,376.7 | 1.04× slower |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 6,718.0 | 6,976.0 | 1.04× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,211.7 | 5,410.6 | 1.04× slower |
| Column-major output: negative **NumPy wins** | 99 × 331, float64, transposed | 5,308.0 | 5,500.9 | 1.04× slower |
| fmin.different **NumPy wins** | 1,024 elements | 410.3 | 424.2 | 1.03× slower |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 6,720.0 | 6,944.0 | 1.03× slower |
| divide: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, float64 | 67,380.0 | 69,606.0 | 1.03× slower |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,234.7 | 5,405.0 | 1.03× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 5,307.1 | 5,474.9 | 1.03× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,192.0 | 1,228.0 | 1.03× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 12,400.0 | 12,766.7 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 46.0 | 47.2 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 47.0 | 48.2 | 1.03× slower |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 6,938.0 | 7,110.0 | 1.02× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 8,251.2 | 8,455.3 | 1.02× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 374.7 | 384.0 | 1.02× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 6,818.0 | 6,974.0 | 1.02× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 22,020.0 | 22,500.0 | 1.02× slower |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 7,894.0 | 8,056.0 | 1.02× slower |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 6,754.0 | 6,890.0 | 1.02× slower |
| divide: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, float64 | 66,738.0 | 68,076.0 | 1.02× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,769.5 | 2,823.0 | 1.02× slower |
| bitwise and: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 6,806.0 | 6,934.0 | 1.02× slower |
| logical and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 7,800.0 | 7,946.0 | 1.02× slower |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 6,864.0 | 6,988.0 | 1.02× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 7,974.0 | 8,116.0 | 1.02× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 20,340.0 | 20,700.0 | 1.02× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 30,166.7 | 30,700.0 | 1.02× slower |
| logical or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 7,844.0 | 7,970.0 | 1.02× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 7,701.6 | 7,824.0 | 1.02× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,883.3 | 1,912.8 | 1.02× slower |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 7,834.0 | 7,944.0 | 1.01× slower |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 6,934.0 | 7,028.0 | 1.01× slower |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,723.6 | 7,825.0 | 1.01× slower |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,712.9 | 7,812.8 | 1.01× slower |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 55,964.0 | 56,686.0 | 1.01× slower |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,700.5 | 7,796.8 | 1.01× slower |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 67,462.0 | 68,298.0 | 1.01× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,033.6 | 1,046.3 | 1.01× slower |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,093.8 | 9,199.9 | 1.01× slower |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 6,800.0 | 6,878.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 47.0 | 47.5 | 1.01× slower |
| hstack: rank 4, float64, contiguous, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 943,880.0 | 953,680.2 | 1.01× slower |
| Column-major output: divide **NumPy wins** | 99 × 331, float64, transposed | 7,636.3 | 7,713.8 | 1.01× slower |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 67,562.0 | 68,232.0 | 1.01× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 7,697.3 | 7,770.5 | 1.01× slower |
| divide: rank 1, same shape, allocate **NumPy wins** | 300,000, float64 | 66,898.0 | 67,514.0 | 1.01× slower |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,112.6 | 9,194.8 | 1.01× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 25,930.0 | 26,161.0 | 1.01× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 7,976.0 | 8,046.0 | 1.01× slower |
| Contour: minimum identical **NumPy wins** | 4,096 elements | 722.9 | 729.2 | 1.01× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 21,440.0 | 21,620.0 | 1.01× slower |
| Column-major output: sqrt **NumPy wins** | 99 × 331, float64, transposed | 9,113.8 | 9,186.3 | 1.01× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 9,138.8 | 9,208.2 | 1.01× slower |
| Column-major output: equal **NumPy wins** | 99 × 331, float64, transposed | 5,515.3 | 5,557.1 | 1.01× slower |
| divide: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 55,400.0 | 55,800.0 | 1.01× slower |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 54,840.0 | 55,234.0 | 1.01× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,388.0 | 5,424.7 | 1.01× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 21,940.0 | 22,080.0 | 1.01× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 7,966.0 | 8,016.0 | 1.01× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 8,066.0 | 8,116.0 | 1.01× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 369.0 | 371.0 | 1.01× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 12,433.3 | 12,500.0 | 1.01× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 7,716.3 | 7,755.4 | 1.01× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,776.5 | 7,810.5 | 1.00× slower |
| fmax **NumPy wins** | 1,024 elements | 401.5 | 403.2 | 1.00× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,857.6 | 1,863.8 | 1.00× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,580.3 | 5,597.2 | 1.00× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 21,640.0 | 21,700.0 | 1.00× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 22,140.0 | 22,200.0 | 1.00× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,633.2 | 5,648.4 | 1.00× slower |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,584.3 | 5,598.7 | 1.00× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 19,820.0 | 19,860.0 | 1.00× slower |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 6,694.0 | 6,706.0 | 1.00× slower |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,450.0 | 7,462.0 | 1.00× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 7,732.0 | 7,744.0 | 1.00× slower |
| bitwise xor: rank 1, same shape, in-place **NumPy wins** | 300,000, int64 | 59,834.0 | 59,906.0 | 1.00× slower |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 30,233.3 | 30,266.7 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 30.0 | 30.0 | 1.00× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 40,460.0 | 40,480.0 | 1.00× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,669.0 | 5,670.2 | 1.00× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,333.3 | 3,334.0 | 1.00× slower |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | 1.00× faster |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,648.3 | 5,647.1 | 1.00× faster |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,631.8 | 5,630.7 | 1.00× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 5,662.3 | 5,659.5 | 1.00× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,656.9 | 5,652.7 | 1.00× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 21,500.0 | 21,480.0 | 1.00× faster |
| Column-major output: add | 128 × 256, float64, transposed | 7,669.0 | 7,656.1 | 1.00× faster |
| tan | 1,024 elements | 4,002.6 | 3,995.5 | 1.00× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 7,768.0 | 7,754.0 | 1.00× faster |
| Column-major output: less | 99 × 331, float64, transposed | 5,672.3 | 5,659.1 | 1.00× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 7,712.3 | 7,692.8 | 1.00× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 15,580.0 | 15,540.0 | 1.00× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,760.0 | 13,720.0 | 1.00× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,640.0 | 13,600.0 | 1.00× faster |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,629.3 | 5,610.2 | 1.00× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 6,674.0 | 6,650.0 | 1.00× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 34,733.3 | 34,600.0 | 1.00× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 7,732.8 | 7,702.5 | 1.00× faster |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,666.5 | 5,643.3 | 1.00× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 363.0 | 361.5 | 1.00× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 29,933.3 | 29,800.0 | 1.00× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 5,669.2 | 5,643.8 | 1.00× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 7,669.6 | 7,633.3 | 1.00× faster |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 55,266.0 | 54,992.0 | 1.00× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 7,596.4 | 7,553.3 | 1.01× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 20,080.0 | 19,960.0 | 1.01× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 5,674.2 | 5,640.1 | 1.01× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 7,689.6 | 7,637.5 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,600.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,700.0 | 21,550.0 | 1.01× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,789.7 | 7,735.4 | 1.01× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 8,300.0 | 8,240.0 | 1.01× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 21,380.0 | 21,220.0 | 1.01× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,935.0 | 8,868.0 | 1.01× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 5,687.2 | 5,643.1 | 1.01× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 55,732.0 | 55,298.0 | 1.01× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 7,765.9 | 7,704.8 | 1.01× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,665.3 | 5,620.5 | 1.01× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 7,736.0 | 7,674.0 | 1.01× faster |
| Column-major output: less | 128 × 256, float64, transposed | 5,698.0 | 5,651.6 | 1.01× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,843.0 | 6,785.3 | 1.01× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,751.7 | 7,685.8 | 1.01× faster |
| Column-major output: add | 99 × 331, float64, transposed | 7,761.7 | 7,694.2 | 1.01× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 5,680.1 | 5,630.1 | 1.01× faster |
| Column-major output: add | 128 × 256, int64, transposed | 7,780.8 | 7,708.8 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 34.1 | 33.8 | 1.01× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,845.3 | 7,768.3 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,900.0 | 1.01× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 8,102.0 | 8,020.0 | 1.01× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,735.3 | 7,653.8 | 1.01× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 376.0 | 372.0 | 1.01× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 7,776.8 | 7,692.8 | 1.01× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 26,691.5 | 26,395.5 | 1.01× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,690.1 | 7,597.8 | 1.01× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 287.5 | 284.0 | 1.01× faster |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 55,364.0 | 54,672.0 | 1.01× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,857.8 | 4,796.5 | 1.01× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 13,680.0 | 13,500.0 | 1.01× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 8,002.0 | 7,896.0 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,864.5 | 10,714.5 | 1.01× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 5,726.4 | 5,645.6 | 1.01× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 5,740.9 | 5,659.1 | 1.01× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 8,964.5 | 8,835.5 | 1.01× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 65,760.0 | 64,804.0 | 1.01× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 7,729.8 | 7,612.2 | 1.02× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 355.5 | 350.0 | 1.02× faster |
| Column-major output: add | 99 × 331, int64, transposed | 7,807.8 | 7,686.7 | 1.02× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,843.2 | 7,719.6 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,950.0 | 21,600.0 | 1.02× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 21,860.0 | 21,500.0 | 1.02× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 8,084.0 | 7,950.0 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 21,580.0 | 21,220.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 17,600.0 | 17,300.0 | 1.02× faster |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,735.3 | 5,636.7 | 1.02× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,834.6 | 7,696.8 | 1.02× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 366.5 | 360.0 | 1.02× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,748.7 | 7,610.5 | 1.02× faster |
| multiply: rank 2, same shape, in-place | 100,000 × 3, float64 | 55,926.0 | 54,928.0 | 1.02× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 29,866.7 | 29,333.3 | 1.02× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 56,766.0 | 55,752.0 | 1.02× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 70,846.0 | 69,548.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 10,800.0 | 10,600.0 | 1.02× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 8,506.0 | 8,348.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,050.0 | 7,900.0 | 1.02× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 8,346.0 | 8,188.0 | 1.02× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 200,910.0 | 197,092.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,100.0 | 9,900.0 | 1.02× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,716.3 | 5,603.1 | 1.02× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 54,924.0 | 53,820.0 | 1.02× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 56,202.0 | 55,064.0 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 9,600.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 14,400.0 | 14,100.0 | 1.02× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 71,772.0 | 70,270.0 | 1.02× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 7,908.0 | 7,742.0 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 49,480.0 | 48,440.0 | 1.02× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,856.9 | 7,691.6 | 1.02× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 8,644.5 | 8,459.7 | 1.02× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 8,010.0 | 7,838.0 | 1.02× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 57,324.0 | 56,086.0 | 1.02× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 70,642.0 | 69,100.0 | 1.02× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 57,798.0 | 56,518.0 | 1.02× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,894.5 | 7,717.9 | 1.02× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 21,420.0 | 20,940.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,800.0 | 17,400.0 | 1.02× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 376.0 | 367.5 | 1.02× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 8,510.0 | 8,316.0 | 1.02× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,814.6 | 7,634.9 | 1.02× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 7,458.0 | 7,286.0 | 1.02× faster |
| integer remainder | 1,024 elements, int64 | 1,411.7 | 1,378.9 | 1.02× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,376.0 | 7,200.0 | 1.02× faster |
| arctan2 | 1,024 elements | 7,311.0 | 7,135.0 | 1.02× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 5,512.6 | 5,377.0 | 1.03× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 29,333.3 | 28,600.0 | 1.03× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 39,200.0 | 38,220.0 | 1.03× faster |
| multiply: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,260.0 | 1,228.0 | 1.03× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,885.4 | 7,683.3 | 1.03× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 69,000.0 | 67,224.0 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,873.8 | 9,618.5 | 1.03× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 21,180.0 | 20,620.0 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,100.0 | 14,700.0 | 1.03× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 70,870.0 | 68,958.0 | 1.03× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,202.7 | 8,954.0 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 14,700.0 | 14,300.0 | 1.03× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 60,244.0 | 58,594.0 | 1.03× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 8,116.0 | 7,892.0 | 1.03× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 8,326.0 | 8,096.0 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,134.0 | 4,019.5 | 1.03× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 34,133.3 | 33,166.7 | 1.03× faster |
| log1p | 1,024 elements | 7,334.0 | 7,126.2 | 1.03× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 5,746.8 | 5,582.2 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,300.0 | 10,000.0 | 1.03× faster |
| log10 | 1,024 elements | 5,064.5 | 4,915.0 | 1.03× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 5,998.5 | 5,813.0 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 9,400.0 | 1.03× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 21,660.0 | 20,980.0 | 1.03× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 8,408.0 | 8,136.0 | 1.03× faster |
| cos | 1,024 elements | 3,830.2 | 3,703.8 | 1.03× faster |
| sinh | 1,024 elements | 6,026.0 | 5,823.0 | 1.03× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 6,998.0 | 6,762.0 | 1.03× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 5,817.4 | 5,620.7 | 1.04× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 8,670.0 | 8,374.0 | 1.04× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 54,506.0 | 52,626.0 | 1.04× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,682.0 | 7,416.0 | 1.04× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 70,712.0 | 68,176.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,050.0 | 10,650.0 | 1.04× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 35,833.3 | 34,533.3 | 1.04× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,476.0 | 7,204.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,200.0 | 7,900.0 | 1.04× faster |
| integer mod | 1,024 elements, int64 | 1,418.7 | 1,366.3 | 1.04× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 15,660.0 | 15,080.0 | 1.04× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 57,810.0 | 55,636.0 | 1.04× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,336.7 | 2,248.8 | 1.04× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 5,227.2 | 5,028.8 | 1.04× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 8,572.0 | 8,246.0 | 1.04× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,050.0 | 1,010.0 | 1.04× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 19,840.0 | 19,080.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 163.5 | 157.2 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,300.0 | 9,900.0 | 1.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,383.5 | 1,328.6 | 1.04× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,618.2 | 5,394.5 | 1.04× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,653.1 | 5,427.6 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,000.0 | 9,600.0 | 1.04× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,184.0 | 6,896.0 | 1.04× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 20,320.0 | 19,500.0 | 1.04× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 20,000.0 | 19,180.0 | 1.04× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,326.5 | 7,026.0 | 1.04× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 22,780.0 | 21,840.0 | 1.04× faster |
| arccos | 1,024 elements | 3,630.1 | 3,479.1 | 1.04× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,044.2 | 4,834.0 | 1.04× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 35,933.3 | 34,433.3 | 1.04× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 15,780.0 | 15,120.0 | 1.04× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 29,966.7 | 28,700.0 | 1.04× faster |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,650.8 | 5,411.9 | 1.04× faster |
| sin | 1,024 elements | 3,645.3 | 3,490.7 | 1.04× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 59,068.0 | 56,542.0 | 1.04× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 383.5 | 367.0 | 1.04× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 4,400.0 | 1.05× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,064.0 | 5,797.0 | 1.05× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 33,200.0 | 31,733.3 | 1.05× faster |
| argsort | 64 × 64, bool, strided axis 0 | 21,674.2 | 20,706.5 | 1.05× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 35,566.7 | 33,966.7 | 1.05× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 33,300.0 | 31,800.0 | 1.05× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 71,636.0 | 68,362.0 | 1.05× faster |
| arcsin | 1,024 elements | 3,530.0 | 3,367.8 | 1.05× faster |
| take | 1,024 elements | 1,178.5 | 1,123.8 | 1.05× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 8,062.0 | 7,684.0 | 1.05× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 83,566.7 | 79,633.3 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 1,000.0 | 1.05× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 29,900.0 | 28,466.7 | 1.05× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,714.8 | 4,487.3 | 1.05× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,484.0 | 7,118.0 | 1.05× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 38,692.5 | 36,780.5 | 1.05× faster |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 71,130.0 | 67,566.0 | 1.05× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 36,366.7 | 34,533.3 | 1.05× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,316.0 | 8,846.0 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 9,400.0 | 1.05× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,500.0 | 7,120.0 | 1.05× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 18,780.0 | 17,820.0 | 1.05× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,368.0 | 2,246.9 | 1.05× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 19,860.0 | 18,840.0 | 1.05× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 721.7 | 684.3 | 1.05× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 394.5 | 374.0 | 1.05× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 21,880.0 | 20,740.0 | 1.05× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 950.0 | 900.0 | 1.06× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 18,920.0 | 17,920.0 | 1.06× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 70,648.0 | 66,898.0 | 1.06× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 19,000.0 | 17,960.0 | 1.06× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 20,340.0 | 19,220.0 | 1.06× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 18,920.0 | 17,860.0 | 1.06× faster |
| Contour: read-only buffer | 12 × 2, float64 | 292.0 | 275.5 | 1.06× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 15,480.0 | 14,600.0 | 1.06× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,640.0 | 11,920.0 | 1.06× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 15,480.0 | 14,580.0 | 1.06× faster |
| arctan | 1,024 elements | 2,857.5 | 2,690.8 | 1.06× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 18,840.0 | 17,740.0 | 1.06× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 15,480.0 | 14,560.0 | 1.06× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 38,866.0 | 36,553.5 | 1.06× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 36,300.0 | 34,133.3 | 1.06× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,722.4 | 5,379.9 | 1.06× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 18,800.0 | 17,660.0 | 1.06× faster |
| expm1 | 1,024 elements | 3,372.0 | 3,167.5 | 1.06× faster |
| arcsinh | 1,024 elements | 5,492.8 | 5,159.0 | 1.06× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 380.5 | 357.0 | 1.07× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 15,480.0 | 14,520.0 | 1.07× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,512.0 | 7,045.5 | 1.07× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 59,234.0 | 55,554.0 | 1.07× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,060.0 | 15,060.0 | 1.07× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 58,830.0 | 55,160.0 | 1.07× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 58,502.0 | 54,850.0 | 1.07× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 45,360.2 | 42,520.0 | 1.07× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,100.0 | 15,080.0 | 1.07× faster |
| Array method: tolist | 3 elements | 72.4 | 67.7 | 1.07× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 382.0 | 357.0 | 1.07× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,700.0 | 12,800.0 | 1.07× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 4,725.0 | 4,412.5 | 1.07× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 13,500.0 | 12,600.0 | 1.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,004.3 | 2,803.1 | 1.07× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 16,020.0 | 14,940.0 | 1.07× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 18,940.0 | 17,620.0 | 1.07× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 33,333.3 | 31,000.0 | 1.08× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 16,000.0 | 14,880.0 | 1.08× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 7,387.5 | 6,862.5 | 1.08× faster |
| sin out **Below 2.0×** | 512 elements | 1,890.0 | 1,755.0 | 1.08× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,498.0 | 6,962.0 | 1.08× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 14,260.0 | 13,240.0 | 1.08× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 16,060.0 | 14,900.0 | 1.08× faster |
| Arguments: unique equal nan | 512 elements | 5,395.0 | 5,005.0 | 1.08× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 22,400.0 | 20,780.0 | 1.08× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 14,360.0 | 13,320.0 | 1.08× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 16,000.0 | 14,840.0 | 1.08× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 16,640.0 | 15,420.0 | 1.08× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,080.0 | 14,900.0 | 1.08× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,060.0 | 14,880.0 | 1.08× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 4,737.5 | 4,387.5 | 1.08× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 14,180.0 | 13,120.0 | 1.08× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,200.0 | 1.08× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 12,720.0 | 11,740.0 | 1.08× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,560.0 | 12,500.0 | 1.08× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,220.0 | 13,100.0 | 1.09× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,580.0 | 15,260.0 | 1.09× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 387.5 | 356.5 | 1.09× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 379.5 | 349.0 | 1.09× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,671.5 | 2,456.5 | 1.09× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 391.0 | 359.0 | 1.09× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,200.0 | 13,020.0 | 1.09× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 13,700.0 | 12,560.0 | 1.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 2,980.5 | 2,732.4 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 13,040.0 | 11,940.0 | 1.09× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,200.0 | 13,000.0 | 1.09× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 4,712.5 | 4,312.5 | 1.09× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 31,600.0 | 28,900.0 | 1.09× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,700.0 | 11,600.0 | 1.09× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 3,745.5 | 3,418.2 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 43,747.2 | 39,922.3 | 1.10× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 13,640.0 | 12,440.0 | 1.10× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,500.0 | 11,400.0 | 1.10× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 38,833.3 | 35,400.0 | 1.10× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 13,520.0 | 12,320.0 | 1.10× faster |
| Arguments: take clip | 512 × 3, float64 | 1,450.0 | 1,320.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 43,176.3 | 39,214.2 | 1.10× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 396.5 | 360.0 | 1.10× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,342.0 | 5,757.0 | 1.10× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,181.5 | 5,606.5 | 1.10× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 4,775.0 | 4,325.0 | 1.10× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,700.0 | 11,500.0 | 1.10× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 3,745.5 | 3,390.9 | 1.10× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,600.0 | 12,300.0 | 1.11× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,720.0 | 11,500.0 | 1.11× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 12,720.0 | 11,500.0 | 1.11× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 3,763.6 | 3,400.0 | 1.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 1,754.3 | 1,584.4 | 1.11× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,600.0 | 12,280.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 8,449.2 | 7,620.1 | 1.11× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 12,720.0 | 11,460.0 | 1.11× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,600.0 | 12,240.2 | 1.11× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 384.5 | 346.0 | 1.11× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 33,900.0 | 30,500.0 | 1.11× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 12,720.0 | 11,440.0 | 1.11× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,660.0 | 12,280.0 | 1.11× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 224,918.7 | 202,096.9 | 1.11× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 7,230.0 | 6,487.5 | 1.11× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 12,640.0 | 11,340.0 | 1.11× faster |
| subtract: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,340.0 | 1,202.0 | 1.11× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,437.5 | 7,568.0 | 1.11× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,315.5 | 7,455.5 | 1.12× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,674.0 | 2,396.5 | 1.12× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,700.0 | 11,380.0 | 1.12× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 13,720.0 | 12,280.0 | 1.12× faster |
| Array method: tobytes | 3 elements | 57.6 | 51.5 | 1.12× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,195,480.0 | 1,069,320.0 | 1.12× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 13,740.0 | 12,280.0 | 1.12× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,840.0 | 11,460.0 | 1.12× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 13,760.0 | 12,280.0 | 1.12× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 354.0 | 315.5 | 1.12× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 223,452.2 | 199,149.2 | 1.12× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 13,780.0 | 12,280.0 | 1.12× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 36,366.7 | 32,400.0 | 1.12× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,172,700.0 | 1,042,940.0 | 1.12× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 12,460.0 | 11,080.0 | 1.12× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,572.0 | 1,397.5 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 674.2 | 599.0 | 1.13× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,586.2 | 1,408.3 | 1.13× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,575.7 | 1,398.0 | 1.13× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 12,800.2 | 11,340.0 | 1.13× faster |
| Contour: isfinite all | 16,384 elements | 2,316.7 | 2,050.0 | 1.13× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,567.2 | 1,386.2 | 1.13× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 224,628.0 | 198,531.2 | 1.13× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,186.7 | 2,814.5 | 1.13× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 336.8 | 296.8 | 1.13× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 47,300.0 | 41,666.7 | 1.14× faster |
| Output reuse: argmax **Below 2.0×** | 512 × 3, float64 | 1,567.8 | 1,379.3 | 1.14× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 40,533.3 | 35,633.3 | 1.14× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 225,104.2 | 197,808.0 | 1.14× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 16,500.0 | 14,460.0 | 1.14× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 4,950.0 | 4,337.5 | 1.14× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 402.5 | 352.5 | 1.14× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,583.2 | 1,386.0 | 1.14× faster |
| Contour: read-only buffer | 100 × 2, float64 | 305.0 | 267.0 | 1.14× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 386,851.4 | 338,481.7 | 1.14× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 389,703.4 | 340,586.4 | 1.14× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,720.0 | 10,220.0 | 1.15× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 16,157.1 | 14,089.0 | 1.15× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 85,366.7 | 74,433.3 | 1.15× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 398.0 | 347.0 | 1.15× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 216,087.7 | 188,250.7 | 1.15× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,590.3 | 1,385.0 | 1.15× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 391,160.4 | 340,525.7 | 1.15× faster |
| Contour: read-only buffer | 36 × 2, float64 | 272.5 | 237.0 | 1.15× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,576.0 | 1,370.0 | 1.15× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 397.0 | 345.0 | 1.15× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 390,131.9 | 339,027.9 | 1.15× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 5,545.5 | 4,818.2 | 1.15× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,537.0 | 2,202.5 | 1.15× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 964,580.0 | 837,100.0 | 1.15× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 943,320.0 | 818,100.0 | 1.15× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,720.0 | 10,160.0 | 1.15× faster |
| Contour: minimum identical | 10,000 elements | 2,065.0 | 1,790.0 | 1.15× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 5,772.7 | 5,000.0 | 1.15× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 213,181.5 | 184,501.0 | 1.16× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 7,962.5 | 6,887.5 | 1.16× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 214,936.2 | 185,808.2 | 1.16× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 9,470.5 | 8,181.5 | 1.16× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,220.0 | 11,420.0 | 1.16× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,234,900.2 | 1,065,620.0 | 1.16× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 415.0 | 358.0 | 1.16× faster |
| determinant | 32 × 32 | 5,103.3 | 4,400.6 | 1.16× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 419,437.6 | 361,447.7 | 1.16× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 421,297.9 | 362,211.4 | 1.16× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 7,962.5 | 6,837.5 | 1.16× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 37,333.3 | 32,033.3 | 1.17× faster |
| Contour: minimum identical | 16,384 elements | 3,341.7 | 2,866.7 | 1.17× faster |
| in-place power | 3 elements | 700.0 | 600.0 | 1.17× faster |
| Arguments: bincount weights | 512 elements | 770.0 | 660.0 | 1.17× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 24,000.0 | 20,540.0 | 1.17× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 8,162.5 | 6,975.0 | 1.17× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 424,220.5 | 362,399.7 | 1.17× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 7,800.0 | 6,662.5 | 1.17× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 13,466.7 | 11,500.0 | 1.17× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 12,017.5 | 10,258.5 | 1.17× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 5,836.4 | 4,981.8 | 1.17× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 387.5 | 330.5 | 1.17× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 5,863.6 | 5,000.0 | 1.17× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 1,987.0 | 1,693.5 | 1.17× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,201,820.2 | 1,023,660.0 | 1.17× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 404.5 | 344.5 | 1.17× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 266.0 | 226.5 | 1.17× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 5,863.6 | 4,990.9 | 1.17× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 216,204.7 | 184,016.7 | 1.17× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 34,233.3 | 29,133.3 | 1.18× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 420,253.1 | 357,278.4 | 1.18× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,260.0 | 10,420.0 | 1.18× faster |
| pow | 1,024 elements | 6,391.5 | 5,423.8 | 1.18× faster |
| power | 1,024 elements | 6,374.7 | 5,409.4 | 1.18× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 2,643.5 | 2,242.8 | 1.18× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 5,900.0 | 5,000.0 | 1.18× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 7,862.5 | 6,662.5 | 1.18× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 11,013.5 | 9,325.5 | 1.18× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 41,866.7 | 35,433.3 | 1.18× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 97.0 | 82.0 | 1.18× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,501.0 | 2,114.0 | 1.18× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 4,500.0 | 3,800.0 | 1.18× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 4,066.7 | 3,433.3 | 1.18× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 7,775.0 | 6,562.5 | 1.18× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 7,912.5 | 6,675.0 | 1.19× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 11,761.2 | 9,917.7 | 1.19× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,912.5 | 4,142.3 | 1.19× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 87,900.0 | 74,066.7 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 159.2 | 134.1 | 1.19× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 406.5 | 342.5 | 1.19× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 8,162.5 | 6,875.0 | 1.19× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| Arguments: bincount minlength | 512 elements | 690.0 | 580.0 | 1.19× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 34,000.0 | 28,566.7 | 1.19× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 8,200.0 | 6,887.5 | 1.19× faster |
| linalg.det | 32 × 32 | 5,101.3 | 4,283.5 | 1.19× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 3,352.4 | 2,814.3 | 1.19× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 3,323.8 | 2,785.7 | 1.19× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 43,440.0 | 36,400.0 | 1.19× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 11,720.0 | 9,820.0 | 1.19× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 33,900.0 | 28,400.0 | 1.19× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,606.0 | 1,344.0 | 1.19× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 8,275.0 | 6,925.0 | 1.19× faster |
| Arguments: array copy | 8 × 3, float64 | 68.2 | 57.0 | 1.20× faster |
| bincount | 1,024 elements | 1,071.2 | 894.3 | 1.20× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,788.7 | 8,164.5 | 1.20× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 49,166.7 | 41,000.0 | 1.20× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 403.0 | 336.0 | 1.20× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 403.0 | 336.0 | 1.20× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 406.0 | 338.5 | 1.20× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 7,137.5 | 5,950.0 | 1.20× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 3,319.0 | 2,766.7 | 1.20× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 1,586.0 | 1,322.0 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 100.0 | 1.20× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 7,937.5 | 6,612.5 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 93.5 | 77.8 | 1.20× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 3,638.7 | 3,025.7 | 1.20× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,002.0 | 7,485.0 | 1.20× faster |
| Array method: reshape | 1,024 elements | 112.5 | 93.5 | 1.20× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 11,760.0 | 9,760.0 | 1.20× faster |
| unique | 1,024 elements | 6,699.3 | 5,556.6 | 1.21× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 12,411.5 | 10,293.0 | 1.21× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 215,333.3 | 178,466.7 | 1.21× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 7,225.0 | 5,987.5 | 1.21× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 6,264.0 | 5,190.5 | 1.21× faster |
| Contour: isfinite all | 10,000 elements | 1,575.0 | 1,305.0 | 1.21× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 3,333.3 | 2,761.9 | 1.21× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,610.0 | 1,334.0 | 1.21× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 11,860.0 | 9,820.0 | 1.21× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 49,566.7 | 41,033.3 | 1.21× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,610.0 | 1,332.0 | 1.21× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 7,125.0 | 5,887.5 | 1.21× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 12,155.0 | 10,035.0 | 1.21× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 3,682.7 | 3,038.3 | 1.21× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 15,620.0 | 12,880.0 | 1.21× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,786.0 | 6,417.0 | 1.21× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,010.5 | 1,655.0 | 1.21× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,874.5 | 7,304.5 | 1.21× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,630.0 | 6,274.0 | 1.22× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 280.0 | 230.0 | 1.22× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 7,137.5 | 5,862.5 | 1.22× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,699.5 | 5,502.5 | 1.22× faster |
| log2 | 1,024 elements | 3,452.7 | 2,835.5 | 1.22× faster |
| Array method: transpose | 3 elements | 143.3 | 117.5 | 1.22× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 7,300.0 | 5,987.5 | 1.22× faster |
| Contour: bound column add | 1,000 × 2, float64 | 414.0 | 339.5 | 1.22× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 402.0 | 329.5 | 1.22× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 3,827.3 | 3,136.4 | 1.22× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 53,533.3 | 43,866.7 | 1.22× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 962,960.0 | 788,960.0 | 1.22× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 8,012.5 | 6,562.5 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| log | 1,024 elements | 3,276.3 | 2,680.3 | 1.22× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 6,236.7 | 5,099.8 | 1.22× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 6,322.0 | 5,167.0 | 1.22× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 6,308.2 | 5,153.8 | 1.22× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 5,972.7 | 4,872.7 | 1.23× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,460.0 | 10,160.0 | 1.23× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 3,660.0 | 2,983.8 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 7,500.0 | 1.23× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 8,163.6 | 6,654.5 | 1.23× faster |
| Contour: minimum identical | 2,048 elements | 479.4 | 390.7 | 1.23× faster |
| Arguments: interp boundaries | 512 elements | 1,575.0 | 1,280.0 | 1.23× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 7,162.5 | 5,812.5 | 1.23× faster |
| ravel multi index | 3 elements | 535.2 | 433.5 | 1.23× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 331.3 | 268.2 | 1.23× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,184.2 | 5,005.0 | 1.24× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 3,854.5 | 3,118.2 | 1.24× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 5,936.4 | 4,800.0 | 1.24× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 336.5 | 272.0 | 1.24× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,900.0 | 8,000.0 | 1.24× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 13,366.7 | 10,800.0 | 1.24× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,200.7 | 5,009.8 | 1.24× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 3,746.2 | 3,025.8 | 1.24× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 13,333.3 | 10,766.7 | 1.24× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,229.5 | 5,027.5 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,391.3 | 1,120.7 | 1.24× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 49,700.0 | 40,000.0 | 1.24× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 5,527.3 | 4,445.5 | 1.24× faster |
| Arguments: identity dtype | 512 × 512, int64 | 19,240.0 | 15,470.0 | 1.24× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,275.5 | 5,045.2 | 1.24× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 5,527.3 | 4,436.4 | 1.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,100.0 | 8,100.0 | 1.25× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,171.1 | 2,539.5 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,200.0 | 1.25× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 200.0 | 160.0 | 1.25× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 54,133.3 | 43,300.0 | 1.25× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 5,927.3 | 4,736.4 | 1.25× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 11,618.4 | 9,280.9 | 1.25× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 41,400.0 | 33,066.7 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,400.0 | 7,500.0 | 1.25× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 395.5 | 315.5 | 1.25× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 405.0 | 323.0 | 1.25× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 6,272.7 | 5,000.0 | 1.25× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 5,945.5 | 4,736.4 | 1.26× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 40,666.7 | 32,366.7 | 1.26× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,203.1 | 2,547.3 | 1.26× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 6,254.5 | 4,972.7 | 1.26× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 6,063.6 | 4,818.2 | 1.26× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 344.0 | 273.2 | 1.26× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 8,062.5 | 6,400.0 | 1.26× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,693.5 | 5,312.5 | 1.26× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 5,545.5 | 4,400.0 | 1.26× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,284.2 | 4,191.8 | 1.26× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 362.5 | 287.5 | 1.26× faster |
| squared length | 16,384 values, packed bool | 644.5 | 510.7 | 1.26× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 89,600.0 | 71,000.0 | 1.26× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,218.2 | 4,918.2 | 1.26× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 338.8 | 267.8 | 1.27× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 156.0 | 123.3 | 1.27× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 8,325.0 | 6,575.0 | 1.27× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 92,866.7 | 73,300.0 | 1.27× faster |
| Arguments: tobytes order | 8 × 3, float64 | 200.5 | 158.3 | 1.27× faster |
| Contour: column slice add | 1,000 × 2, float64 | 604.5 | 477.0 | 1.27× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 52,266.7 | 41,233.3 | 1.27× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,246.0 | 982.0 | 1.27× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,254.5 | 4,927.3 | 1.27× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,244.0 | 980.0 | 1.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,022.3 | 805.0 | 1.27× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 409.0 | 322.0 | 1.27× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 10,306.6 | 8,113.3 | 1.27× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 340.5 | 268.0 | 1.27× faster |
| Arguments: asarray copy | 8 × 3, float64 | 76.0 | 59.8 | 1.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,031.2 | 810.5 | 1.27× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,921.3 | 2,295.7 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,155.5 | 908.0 | 1.27× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 10,684.9 | 8,366.7 | 1.28× faster |
| count nonzero | 16,384 values, packed bool | 647.3 | 506.8 | 1.28× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 684.2 | 534.5 | 1.28× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 1,940.0 | 1,515.0 | 1.28× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,244.0 | 970.0 | 1.28× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 13,129.3 | 10,236.2 | 1.28× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 3,562.5 | 2,775.0 | 1.28× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 700.0 | 1.29× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,400.0 | 1.29× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 9,971.4 | 7,746.1 | 1.29× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 191,831.0 | 148,914.5 | 1.29× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 5,727.3 | 4,445.5 | 1.29× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 39,033.3 | 30,266.7 | 1.29× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 2,998.0 | 2,323.8 | 1.29× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 54,800.0 | 42,433.3 | 1.29× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 403.0 | 312.0 | 1.29× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 42,366.7 | 32,800.0 | 1.29× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,154.0 | 892.0 | 1.29× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,629.7 | 2,805.0 | 1.29× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 358.5 | 276.5 | 1.30× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 16,900.0 | 13,033.3 | 1.30× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 6,263.6 | 4,827.3 | 1.30× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 92,866.7 | 71,500.0 | 1.30× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 8,300.0 | 6,387.5 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 1,000.0 | 1.30× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 404.0 | 310.5 | 1.30× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,120,780.2 | 861,280.0 | 1.30× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 45,520.3 | 34,857.3 | 1.31× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,646.0 | 2,791.0 | 1.31× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,163.6 | 4,718.2 | 1.31× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 405.0 | 310.0 | 1.31× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,612.5 | 2,764.3 | 1.31× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,314.0 | 6,356.0 | 1.31× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,339.3 | 1,021.5 | 1.31× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,164.0 | 886.0 | 1.31× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 105,108.0 | 79,850.0 | 1.32× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 39,966.7 | 30,333.3 | 1.32× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 19,900.0 | 15,100.0 | 1.32× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,429.7 | 2,601.2 | 1.32× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 3,470.8 | 2,629.2 | 1.32× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,155.5 | 6,176.0 | 1.32× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 219,733.3 | 166,166.7 | 1.32× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 27,033.3 | 20,433.3 | 1.32× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 402.5 | 304.0 | 1.32× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 3,625.0 | 2,737.5 | 1.32× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 391.5 | 295.5 | 1.32× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,001.0 | 755.5 | 1.32× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,247.6 | 1,695.2 | 1.33× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 137.2 | 103.5 | 1.33× faster |
| Array method: ravel | 3 elements | 72.1 | 54.4 | 1.33× faster |
| Array method: ravel | 1,024 elements | 71.5 | 53.9 | 1.33× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,436.4 | 4,836.4 | 1.33× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,548.5 | 2,664.0 | 1.33× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 3,900.0 | 2,927.3 | 1.33× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 5,681.8 | 4,263.6 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| in-place true divide | 1,024 elements | 1,200.0 | 900.0 | 1.33× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 280.0 | 210.0 | 1.33× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,645.5 | 4,227.3 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 74.5 | 55.7 | 1.34× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 621.5 | 464.8 | 1.34× faster |
| isclose | 128 × 128, strided int64, broadcast column | 42,795.0 | 31,975.2 | 1.34× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,046.5 | 2,273.4 | 1.34× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,114,440.2 | 831,180.0 | 1.34× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 933,866.7 | 696,000.0 | 1.34× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 3,881.8 | 2,890.9 | 1.34× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,600.0 | 6,400.0 | 1.34× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 214,429.5 | 159,568.8 | 1.34× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,582.2 | 7,104.5 | 1.35× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 3,625.0 | 2,687.5 | 1.35× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 20,233.3 | 15,000.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 3,500.3 | 2,591.0 | 1.35× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,225.0 | 5,340.5 | 1.35× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 8,318.2 | 6,145.5 | 1.35× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 8,900.0 | 6,575.0 | 1.35× faster |
| Array method: transpose | 1,024 elements | 135.5 | 100.0 | 1.36× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 10,387.9 | 7,648.0 | 1.36× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,709.1 | 4,200.0 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,700.0 | 6,400.0 | 1.36× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 389,240.0 | 285,860.0 | 1.36× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 10,761.7 | 7,902.3 | 1.36× faster |
| Output reuse: take **Below 2.0×** | 512 × 3, float64 | 1,662.7 | 1,220.5 | 1.36× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,100.0 | 1.36× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,148,080.0 | 841,120.0 | 1.36× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 320.3 | 234.5 | 1.37× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 8,025.0 | 5,875.0 | 1.37× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,340.0 | 980.0 | 1.37× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 27,033.3 | 19,766.7 | 1.37× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 391,340.0 | 286,100.0 | 1.37× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,178.0 | 5,242.5 | 1.37× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 10,353.9 | 7,555.1 | 1.37× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 4,850.0 | 3,537.5 | 1.37× faster |
| Array method: reshape | 3 elements | 111.3 | 81.2 | 1.37× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 266,960.0 | 194,580.0 | 1.37× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 6,336.4 | 4,618.2 | 1.37× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 3,775.0 | 2,750.0 | 1.37× faster |
| float64 | scalar 1,024 | 83.8 | 61.0 | 1.37× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 148.0 | 107.7 | 1.37× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.37× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 223,700.0 | 162,366.7 | 1.38× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 11,476.6 | 8,324.0 | 1.38× faster |
| integer operator.multiply | 1,024 elements, int64 | 541.2 | 391.1 | 1.38× faster |
| float64 | scalar 3 | 73.0 | 52.5 | 1.39× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 308.5 | 221.7 | 1.39× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 960.0 | 690.0 | 1.39× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 212,766.7 | 152,900.0 | 1.39× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,472.7 | 5,363.6 | 1.39× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 6,432.0 | 4,615.5 | 1.39× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 51,433.3 | 36,866.7 | 1.40× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 13,720.0 | 9,820.0 | 1.40× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 30,366.7 | 21,733.3 | 1.40× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 19,866.7 | 14,200.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 5,785.7 | 4,128.6 | 1.40× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 6,200.0 | 4,414.3 | 1.40× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 6,045.5 | 4,300.0 | 1.41× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,107,580.2 | 787,580.0 | 1.41× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 403.0 | 286.5 | 1.41× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 690.0 | 490.0 | 1.41× faster |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 13,246.2 | 9,401.8 | 1.41× faster |
| Arguments: astype dtype | 512 × 3, float64 | 480.0 | 340.0 | 1.41× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,327.3 | 5,181.8 | 1.41× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 20,133.3 | 14,233.3 | 1.41× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 410.5 | 290.0 | 1.42× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 14,505.5 | 10,242.3 | 1.42× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,000.0 | 4,236.4 | 1.42× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,465.7 | 3,153.0 | 1.42× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 3,966.7 | 2,800.0 | 1.42× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 401.0 | 283.0 | 1.42× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 690.0 | 485.8 | 1.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,900.0 | 1.42× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 939,966.7 | 661,066.7 | 1.42× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 280.5 | 197.0 | 1.42× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 30,333.3 | 21,300.0 | 1.42× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 40,766.7 | 28,600.0 | 1.43× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 292.7 | 205.3 | 1.43× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,354.5 | 5,854.5 | 1.43× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 8,681.8 | 6,081.8 | 1.43× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 557.3 | 390.2 | 1.43× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 700.0 | 1.43× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 27,000.0 | 18,900.0 | 1.43× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 286.7 | 200.5 | 1.43× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 27,033.3 | 18,900.0 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 16,933.3 | 11,833.3 | 1.43× faster |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 13,566.5 | 9,474.2 | 1.43× faster |
| hypot | 1,024 elements | 3,780.4 | 2,639.2 | 1.43× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 13,172.7 | 9,190.9 | 1.43× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 411.5 | 287.0 | 1.43× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 235,660.0 | 164,220.0 | 1.44× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,066.7 | 2,833.3 | 1.44× faster |
| Arguments: ones dtype | 512 × 3, int64 | 790.0 | 550.0 | 1.44× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 30,300.0 | 21,066.7 | 1.44× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,179.5 | 3,599.5 | 1.44× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 30,333.3 | 21,066.7 | 1.44× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 3,458.3 | 2,395.8 | 1.44× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 900.0 | 1.44× faster |
| minimum | 1,024 elements | 385.4 | 266.8 | 1.44× faster |
| maximum | 1,024 elements | 384.3 | 265.5 | 1.45× faster |
| sqrt | 1,024 elements | 480.3 | 331.6 | 1.45× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 6,563.6 | 4,527.3 | 1.45× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 2,279.2 | 1,570.8 | 1.45× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,190.3 | 3,576.3 | 1.45× faster |
| exp | 1,024 elements | 3,089.8 | 2,125.5 | 1.45× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 2,909.1 | 2,000.0 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,529.7 | 1,051.6 | 1.45× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 250.0 | 171.7 | 1.46× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,536.4 | 5,854.5 | 1.46× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 18,866.7 | 12,900.0 | 1.46× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 51,266.7 | 35,033.3 | 1.46× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,136.4 | 4,190.9 | 1.46× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,103,160.0 | 753,060.0 | 1.46× faster |
| Arguments: ravel multi index modes | 8 elements | 521.0 | 355.0 | 1.47× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 408.0 | 278.0 | 1.47× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 3,487.5 | 2,375.0 | 1.47× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 3,554.2 | 2,416.7 | 1.47× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 49,333.3 | 33,466.7 | 1.47× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,089,160.0 | 738,860.0 | 1.47× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 2,325.0 | 1,575.0 | 1.48× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 19,666.7 | 13,300.0 | 1.48× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 3,583.3 | 2,420.8 | 1.48× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,664.8 | 34,879.3 | 1.48× faster |
| integer negative | 1,024 elements, int64 | 312.7 | 211.1 | 1.48× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 2,909.1 | 1,963.6 | 1.48× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,690.9 | 5,863.6 | 1.48× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 20,166.7 | 13,600.0 | 1.48× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 18,066.7 | 12,166.7 | 1.48× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 550.0 | 370.0 | 1.49× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 2,316.7 | 1,558.3 | 1.49× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 312.3 | 210.0 | 1.49× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 17,400.0 | 11,700.0 | 1.49× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 3,633.3 | 2,437.5 | 1.49× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,608.6 | 1,750.0 | 1.49× faster |
| Contour: isfinite all | 4,096 elements | 891.7 | 597.9 | 1.49× faster |
| where | 1,024 elements | 903.6 | 605.1 | 1.49× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,304.8 | 1,542.9 | 1.49× faster |
| ceil | 1,024 elements | 355.5 | 237.9 | 1.49× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 405.7 | 271.3 | 1.50× faster |
| where(condition): 1d | 8 elements | 240.0 | 160.0 | 1.50× faster |
| Arguments: tobytes order | 512 × 3, float64 | 660.0 | 440.0 | 1.50× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 258.7 | 172.5 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,050.0 | 700.0 | 1.50× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 733.5 | 489.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| in-place add | 3 elements | 900.0 | 600.0 | 1.50× faster |
| in-place mod | 3 elements | 900.0 | 600.0 | 1.50× faster |
| in-place bitwise and | 3 elements | 900.0 | 600.0 | 1.50× faster |
| integer multiply | 1,024 elements, int64 | 509.0 | 339.1 | 1.50× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 6,668.5 | 4,434.0 | 1.50× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 55,840.0 | 37,060.0 | 1.51× faster |
| zeros | 1,024 elements | 159.9 | 106.0 | 1.51× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 3,670.8 | 2,433.3 | 1.51× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 3,675.0 | 2,433.3 | 1.51× faster |
| Array method: astype | 1,024 elements | 368.2 | 243.6 | 1.51× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 2,366.7 | 1,562.5 | 1.51× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 248,600.0 | 164,000.0 | 1.52× faster |
| square | 1,024 elements | 345.3 | 227.8 | 1.52× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 18,700.0 | 12,333.3 | 1.52× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,140.0 | 750.0 | 1.52× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 60,400.0 | 39,700.0 | 1.52× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 927.7 | 609.5 | 1.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,537.9 | 1,009.8 | 1.52× faster |
| floor | 1,024 elements | 329.8 | 216.4 | 1.52× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 736.5 | 483.0 | 1.52× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 55,066.7 | 36,100.0 | 1.53× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 3,700.0 | 2,420.8 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,685.9 | 1,102.7 | 1.53× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 50,933.3 | 33,300.0 | 1.53× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 321.8 | 210.2 | 1.53× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 19,900.0 | 13,000.0 | 1.53× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 51,333.3 | 33,533.3 | 1.53× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 1,240.0 | 810.0 | 1.53× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,172.7 | 8,600.0 | 1.53× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 746.0 | 487.0 | 1.53× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 480.7 | 313.7 | 1.53× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 758.5 | 494.5 | 1.53× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 17,500.0 | 11,400.0 | 1.54× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 10,857.1 | 7,071.4 | 1.54× faster |
| negative | 1,024 elements | 330.8 | 215.4 | 1.54× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 6,972.7 | 4,536.4 | 1.54× faster |
| mean: empty rows | 10,000 elements | 5,959.3 | 3,876.3 | 1.54× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 2,015.0 | 1,310.0 | 1.54× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 376.0 | 244.0 | 1.54× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 246.2 | 159.8 | 1.54× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 32,733.3 | 21,233.3 | 1.54× faster |
| Arguments: empty dtype | 8 × 3, int64 | 157.3 | 102.0 | 1.54× faster |
| isfinite | 1,024 elements | 307.7 | 199.5 | 1.54× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 722.0 | 468.0 | 1.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,619.9 | 1,696.1 | 1.54× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 355.5 | 230.0 | 1.55× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 13,745.5 | 8,890.9 | 1.55× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 20,595.0 | 13,300.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 53,866.7 | 34,733.3 | 1.55× faster |
| sqrt out **Below 2.0×** | 512 elements | 380.0 | 245.0 | 1.55× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 332.0 | 214.0 | 1.55× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 4,588.2 | 2,957.2 | 1.55× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 326.0 | 210.0 | 1.55× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 19,560.0 | 12,600.0 | 1.55× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 59,933.3 | 38,533.3 | 1.56× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,445.5 | 4,781.8 | 1.56× faster |
| isclose | 128 × 128, strided float64, broadcast column | 41,666.2 | 26,732.5 | 1.56× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 16,800.0 | 10,766.7 | 1.56× faster |
| abs | 1,024 elements | 333.7 | 213.8 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 6,050.0 | 3,875.0 | 1.56× faster |
| sin out **Below 2.0×** | 8 elements | 250.0 | 160.0 | 1.56× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,850.5 | 13,340.5 | 1.56× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 27,233.3 | 17,400.0 | 1.57× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 9,163.6 | 5,854.5 | 1.57× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,472.7 | 4,772.7 | 1.57× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 27,466.7 | 17,533.3 | 1.57× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 106,840.0 | 68,142.0 | 1.57× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 60,433.3 | 38,533.3 | 1.57× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 28,133.3 | 17,933.3 | 1.57× faster |
| Arguments: full like dtype | 512 × 3, int64 | 910.0 | 580.0 | 1.57× faster |
| absolute | 1,024 elements | 336.0 | 214.0 | 1.57× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 55,766.7 | 35,500.0 | 1.57× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 3,925.2 | 2,498.2 | 1.57× faster |
| in-place add | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place subtract | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 242.5 | 154.3 | 1.57× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 422.3 | 268.2 | 1.57× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 9,795.0 | 6,220.0 | 1.57× faster |
| trunc | 1,024 elements | 352.7 | 224.0 | 1.57× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 228.0 | 144.8 | 1.58× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,127.3 | 5,790.9 | 1.58× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 242.7 | 154.0 | 1.58× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 3,787.5 | 2,400.0 | 1.58× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 54,466.7 | 34,500.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,900.0 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 337.5 | 213.8 | 1.58× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 32,733.3 | 20,700.0 | 1.58× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 27,600.0 | 17,400.0 | 1.59× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 27,833.3 | 17,533.3 | 1.59× faster |
| rint | 1,024 elements | 355.3 | 223.8 | 1.59× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 3,400.0 | 1.59× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 378.0 | 238.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 11,028.6 | 6,942.9 | 1.59× faster |
| nvarray | 1,024 elements | 160.1 | 100.8 | 1.59× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 55,200.0 | 34,733.3 | 1.59× faster |
| prod | 1,024 elements | 1,724.5 | 1,085.0 | 1.59× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 764.0 | 479.5 | 1.59× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 16,733.3 | 10,500.0 | 1.59× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 16,633.3 | 10,433.3 | 1.59× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 61,700.0 | 38,700.0 | 1.59× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 289.1 | 181.2 | 1.59× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 239.8 | 150.3 | 1.60× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 830.0 | 520.0 | 1.60× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 769.5 | 482.0 | 1.60× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 167,090.5 | 104,659.5 | 1.60× faster |
| allclose | 128 × 128, strided float64, broadcast column | 42,786.0 | 26,799.5 | 1.60× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,342.9 | 1,466.7 | 1.60× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 326.0 | 204.0 | 1.60× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 12,066.7 | 7,550.0 | 1.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 9,670.0 | 6,050.0 | 1.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,200.0 | 750.0 | 1.60× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 1,087,600.0 | 679,000.0 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,700.4 | 1,060.9 | 1.60× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 1,700.0 | 1,060.0 | 1.60× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 2,247.6 | 1,400.0 | 1.61× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 598.8 | 372.7 | 1.61× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 168,926.5 | 105,041.0 | 1.61× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 9,750.0 | 6,050.0 | 1.61× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 16,600.0 | 10,300.0 | 1.61× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 169,177.7 | 104,851.2 | 1.61× faster |
| iterable | 1,024 elements | 86.8 | 53.8 | 1.61× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 880.0 | 545.0 | 1.61× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 365.0 | 226.0 | 1.62× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 168,350.7 | 104,095.7 | 1.62× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 50,666.7 | 31,266.7 | 1.62× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 43,766.7 | 27,000.0 | 1.62× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 28,533.3 | 17,600.0 | 1.62× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 12,083.3 | 7,450.0 | 1.62× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 82,133.3 | 50,600.0 | 1.62× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 84,366.7 | 51,966.7 | 1.62× faster |
| in-place multiply | 1,024 elements | 1,300.0 | 800.0 | 1.62× faster |
| where(condition): 2d | 8 × 2 | 390.0 | 240.0 | 1.62× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 800.0 | 1.63× faster |
| searchsorted | 1,024 elements | 7,735.2 | 4,756.5 | 1.63× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,725.0 | 1,060.0 | 1.63× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 6,990.9 | 4,290.9 | 1.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 1,500.0 | 1.63× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 4,900.0 | 3,000.0 | 1.63× faster |
| Output reuse: argmin **Below 2.0×** | 512 × 3, float64 | 1,835.3 | 1,123.5 | 1.63× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 330.0 | 202.0 | 1.63× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 3,166.7 | 1,937.5 | 1.63× faster |
| in-place multiply | 3 elements | 900.0 | 550.0 | 1.64× faster |
| in-place true divide | 3 elements | 900.0 | 550.0 | 1.64× faster |
| in-place bitwise xor | 3 elements | 900.0 | 550.0 | 1.64× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 3,200.0 | 1,954.2 | 1.64× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 377.5 | 230.5 | 1.64× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 19,400.0 | 11,833.3 | 1.64× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 410.0 | 250.0 | 1.64× faster |
| Arguments: empty dtype | 512 × 3, int64 | 230.0 | 140.0 | 1.64× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 16,766.7 | 10,200.0 | 1.64× faster |
| integer minimum | 1,024 elements, int64 | 373.5 | 226.9 | 1.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 29,333.3 | 17,800.0 | 1.65× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 3,250.0 | 1,970.8 | 1.65× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 347.8 | 210.7 | 1.65× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 3,183.3 | 1,929.2 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,559.4 | 944.9 | 1.65× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 261,760.0 | 158,240.0 | 1.65× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 775.0 | 468.5 | 1.65× faster |
| unravel index | 1,024 elements | 1,703.0 | 1,029.0 | 1.66× faster |
| subtract | 1,024 elements | 379.8 | 229.4 | 1.66× faster |
| full | 1,024 elements | 598.8 | 361.3 | 1.66× faster |
| Arguments: full dtype | 512 × 3, int64 | 930.0 | 560.0 | 1.66× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 27,866.7 | 16,766.7 | 1.66× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 3,179.2 | 1,912.5 | 1.66× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 16,633.3 | 10,000.0 | 1.66× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 52,800.0 | 31,733.3 | 1.66× faster |
| integer operator.negative | 1,024 elements, int64 | 342.6 | 205.9 | 1.66× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 7,185.7 | 4,314.3 | 1.67× faster |
| add | 1,024 elements | 382.1 | 229.3 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 2,955.8 | 1,772.0 | 1.67× faster |
| multiply | 1,024 elements | 383.3 | 229.3 | 1.67× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 16,800.0 | 10,033.3 | 1.67× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,609.1 | 8,127.3 | 1.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,850.0 | 1.68× faster |
| Arguments: transpose axes | 512 × 3, float64 | 285.0 | 170.0 | 1.68× faster |
| signbit | 1,024 elements | 320.8 | 191.3 | 1.68× faster |
| arange: bool | 1 elements | 166.2 | 99.0 | 1.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 639.0 | 380.3 | 1.68× faster |
| Output reuse: sign **Below 2.0×** | 512 × 3, float64 | 760.3 | 451.3 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,794.1 | 1,064.1 | 1.69× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 334.0 | 198.0 | 1.69× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 11,983.3 | 7,100.0 | 1.69× faster |
| Column-major output: add | 16 × 8, int64, transposed | 306.8 | 181.5 | 1.69× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,375.0 | 1,995.3 | 1.69× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 11,983.3 | 7,083.3 | 1.69× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 471.7 | 278.5 | 1.69× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 602.3 | 355.5 | 1.69× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,225.0 | 1,310.0 | 1.70× faster |
| right shift | 1,024 elements | 459.5 | 270.6 | 1.70× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 18,222.0 | 10,727.2 | 1.70× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 621.1 | 365.6 | 1.70× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 474.5 | 279.3 | 1.70× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,671.1 | 982.8 | 1.70× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 376.5 | 221.0 | 1.70× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 5,137.5 | 3,012.5 | 1.71× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,900.0 | 1,700.0 | 1.71× faster |
| iterable | 3 elements | 78.5 | 46.0 | 1.71× faster |
| integer operator.equal | 1,024 elements, int64 | 352.4 | 206.3 | 1.71× faster |
| Array method: astype | 3 elements | 173.0 | 101.2 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,204.8 | 2,457.1 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 379.3 | 221.2 | 1.71× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,723.0 | 1,003.9 | 1.72× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 479.0 | 279.0 | 1.72× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 169,222.2 | 98,494.7 | 1.72× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 624.6 | 363.3 | 1.72× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 373.5 | 217.0 | 1.72× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 374.5 | 217.5 | 1.72× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 168,812.2 | 97,864.2 | 1.72× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 5,175.0 | 3,000.0 | 1.73× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 3,220.8 | 1,866.7 | 1.73× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,019.0 | 2,328.6 | 1.73× faster |
| integer greater | 1,024 elements, int64 | 337.5 | 195.5 | 1.73× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 3,412.5 | 1,975.0 | 1.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 346.5 | 200.5 | 1.73× faster |
| Output reuse: round **Below 2.0×** | 512 × 3, float64 | 616.3 | 356.2 | 1.73× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 6,654.5 | 3,845.5 | 1.73× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 819,540.0 | 473,440.0 | 1.73× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 10,885.7 | 6,285.7 | 1.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 399.0 | 230.3 | 1.73× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 685.0 | 395.3 | 1.73× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 10,771.4 | 6,214.3 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,498.8 | 864.5 | 1.73× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 378.0 | 218.0 | 1.73× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 7,175.0 | 4,137.5 | 1.73× faster |
| empty | 1,024 elements | 120.0 | 69.2 | 1.73× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 17,066.7 | 9,833.3 | 1.74× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,015.7 | 584.7 | 1.74× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 7,187.5 | 4,137.5 | 1.74× faster |
| nvarray | 3 elements | 98.0 | 56.4 | 1.74× faster |
| integer subtract | 1,024 elements, int64 | 395.2 | 227.4 | 1.74× faster |
| Array protocol: unpickle | 1,024 int64 elements | 1,877.2 | 1,079.8 | 1.74× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 35,933.3 | 20,666.7 | 1.74× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 7,175.0 | 4,125.0 | 1.74× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 86,166.7 | 49,533.3 | 1.74× faster |
| divide | 1,024 elements | 404.0 | 232.2 | 1.74× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 7,200.0 | 4,137.5 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,379.7 | 792.6 | 1.74× faster |
| integer equal | 1,024 elements, int64 | 334.2 | 191.9 | 1.74× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 86,000.0 | 49,400.0 | 1.74× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 167,666.7 | 96,259.7 | 1.74× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 6,700.0 | 3,845.5 | 1.74× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 7,187.5 | 4,125.0 | 1.74× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 7,187.5 | 4,125.0 | 1.74× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 7,187.5 | 4,125.0 | 1.74× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 7,187.5 | 4,125.0 | 1.74× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 388,560.0 | 222,900.2 | 1.74× faster |
| integer greater equal | 1,024 elements, int64 | 338.0 | 193.9 | 1.74× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 8,500.0 | 4,875.0 | 1.74× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 381.0 | 218.5 | 1.74× faster |
| integer less equal | 1,024 elements, int64 | 336.7 | 193.1 | 1.74× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 27,266.7 | 15,600.0 | 1.75× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 7,650.0 | 4,375.0 | 1.75× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,113.8 | 636.9 | 1.75× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,296.5 | 1,884.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| Array method: copy | 1,024 elements | 268.5 | 153.4 | 1.75× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 7,600.0 | 4,337.5 | 1.75× faster |
| equal | 1,024 elements | 337.8 | 192.7 | 1.75× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 9,000.0 | 5,133.3 | 1.75× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 88,366.7 | 50,366.7 | 1.75× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 6,842.9 | 3,900.0 | 1.75× faster |
| integer abs | 1,024 elements, int64 | 378.2 | 215.5 | 1.76× faster |
| isinf | 1,024 elements | 314.5 | 179.0 | 1.76× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 338.8 | 192.7 | 1.76× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 352.5 | 200.5 | 1.76× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 241.8 | 137.5 | 1.76× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 345.5 | 196.5 | 1.76× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 169,129.7 | 96,168.5 | 1.76× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 346.5 | 197.0 | 1.76× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 332.0 | 188.7 | 1.76× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 292.0 | 166.0 | 1.76× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 338.0 | 192.0 | 1.76× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 86,266.7 | 49,000.0 | 1.76× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 169,235.0 | 96,111.0 | 1.76× faster |
| integer absolute | 1,024 elements, int64 | 378.5 | 214.9 | 1.76× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 370.0 | 210.0 | 1.76× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,385.8 | 1,921.0 | 1.76× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 170,060.2 | 96,469.5 | 1.76× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 170,092.7 | 96,486.7 | 1.76× faster |
| less | 1,024 elements | 344.1 | 195.2 | 1.76× faster |
| Array method: flatten | 1,024 elements | 273.1 | 154.9 | 1.76× faster |
| integer add | 1,024 elements, int64 | 395.5 | 224.3 | 1.76× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 346.5 | 196.5 | 1.76× faster |
| operator.right shift | 1,024 elements | 503.5 | 285.5 | 1.76× faster |
| less equal | 1,024 elements | 344.8 | 195.5 | 1.76× faster |
| true divide | 1,024 elements | 405.5 | 229.8 | 1.76× faster |
| expm1 | 3 elements | 198.5 | 112.5 | 1.76× faster |
| arange: bool | 2 elements | 174.0 | 98.5 | 1.77× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 278.8 | 157.8 | 1.77× faster |
| log1p | 3 elements | 209.5 | 118.5 | 1.77× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,050.0 | 3,987.5 | 1.77× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 10,742.9 | 6,071.4 | 1.77× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 8,966.7 | 5,066.7 | 1.77× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 155,878.0 | 88,064.0 | 1.77× faster |
| greater | 1,024 elements | 342.8 | 193.6 | 1.77× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 6,957.1 | 3,928.6 | 1.77× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 3,808.3 | 2,150.0 | 1.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 632.0 | 356.7 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,355.9 | 765.2 | 1.77× faster |
| Arguments: ravel multi index modes | 512 elements | 1,950.0 | 1,100.0 | 1.77× faster |
| greater equal | 1,024 elements | 344.4 | 194.3 | 1.77× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,204.8 | 2,371.4 | 1.77× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 344.0 | 194.0 | 1.77× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 8,512.5 | 4,800.0 | 1.77× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 398.5 | 224.5 | 1.78× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 7,700.0 | 4,337.5 | 1.78× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 160.9 | 90.6 | 1.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 450.3 | 253.5 | 1.78× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 8,071.4 | 4,542.9 | 1.78× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 191.3 | 107.6 | 1.78× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 84,233.3 | 47,366.7 | 1.78× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 349.5 | 196.5 | 1.78× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 83,600.0 | 47,000.0 | 1.78× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 19,566.7 | 11,000.0 | 1.78× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 331.8 | 186.5 | 1.78× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 169,639.5 | 95,322.7 | 1.78× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 374.0 | 210.0 | 1.78× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 125,266.7 | 70,266.7 | 1.78× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,560.0 | 1,435.0 | 1.78× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 6,112.5 | 3,425.0 | 1.78× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 168,894.7 | 94,587.7 | 1.79× faster |
| integer positive | 1,024 elements, int64 | 372.5 | 208.5 | 1.79× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 10,900.0 | 6,100.0 | 1.79× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 5,900.0 | 3,300.0 | 1.79× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 380.0 | 212.5 | 1.79× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 169,304.7 | 94,628.5 | 1.79× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 376.0 | 210.0 | 1.79× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 166,940.0 | 93,222.0 | 1.79× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 5,150.0 | 2,875.0 | 1.79× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 250.5 | 139.8 | 1.79× faster |
| arange: integer step float dtype | 576 elements | 455.7 | 254.3 | 1.79× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 339.3 | 189.2 | 1.79× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 37,166.7 | 20,733.3 | 1.79× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 17,100.0 | 9,533.3 | 1.79× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 3,566.7 | 1,987.5 | 1.79× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 438.0 | 244.0 | 1.80× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 157,906.0 | 87,960.0 | 1.80× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 666,640.0 | 371,200.2 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 580.5 | 322.7 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 6,162.5 | 3,425.0 | 1.80× faster |
| in-place left shift | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place right shift | 3 elements | 900.0 | 500.0 | 1.80× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place subtract | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place floor divide | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place bitwise or | 3 elements | 900.0 | 500.0 | 1.80× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 125,400.0 | 69,633.3 | 1.80× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 16,033.3 | 8,900.0 | 1.80× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 400.0 | 222.0 | 1.80× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,871.5 | 1,592.3 | 1.80× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 128,633.3 | 71,266.7 | 1.80× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 6,250.0 | 3,462.5 | 1.81× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 7,072.5 | 3,917.3 | 1.81× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,001.0 | 1,108.2 | 1.81× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 168.0 | 93.0 | 1.81× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 16,050.0 | 8,883.3 | 1.81× faster |
| left shift | 1,024 elements | 461.8 | 255.6 | 1.81× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 148,333.7 | 82,079.2 | 1.81× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 335.3 | 185.5 | 1.81× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 460.0 | 254.5 | 1.81× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 443.8 | 245.5 | 1.81× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 149,603.7 | 82,681.5 | 1.81× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 347.5 | 192.0 | 1.81× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 6,957.1 | 3,842.9 | 1.81× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 169,237.5 | 93,433.7 | 1.81× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 170,001.7 | 93,853.2 | 1.81× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 5,162.5 | 2,850.0 | 1.81× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 499.5 | 275.8 | 1.81× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 386.0 | 213.0 | 1.81× faster |
| Contour: same column | 10,000 × 2, float64 | 145.0 | 80.0 | 1.81× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 290.0 | 160.0 | 1.81× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 6,942.9 | 3,828.6 | 1.81× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 128,200.0 | 70,633.3 | 1.82× faster |
| integer pow | 3 elements, int64 | 194.7 | 107.2 | 1.82× faster |
| full like | 1,024 elements | 683.0 | 376.0 | 1.82× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 361.5 | 199.0 | 1.82× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 84,100.0 | 46,266.7 | 1.82× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 16,150.0 | 8,883.3 | 1.82× faster |
| sinh | 3 elements | 211.0 | 116.0 | 1.82× faster |
| integer power | 3 elements, int64 | 198.0 | 108.8 | 1.82× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 16,166.7 | 8,883.3 | 1.82× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 427.3 | 234.7 | 1.82× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 10,235.0 | 5,617.8 | 1.82× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 169.5 | 93.0 | 1.82× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 263.5 | 144.5 | 1.82× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 5,175.0 | 2,837.5 | 1.82× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 162.5 | 89.1 | 1.82× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,923.2 | 1,602.0 | 1.82× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 349.5 | 191.5 | 1.83× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 393.5 | 215.5 | 1.83× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 84,066.7 | 46,033.3 | 1.83× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 1,663.2 | 910.5 | 1.83× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 239.5 | 131.0 | 1.83× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,209.5 | 2,300.0 | 1.83× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 362.5 | 198.0 | 1.83× faster |
| integer maximum | 1,024 elements, int64 | 399.3 | 218.0 | 1.83× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 408.5 | 223.0 | 1.83× faster |
| integer operator.absolute | 1,024 elements, int64 | 385.0 | 210.1 | 1.83× faster |
| empty | 3 elements | 97.0 | 52.9 | 1.83× faster |
| sqrt out **Below 2.0×** | 8 elements | 220.0 | 120.0 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 404.2 | 220.5 | 1.83× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| ones | 1,024 elements | 631.1 | 344.1 | 1.83× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 560.5 | 305.5 | 1.83× faster |
| Arguments: empty like shape | 8 × 3, float64 | 197.3 | 107.5 | 1.83× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 378.0 | 206.0 | 1.83× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,192.6 | 1,193.8 | 1.84× faster |
| invert | 1,024 elements | 387.0 | 210.6 | 1.84× faster |
| bitwise not | 1,024 elements | 389.1 | 211.7 | 1.84× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 85,800.0 | 46,666.7 | 1.84× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 338.0 | 183.7 | 1.84× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 7,042.9 | 3,828.6 | 1.84× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 390.0 | 212.0 | 1.84× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 1,916.7 | 1,041.7 | 1.84× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,766.0 | 959.5 | 1.84× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,303.5 | 1,250.9 | 1.84× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,745.5 | 3,118.2 | 1.84× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 400.0 | 217.0 | 1.84× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 68,600.0 | 37,200.0 | 1.84× faster |
| around.decimals | 1,024 elements | 1,780.2 | 965.3 | 1.84× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 5,818.2 | 3,154.5 | 1.84× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 167.2 | 90.6 | 1.84× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 167.2 | 90.6 | 1.84× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 5,237.5 | 2,837.5 | 1.85× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 28,733.3 | 15,566.7 | 1.85× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 240.0 | 130.0 | 1.85× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 5,845.5 | 3,163.6 | 1.85× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,093.9 | 1,132.7 | 1.85× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 299.5 | 162.0 | 1.85× faster |
| bitwise invert | 1,024 elements | 390.2 | 211.0 | 1.85× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 148,381.7 | 80,181.7 | 1.85× faster |
| Array protocol: unpickle | 3 int64 elements | 1,623.6 | 877.1 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 342.8 | 185.0 | 1.85× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 347.5 | 187.5 | 1.85× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 356.0 | 192.0 | 1.85× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 148,981.2 | 80,346.0 | 1.85× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 406.2 | 219.0 | 1.86× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 1,229,700.3 | 662,333.3 | 1.86× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 376.0 | 202.5 | 1.86× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 270.3 | 145.3 | 1.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 402.7 | 216.5 | 1.86× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,173.7 | 1,168.4 | 1.86× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 368.5 | 198.0 | 1.86× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 7,157.1 | 3,842.9 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,518.4 | 815.2 | 1.86× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,790.9 | 3,109.1 | 1.86× faster |
| Column-major output: add | 16 × 8, float64, transposed | 258.0 | 138.5 | 1.86× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 382.0 | 205.0 | 1.86× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,708.0 | 1,453.0 | 1.86× faster |
| zeros | 3 elements | 98.1 | 52.6 | 1.86× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 230.3 | 123.5 | 1.86× faster |
| Arguments: bincount minlength | 8 elements | 227.0 | 121.7 | 1.86× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 410.5 | 220.0 | 1.87× faster |
| Arguments: ones like shape | 512 × 3, float64 | 840.0 | 450.0 | 1.87× faster |
| integer operator.greater equal | 1,024 elements, int64 | 348.3 | 186.5 | 1.87× faster |
| squared length | 128 values, stepped bool | 149.0 | 79.8 | 1.87× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,057.1 | 2,171.4 | 1.87× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 370.0 | 198.0 | 1.87× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 87,033.3 | 46,566.7 | 1.87× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,818.0 | 1,507.5 | 1.87× faster |
| integer operator.less equal | 1,024 elements, int64 | 385.9 | 206.4 | 1.87× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 29,800.0 | 15,933.3 | 1.87× faster |
| power | 3 elements | 219.4 | 117.3 | 1.87× faster |
| integer operator.greater | 1,024 elements, int64 | 348.5 | 186.2 | 1.87× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 113,196.0 | 60,462.0 | 1.87× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 590.2 | 315.2 | 1.87× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 297.3 | 158.7 | 1.87× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 648.0 | 346.1 | 1.87× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 370.0 | 197.5 | 1.87× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 346.0 | 184.5 | 1.88× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 416.0 | 221.5 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,520.3 | 809.4 | 1.88× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 8,525.0 | 4,537.5 | 1.88× faster |
| sign | 1,024 elements | 611.9 | 325.6 | 1.88× faster |
| not equal | 1,024 elements | 369.2 | 196.4 | 1.88× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,700.0 | 2,500.0 | 1.88× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 267.0 | 142.0 | 1.88× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 348.0 | 185.0 | 1.88× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 348.0 | 185.0 | 1.88× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 8,512.5 | 4,525.0 | 1.88× faster |
| Array protocol: iter | 1,024 int64 elements | 16,013.0 | 8,508.8 | 1.88× faster |
| frombuffer | 1,024 elements | 142.3 | 75.5 | 1.88× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 383.5 | 203.5 | 1.88× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 362.5 | 192.0 | 1.89× faster |
| bitwise or | 1,024 elements | 423.0 | 224.0 | 1.89× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 23,760.0 | 12,580.0 | 1.89× faster |
| integer operator.positive | 1,024 elements, int64 | 382.8 | 202.6 | 1.89× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 349.5 | 185.0 | 1.89× faster |
| operator.left shift | 1,024 elements | 473.2 | 250.5 | 1.89× faster |
| arange: integer step float dtype | 10,000 elements | 3,149.3 | 1,664.3 | 1.89× faster |
| size | 1,024 elements | 118.7 | 62.7 | 1.89× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 1,916.7 | 1,012.5 | 1.89× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 354.0 | 187.0 | 1.89× faster |
| pow | 3 elements | 221.8 | 117.2 | 1.89× faster |
| integer not equal | 1,024 elements, int64 | 367.2 | 193.6 | 1.90× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 406.0 | 214.0 | 1.90× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 352.0 | 185.5 | 1.90× faster |
| arange: float stop | 10,000 elements | 3,089.8 | 1,627.3 | 1.90× faster |
| log2 | 3 elements | 197.0 | 103.8 | 1.90× faster |
| integer operator.less | 1,024 elements, int64 | 354.1 | 186.4 | 1.90× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 1,647.4 | 866.7 | 1.90× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 407.0 | 214.0 | 1.90× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,026.3 | 1,590.8 | 1.90× faster |
| isfinite | 3 elements | 196.0 | 103.0 | 1.90× faster |
| integer operator.subtract | 1,024 elements, int64 | 420.3 | 220.7 | 1.90× faster |
| variable-count repeat | 512 elements, float64, contiguous | 8,000.0 | 4,200.0 | 1.90× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,000.0 | 4,200.0 | 1.90× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 215.3 | 113.0 | 1.90× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 3,863.6 | 2,027.3 | 1.91× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 3,863.6 | 2,027.3 | 1.91× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 1,656.1 | 868.4 | 1.91× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 390.0 | 204.5 | 1.91× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 567.6 | 297.3 | 1.91× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 269.3 | 141.0 | 1.91× faster |
| Array protocol: reversed | 1,024 int64 elements | 16,454.0 | 8,613.4 | 1.91× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 407.0 | 213.0 | 1.91× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 353.5 | 185.0 | 1.91× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 87,466.7 | 45,733.3 | 1.91× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 253.0 | 132.3 | 1.91× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 86,800.0 | 45,366.7 | 1.91× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 444.0 | 232.0 | 1.91× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 272.3 | 142.2 | 1.91× faster |
| cos | 3 elements | 167.9 | 87.7 | 1.91× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 362.0 | 189.0 | 1.92× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,128.6 | 6,328.6 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,300.0 | 1,200.0 | 1.92× faster |
| integer operator.invert | 1,024 elements, int64 | 393.6 | 205.3 | 1.92× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,207.0 | 1,150.9 | 1.92× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 12,028.6 | 6,271.4 | 1.92× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 552.3 | 287.9 | 1.92× faster |
| bitwise xor | 1,024 elements | 431.6 | 224.9 | 1.92× faster |
| size | 3 elements | 131.0 | 68.2 | 1.92× faster |
| Arguments: full like shape | 512 × 3, float64 | 845.0 | 440.0 | 1.92× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 29,833.3 | 15,533.3 | 1.92× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 246,140.2 | 128,120.0 | 1.92× faster |
| log10 | 3 elements | 207.5 | 108.0 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 178.3 | 92.8 | 1.92× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 271.0 | 141.0 | 1.92× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 2,600.0 | 1,352.4 | 1.92× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,845.5 | 2,000.0 | 1.92× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 3,691.0 | 1,919.0 | 1.92× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 276.6 | 143.8 | 1.92× faster |
| Arguments: unravel index order | 8 coordinates, F order | 531.0 | 276.0 | 1.92× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 219.0 | 113.7 | 1.93× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 274.5 | 142.5 | 1.93× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 354.0 | 183.7 | 1.93× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 439.2 | 228.0 | 1.93× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 10,871.4 | 5,642.9 | 1.93× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 407.3 | 211.3 | 1.93× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 255.5 | 132.5 | 1.93× faster |
| Arguments: empty like shape | 512 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| bitwise and | 1,024 elements | 433.7 | 224.8 | 1.93× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 252.2 | 130.7 | 1.93× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 703.8 | 364.7 | 1.93× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 383.5 | 198.5 | 1.93× faster |
| round.decimals | 1,024 elements | 1,727.3 | 894.0 | 1.93× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 4,800.0 | 2,483.3 | 1.93× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 350.0 | 181.0 | 1.93× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 382.0 | 197.5 | 1.93× faster |
| arctan | 3 elements | 193.5 | 100.0 | 1.94× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 83,933.3 | 43,366.7 | 1.94× faster |
| Column-major output: square | 16 × 8, float64, transposed | 286.5 | 148.0 | 1.94× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 627.3 | 324.0 | 1.94× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 547.0 | 282.5 | 1.94× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 349.5 | 180.5 | 1.94× faster |
| arctan2 | 3 elements | 216.2 | 111.6 | 1.94× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 382.5 | 197.5 | 1.94× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 8,475.0 | 4,375.0 | 1.94× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 3,754.2 | 1,937.5 | 1.94× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 272.3 | 140.5 | 1.94× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 360.5 | 186.0 | 1.94× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 244.2 | 126.0 | 1.94× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,159.6 | 1,114.0 | 1.94× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 403.5 | 208.0 | 1.94× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 27,033.3 | 13,933.3 | 1.94× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 352.5 | 181.5 | 1.94× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,080.0 | 3,130.0 | 1.94× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 394.5 | 203.0 | 1.94× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 11,828.6 | 6,085.7 | 1.94× faster |
| frombuffer | 3 elements | 130.8 | 67.3 | 1.94× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 30,333.3 | 15,600.0 | 1.94× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 392.0 | 201.5 | 1.95× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 393.5 | 202.0 | 1.95× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 204,840.0 | 105,120.0 | 1.95× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 721.7 | 370.2 | 1.95× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,264.9 | 1,161.4 | 1.95× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 398.0 | 204.0 | 1.95× faster |
| Arguments: astype dtype | 8 × 3, float64 | 169.2 | 86.8 | 1.95× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 200,740.0 | 102,860.0 | 1.95× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 3,537.5 | 1,812.5 | 1.95× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 305.0 | 156.2 | 1.95× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,495.5 | 1,278.0 | 1.95× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,616.7 | 2,364.2 | 1.95× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 11,500.0 | 5,885.7 | 1.95× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 5,375.0 | 2,750.0 | 1.95× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 76,500.0 | 39,133.3 | 1.95× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 6,575.0 | 3,362.5 | 1.96× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 205,680.0 | 105,180.0 | 1.96× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 428.7 | 219.2 | 1.96× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 275.3 | 140.8 | 1.96× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 174.2 | 89.1 | 1.96× faster |
| integer operator.add | 1,024 elements, int64 | 428.1 | 218.8 | 1.96× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 332,200.0 | 169,740.0 | 1.96× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 256.5 | 131.0 | 1.96× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 241,320.0 | 123,240.0 | 1.96× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 301.0 | 153.5 | 1.96× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,200.0 | 1,119.3 | 1.97× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 6,512.5 | 3,312.5 | 1.97× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 577.7 | 293.8 | 1.97× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 231,920.2 | 117,860.0 | 1.97× faster |
| arange: descending float | 10,000 elements | 3,164.0 | 1,607.5 | 1.97× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 3,763.0 | 1,911.0 | 1.97× faster |
| frombuffer.writable | 1,024 elements | 144.8 | 73.5 | 1.97× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 5,460.0 | 2,772.0 | 1.97× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,280.7 | 1,157.9 | 1.97× faster |
| arange: float stop | 576 elements | 405.0 | 205.5 | 1.97× faster |
| tan | 3 elements | 184.0 | 93.3 | 1.97× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 84,100.0 | 42,666.7 | 1.97× faster |
| Contour: isfinite all | 2,048 elements | 727.8 | 369.1 | 1.97× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 203,440.0 | 103,040.0 | 1.97× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 355.5 | 180.0 | 1.98× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 2,661.9 | 1,347.6 | 1.98× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 407.0 | 206.0 | 1.98× faster |
| variable-count repeat | 512 elements, int64, reversed | 8,300.0 | 4,200.0 | 1.98× faster |
| variable-count repeat | 512 elements, float64, reversed | 8,300.0 | 4,200.0 | 1.98× faster |
| exp | 3 elements | 195.3 | 98.7 | 1.98× faster |
| arcsin | 3 elements | 219.0 | 110.7 | 1.98× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 221.3 | 111.8 | 1.98× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 276.8 | 139.8 | 1.98× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 229.7 | 116.0 | 1.98× faster |
| arange: fractional step | 10,000 elements | 3,165.7 | 1,598.0 | 1.98× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,945.5 | 1,990.9 | 1.98× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 304.7 | 153.7 | 1.98× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 432.2 | 217.9 | 1.98× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 246.0 | 124.0 | 1.98× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,250.0 | 5,156.0 | 1.99× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 1,817.5 | 914.0 | 1.99× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,874.5 | 1,445.5 | 1.99× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 272.0 | 136.8 | 1.99× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,766.5 | 1,390.3 | 1.99× faster |
| arcsinh | 3 elements | 217.5 | 109.3 | 1.99× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 225,620.0 | 113,280.0 | 1.99× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 250.5 | 125.7 | 1.99× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 434.5 | 218.0 | 1.99× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 3,879.2 | 1,945.8 | 1.99× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 5,383.3 | 2,700.0 | 1.99× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 557.8 | 279.7 | 1.99× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,740.5 | 48,985.5 | 2.00× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 31,400.0 | 15,733.3 | 2.00× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 141,934.0 | 71,060.0 | 2.00× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 406.5 | 203.5 | 2.00× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 28,966.7 | 14,500.0 | 2.00× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 282.8 | 141.5 | 2.00× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 740.0 | 370.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 303.1 | 151.6 | 2.00× faster |
| concatenate | 1,024 elements | 593.5 | 296.8 | 2.00× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 336.0 | 168.0 | 2.00× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 281.0 | 140.5 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 303.1 | 151.6 | 2.00× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,514.0 | 1,255.8 | 2.00× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 300.5 | 150.0 | 2.00× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,139.0 | 5,061.0 | 2.00× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 291.0 | 145.3 | 2.00× faster |
| integer less | 1,024 elements, int64 | 369.3 | 184.3 | 2.00× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 8, float64 | 412.0 | 205.5 | 2.00× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 389.0 | 194.0 | 2.01× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 77,200.0 | 38,500.0 | 2.01× faster |
| integer operator.not equal | 1,024 elements, int64 | 363.3 | 181.2 | 2.01× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 241.2 | 120.3 | 2.01× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,834.3 | 1,412.5 | 2.01× faster |
| Contour: same column | 40 × 2, float64 | 134.5 | 67.0 | 2.01× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 304.7 | 151.6 | 2.01× faster |
| Output reuse: subtract | 15 × 9, float64, column-major input and output | 283.5 | 141.0 | 2.01× faster |
| arange: float dtype | 10,000 elements | 3,150.0 | 1,566.5 | 2.01× faster |
| Arguments: fromiter count | 8 Python integers | 338.5 | 168.0 | 2.01× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 133,396.0 | 66,202.0 | 2.01× faster |
| Output reuse: fmin: paired column views, independent, separate | 512 rows, parent width 3, float64 | 400.0 | 198.5 | 2.02× faster |
| Output reuse: assign bool to bool | 10,000 elements | 365.3 | 181.3 | 2.02× faster |
| Column-major output: add | 15 × 9, float64, transposed | 291.8 | 144.8 | 2.02× faster |
| Contour: readonly view | 12 × 2, float64 | 129.0 | 64.0 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 550.4 | 273.0 | 2.02× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 285.3 | 141.5 | 2.02× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 289.0 | 143.2 | 2.02× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 7, float64 | 133,152.0 | 65,994.0 | 2.02× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 284.5 | 141.0 | 2.02× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 283.0 | 140.2 | 2.02× faster |
| integer operator.power | 3 elements, int64 | 210.5 | 104.3 | 2.02× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 303.7 | 150.5 | 2.02× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 247.7 | 122.7 | 2.02× faster |
| sin | 3 elements | 186.3 | 92.3 | 2.02× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,884.5 | 1,428.8 | 2.02× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 285.2 | 141.3 | 2.02× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 297.0 | 147.0 | 2.02× faster |
| Output reuse: minimum: paired column views, shared, separate | 512 rows, parent width 9, float64 | 379.0 | 187.5 | 2.02× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 11,781.8 | 5,827.3 | 2.02× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 321.5 | 159.0 | 2.02× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 297.7 | 147.3 | 2.02× faster |
| Output reuse: fmax: paired column views, independent, separate | 512 rows, parent width 9, float64 | 490.5 | 242.5 | 2.02× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 356.0 | 176.0 | 2.02× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 284.2 | 140.5 | 2.02× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 78,533.3 | 38,800.0 | 2.02× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 5, float64 | 409.0 | 202.0 | 2.02× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 124,600.0 | 61,500.0 | 2.03× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 244.7 | 120.8 | 2.03× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 4,833.3 | 2,383.3 | 2.03× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 282.0 | 139.0 | 2.03× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 322.0 | 158.3 | 2.03× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 124,533.3 | 61,200.0 | 2.03× faster |
| Contour: same column | 1,000 × 2, float64 | 116.0 | 57.0 | 2.04× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 1,572.7 | 772.7 | 2.04× faster |
| Column-major output: add | 15 × 9, int64, transposed | 326.7 | 160.5 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,535.9 | 754.3 | 2.04× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,804.7 | 1,374.3 | 2.04× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 260.7 | 127.7 | 2.04× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,874.5 | 1,406.7 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 568.4 | 278.1 | 2.04× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 345.5 | 169.0 | 2.04× faster |
| squared length | 16,384 values, stepped bool | 4,302.5 | 2,104.5 | 2.04× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 347.0 | 169.5 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 596.1 | 291.0 | 2.05× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 381.0 | 186.0 | 2.05× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,529.2 | 1,234.0 | 2.05× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 10,264.0 | 5,004.2 | 2.05× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 248.0 | 120.8 | 2.05× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,109.2 | 540.0 | 2.05× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 11,981.8 | 5,827.3 | 2.06× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,871.7 | 910.0 | 2.06× faster |
| Output reuse: concatenate | 8 × 3, float64 | 428.0 | 208.0 | 2.06× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 1,961.4 | 952.6 | 2.06× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 299.2 | 145.3 | 2.06× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 302.5 | 146.7 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 303.5 | 147.0 | 2.06× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 349.0 | 169.0 | 2.07× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 349.0 | 169.0 | 2.07× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 349.0 | 169.0 | 2.07× faster |
| minimum | 512 × 1, float64 | 362.0 | 175.3 | 2.07× faster |
| Output reuse: square | 8 × 3, float64 | 186.5 | 90.3 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,019.1 | 977.0 | 2.07× faster |
| Column-major output: less | 16 × 8, float64, transposed | 299.8 | 145.0 | 2.07× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 350.5 | 169.5 | 2.07× faster |
| Output reuse: fmax | 512 × 3, float64 | 664.2 | 321.0 | 2.07× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 4, float64 | 388.0 | 187.5 | 2.07× faster |
| arccos | 3 elements | 184.5 | 89.2 | 2.07× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 299.2 | 144.5 | 2.07× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 350.0 | 169.0 | 2.07× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,576.2 | 2,209.5 | 2.07× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 397.0 | 191.5 | 2.07× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,899.5 | 1,398.2 | 2.07× faster |
| ndim | 3 elements | 98.5 | 47.5 | 2.07× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 300.7 | 145.0 | 2.07× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 355.7 | 171.5 | 2.07× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 11,963.6 | 5,763.6 | 2.08× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 352.0 | 169.5 | 2.08× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,936.5 | 1,413.8 | 2.08× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 3,479.2 | 1,675.0 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 359.5 | 173.0 | 2.08× faster |
| Contour: readonly view | 1,000 × 2, float64 | 144.5 | 69.5 | 2.08× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,939.5 | 1,411.2 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,351.6 | 648.8 | 2.08× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 398.0 | 191.0 | 2.08× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 1,862.5 | 893.2 | 2.09× faster |
| ndim | 1,024 elements | 98.0 | 47.0 | 2.09× faster |
| log | 3 elements | 207.5 | 99.5 | 2.09× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,921.3 | 1,400.7 | 2.09× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 1,825.0 | 875.0 | 2.09× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 352.5 | 169.0 | 2.09× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 352.5 | 169.0 | 2.09× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 388.0 | 186.0 | 2.09× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 11,385.7 | 5,457.1 | 2.09× faster |
| Column-major output: square | 15 × 9, float64, transposed | 310.0 | 148.5 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,296.5 | 618.4 | 2.10× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,642.9 | 2,214.3 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,405.1 | 1,146.9 | 2.10× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 14,687.0 | 6,998.5 | 2.10× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,481.0 | 2,135.0 | 2.10× faster |
| frombuffer.writable | 3 elements | 141.7 | 67.5 | 2.10× faster |
| in-place mod | 1,024 elements | 2,100.0 | 1,000.0 | 2.10× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 400.0 | 190.0 | 2.11× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 3,300.0 | 1,566.7 | 2.11× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,834.2 | 1,344.7 | 2.11× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 234,380.0 | 111,200.0 | 2.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 1,983.6 | 941.0 | 2.11× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 11,957.1 | 5,671.4 | 2.11× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,867,940.2 | 885,340.0 | 2.11× faster |
| Arguments: bincount weights | 8 elements | 263.7 | 125.0 | 2.11× faster |
| Output reuse: equal | 512 × 3, float64 | 433.8 | 205.5 | 2.11× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 12,972.7 | 6,145.5 | 2.11× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,557.1 | 2,152.4 | 2.12× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 397.0 | 187.5 | 2.12× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 492.5 | 232.5 | 2.12× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 163,996.0 | 77,356.0 | 2.12× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,766.7 | 2,247.6 | 2.12× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 271.5 | 128.0 | 2.12× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 296.5 | 139.7 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,444.5 | 1,152.0 | 2.12× faster |
| Column-major output: less | 15 × 9, float64, transposed | 272.7 | 128.5 | 2.12× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,412.5 | 2,078.5 | 2.12× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 8, float64 | 465.0 | 219.0 | 2.12× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 343.5 | 161.7 | 2.12× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 451.5 | 212.5 | 2.12× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,614.3 | 2,171.4 | 2.13× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 363.5 | 171.0 | 2.13× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,638.1 | 2,181.0 | 2.13× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 246,800.2 | 115,980.0 | 2.13× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,939.5 | 1,381.2 | 2.13× faster |
| Output reuse: fmin: paired column views, independent, separate | 512 rows, parent width 8, float64 | 480.0 | 225.5 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 568.8 | 267.2 | 2.13× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 154,006.0 | 72,342.0 | 2.13× faster |
| Output reuse: greater | 512 × 3, float64 | 436.5 | 205.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,543.7 | 724.6 | 2.13× faster |
| Output reuse: isnan | 512 × 3, float64 | 349.5 | 164.0 | 2.13× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 597.3 | 280.2 | 2.13× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 289.0 | 135.5 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,006.6 | 940.2 | 2.13× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 288.3 | 135.0 | 2.14× faster |
| Output reuse: right shift | 512 × 3, int64 | 593.7 | 278.0 | 2.14× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 601.2 | 281.5 | 2.14× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 344.5 | 161.2 | 2.14× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 600.3 | 280.7 | 2.14× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 286.7 | 134.0 | 2.14× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,793,300.2 | 1,772,620.0 | 2.14× faster |
| Output reuse: maximum | 512 × 3, float64 | 639.5 | 298.7 | 2.14× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 11,871.4 | 5,542.9 | 2.14× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 312.8 | 146.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,011.7 | 938.3 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,456.6 | 678.9 | 2.15× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 390.5 | 182.0 | 2.15× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 290.2 | 135.2 | 2.15× faster |
| Output reuse: minimum: paired column views, mixed, separate | 512 rows, parent width 3, float64 | 400.5 | 186.5 | 2.15× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 153,756.0 | 71,590.0 | 2.15× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,028.6 | 5,600.0 | 2.15× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 293.2 | 136.5 | 2.15× faster |
| count nonzero | 3 elements | 157.0 | 73.0 | 2.15× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 327.5 | 152.3 | 2.15× faster |
| Array method: flatten | 3 elements | 133.3 | 61.9 | 2.15× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 2,614.3 | 1,214.3 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,713.7 | 1,724.2 | 2.15× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 397.5 | 184.5 | 2.15× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 369.5 | 171.5 | 2.15× faster |
| Output reuse: left shift | 512 × 3, int64 | 597.5 | 277.0 | 2.16× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 125,833.3 | 58,333.3 | 2.16× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,090.5 | 1,895.2 | 2.16× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 97,336.0 | 45,096.0 | 2.16× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 294.7 | 136.5 | 2.16× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 326.7 | 151.3 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,728.5 | 1,724.2 | 2.16× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,747.6 | 2,195.2 | 2.16× faster |
| arange: descending float | 576 elements | 432.7 | 200.0 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,575.0 | 727.7 | 2.16× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 238,400.0 | 110,120.0 | 2.16× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 290.8 | 134.2 | 2.17× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 1,959.8 | 904.7 | 2.17× faster |
| arange: fractional step | 576 elements | 432.7 | 199.8 | 2.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 451.2 | 208.2 | 2.17× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,757.1 | 2,195.2 | 2.17× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 287.8 | 132.8 | 2.17× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,442.1 | 1,126.3 | 2.17× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 62,355.5 | 28,754.0 | 2.17× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 396.0 | 182.5 | 2.17× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 293.5 | 135.2 | 2.17× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 14,090.9 | 6,490.9 | 2.17× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 2,595.2 | 1,195.2 | 2.17× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,279.0 | 1,970.2 | 2.17× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 290.0 | 133.5 | 2.17× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,137.5 | 1,904.2 | 2.17× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 490.3 | 225.5 | 2.17× faster |
| isscalar | 1,024 elements | 365.2 | 168.0 | 2.17× faster |
| ones like | 1,024 elements | 777.3 | 357.5 | 2.17× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,729.5 | 795.0 | 2.18× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 5,564.0 | 2,556.0 | 2.18× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,100.0 | 5,557.1 | 2.18× faster |
| Output reuse: less equal | 512 × 3, float64 | 447.5 | 205.5 | 2.18× faster |
| Output reuse: greater equal | 512 × 3, float64 | 446.5 | 205.0 | 2.18× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,996.7 | 44,988.2 | 2.18× faster |
| isnan | 1,024 elements | 323.0 | 148.3 | 2.18× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 446.1 | 204.7 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,473.8 | 676.2 | 2.18× faster |
| Contour: readonly view | 36 × 2, float64 | 133.0 | 61.0 | 2.18× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 98,458.0 | 45,136.0 | 2.18× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,780.5 | 1,274.2 | 2.18× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 30,633.3 | 14,033.3 | 2.18× faster |
| Array method: copy | 3 elements | 131.6 | 60.3 | 2.18× faster |
| squared length | 128 values, packed bool | 126.3 | 57.7 | 2.19× faster |
| Output reuse: add | 15 × 9, float64, column-major input and output | 284.8 | 130.3 | 2.19× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 224.2 | 102.5 | 2.19× faster |
| Output reuse: less | 512 × 3, float64 | 451.2 | 206.3 | 2.19× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,766.5 | 807.3 | 2.19× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,666.2 | 44,625.5 | 2.19× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 370.0 | 2.19× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,905.2 | 44,702.2 | 2.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 539.8 | 246.5 | 2.19× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,300.0 | 1,050.0 | 2.19× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 390.5 | 178.2 | 2.19× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 270.8 | 123.5 | 2.19× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 30,333.3 | 13,833.3 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 742.6 | 338.3 | 2.20× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,012.9 | 916.8 | 2.20× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 373.0 | 169.8 | 2.20× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 311.5 | 141.8 | 2.20× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 31,500.0 | 14,333.3 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 352.8 | 160.5 | 2.20× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 285.2 | 129.7 | 2.20× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 12,472.7 | 5,672.7 | 2.20× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 2,200.0 | 1,000.0 | 2.20× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 104,188.0 | 47,316.0 | 2.20× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,340.5 | 608.8 | 2.20× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 397.5 | 180.5 | 2.20× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 293.0 | 133.0 | 2.20× faster |
| count nonzero | 1,024 elements | 384.5 | 174.5 | 2.20× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 291.0 | 132.0 | 2.20× faster |
| unravel index | 3 elements | 443.8 | 201.0 | 2.21× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 138,264.0 | 62,618.0 | 2.21× faster |
| Array protocol: pickle | 3 int64 elements | 2,348.5 | 1,062.4 | 2.21× faster |
| ravel multi index | 1,024 elements | 3,551.0 | 1,604.0 | 2.21× faster |
| empty like | 3 elements | 148.5 | 67.0 | 2.22× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 78,466.7 | 35,400.0 | 2.22× faster |
| operator.xor | 1,024 elements | 460.5 | 207.7 | 2.22× faster |
| Array protocol: contains | 1,024 int64 elements | 909.4 | 409.9 | 2.22× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 2,001.8 | 901.8 | 2.22× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 2,666.7 | 1,200.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 10,635.2 | 4,785.5 | 2.22× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 2,709.5 | 1,219.0 | 2.22× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 339.0 | 152.5 | 2.22× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,009.5 | 2,249.0 | 2.23× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 2,008.8 | 901.8 | 2.23× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 5,458.3 | 2,450.0 | 2.23× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 5,458.3 | 2,450.0 | 2.23× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 288.5 | 129.3 | 2.23× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 376.3 | 168.5 | 2.23× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,738.5 | 8,835.7 | 2.23× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 405.5 | 181.5 | 2.23× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 394.5 | 176.5 | 2.24× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 380.0 | 170.0 | 2.24× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,283.2 | 1,021.1 | 2.24× faster |
| Array method: readonly_view | 1,024 elements | 126.5 | 56.5 | 2.24× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,779.0 | 793.2 | 2.24× faster |
| Output reuse: minimum | 512 × 3, float64 | 668.0 | 297.8 | 2.24× faster |
| Arguments: sort axis | 8 × 3, float64 | 608.3 | 271.0 | 2.24× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,146.0 | 1,845.5 | 2.25× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 2,685.7 | 1,195.2 | 2.25× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 32,289.5 | 14,365.5 | 2.25× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 5,952.0 | 2,648.0 | 2.25× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 287.0 | 127.5 | 2.25× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,656.5 | 4,732.5 | 2.25× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 2,714.3 | 1,204.8 | 2.25× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 4,403.0 | 1,953.5 | 2.25× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 122,466.7 | 54,333.3 | 2.25× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 129,386.0 | 57,394.0 | 2.25× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,771.4 | 1,228.6 | 2.26× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 383.5 | 170.0 | 2.26× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 2,642.9 | 1,171.4 | 2.26× faster |
| array | 3 elements | 170.1 | 75.4 | 2.26× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 288.5 | 127.8 | 2.26× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 2,657.1 | 1,176.2 | 2.26× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 410.5 | 181.5 | 2.26× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 5,996.0 | 2,650.0 | 2.26× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,420.0 | 627.0 | 2.26× faster |
| Contour: flatnonzero sparse | 16,384 elements | 2,416.7 | 1,066.7 | 2.27× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 88,633.3 | 39,100.0 | 2.27× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 86,934.5 | 38,347.0 | 2.27× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 415.0 | 183.0 | 2.27× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 334.5 | 147.5 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 595.3 | 262.5 | 2.27× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 31,766.7 | 14,000.0 | 2.27× faster |
| Array method: readonly_view | 3 elements | 126.5 | 55.7 | 2.27× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 264.5 | 116.5 | 2.27× faster |
| around | 1,024 elements | 656.2 | 289.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,395.2 | 1,933.3 | 2.27× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 5,381.8 | 2,363.6 | 2.28× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 247,380.0 | 108,620.0 | 2.28× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 2,838.1 | 1,242.9 | 2.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,464.8 | 1,078.5 | 2.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: positive | 512 × 3, float64 | 618.0 | 270.0 | 2.29× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 5,390.9 | 2,354.5 | 2.29× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,249.0 | 1,855.5 | 2.29× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 205.0 | 89.5 | 2.29× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,235.0 | 2,721.5 | 2.29× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 460.5 | 201.0 | 2.29× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 7,783.7 | 3,394.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 3D vector addition | existing row, tuple as right operand | 382.9 | 166.9 | 2.29× faster |
| isscalar | 3 elements | 360.2 | 157.0 | 2.29× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 2,681.0 | 1,166.7 | 2.30× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 223.5 | 97.2 | 2.30× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 2,800.0 | 1,218.2 | 2.30× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 134,668.0 | 58,588.0 | 2.30× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 314.0 | 136.5 | 2.30× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,680.0 | 730.0 | 2.30× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 92,080.0 | 40,010.0 | 2.30× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,565.0 | 680.0 | 2.30× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 12,916.5 | 5,608.0 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 320.7 | 139.1 | 2.31× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,787.5 | 775.0 | 2.31× faster |
| reshape | 1,024 elements | 353.0 | 153.0 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,155.9 | 933.6 | 2.31× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 5,418.2 | 2,345.5 | 2.31× faster |
| shape | 3 elements | 120.3 | 52.0 | 2.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| Output reuse: assign int to bool | 576 elements | 262.5 | 113.5 | 2.31× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 566.5 | 244.7 | 2.31× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 89,633.3 | 38,700.0 | 2.32× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 24,787.5 | 10,700.0 | 2.32× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 74,833.3 | 32,300.0 | 2.32× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 9,850.0 | 4,250.0 | 2.32× faster |
| fromiter | 3 elements | 310.0 | 133.8 | 2.32× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 5,481.8 | 2,363.6 | 2.32× faster |
| nonzero | 3 elements | 298.2 | 128.5 | 2.32× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 9,866.7 | 4,250.0 | 2.32× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 9,866.7 | 4,250.0 | 2.32× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 9,866.7 | 4,250.0 | 2.32× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,500.5 | 1,938.5 | 2.32× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 720.0 | 310.0 | 2.32× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 5,490.9 | 2,363.6 | 2.32× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 257,362.0 | 110,778.0 | 2.32× faster |
| Contour: fill rows | 40 × 2, float64 | 383.5 | 165.0 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,173.0 | 934.8 | 2.32× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 5,454.5 | 2,345.5 | 2.33× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 9,850.0 | 4,233.3 | 2.33× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 9,850.0 | 4,233.3 | 2.33× faster |
| Output reuse: isnan | 8 × 3, float64 | 197.3 | 84.7 | 2.33× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 2,728.6 | 1,171.4 | 2.33× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 5,463.6 | 2,345.5 | 2.33× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 9,866.7 | 4,233.3 | 2.33× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 2,842.9 | 1,219.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,450.0 | 1,050.0 | 2.33× faster |
| Arguments: reshape copy | 512 × 3, float64 | 770.0 | 330.0 | 2.33× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 2,800.0 | 1,200.0 | 2.33× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 5,472.7 | 2,345.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 3,695.8 | 1,583.3 | 2.33× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 9,883.3 | 4,233.3 | 2.33× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,031,960.2 | 870,340.0 | 2.33× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 255,870.0 | 109,578.0 | 2.34× faster |
| square | 3 elements | 192.3 | 82.3 | 2.34× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,121,220.0 | 906,320.2 | 2.34× faster |
| where(condition): 2d | 512 × 2 | 3,500.0 | 1,495.0 | 2.34× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,370.8 | 1,012.0 | 2.34× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,068,780.2 | 1,736,440.2 | 2.34× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,132.2 | 41,438.0 | 2.34× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,144.5 | 914.8 | 2.34× faster |
| count nonzero | 128 values, packed bool | 126.0 | 53.8 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,143.0 | 914.1 | 2.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 2,682.4 | 1,144.1 | 2.34× faster |
| Array protocol: pickle | 1,024 int64 elements | 2,575.7 | 1,098.4 | 2.35× faster |
| Output reuse: clip | 512 × 3, float64 | 1,416.8 | 604.0 | 2.35× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 316.7 | 135.0 | 2.35× faster |
| mod | 3 elements | 208.7 | 88.9 | 2.35× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 77,466.7 | 33,000.0 | 2.35× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 96,477.0 | 41,061.0 | 2.35× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 323.4 | 137.5 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,742.2 | 1,165.6 | 2.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,737.2 | 41,537.7 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 545.3 | 231.6 | 2.35× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 76,366.7 | 32,433.3 | 2.35× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,298,200.0 | 1,824,980.0 | 2.36× faster |
| column stack | 1,024 elements | 1,410.0 | 598.5 | 2.36× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,750.0 | 742.8 | 2.36× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,646.7 | 698.8 | 2.36× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,176.2 | 1,347.6 | 2.36× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,650.0 | 700.0 | 2.36× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 9,900.0 | 4,200.0 | 2.36× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 259,142.0 | 109,934.0 | 2.36× faster |
| Output reuse: sqrt | 8 × 3, float64 | 169.8 | 72.0 | 2.36× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,933.5 | 2,092.5 | 2.36× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 92,832.0 | 39,362.0 | 2.36× faster |
| Output reuse: trunc | 8 × 3, float64 | 192.2 | 81.5 | 2.36× faster |
| vector norm: ord=1, axis=0 | 512 elements | 956.7 | 405.5 | 2.36× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,061.7 | 41,131.0 | 2.36× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 96,720.7 | 40,985.0 | 2.36× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,361.9 | 1,847.6 | 2.36× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 258,946.0 | 109,600.0 | 2.36× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: full array fill | 8 × 3, float64 | 360.5 | 152.5 | 2.36× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,185.7 | 1,347.6 | 2.36× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,243.0 | 41,126.7 | 2.36× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 212.3 | 89.8 | 2.36× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 96,787.0 | 40,921.5 | 2.37× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 14,568.4 | 6,156.3 | 2.37× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 14,546.8 | 6,145.3 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 2,931.6 | 1,237.9 | 2.37× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 25,350.0 | 10,700.0 | 2.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 2,563.7 | 1,081.6 | 2.37× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 75,933.3 | 32,033.3 | 2.37× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,228.6 | 1,361.9 | 2.37× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,195.2 | 1,347.6 | 2.37× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 14,554.1 | 6,137.5 | 2.37× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 14,557.4 | 6,134.8 | 2.37× faster |
| fmax | 3 elements | 229.0 | 96.5 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.37× faster |
| where(condition): 1d | 512 elements | 950.0 | 400.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,850.0 | 778.2 | 2.38× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 62,600.0 | 26,333.3 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 752.0 | 316.0 | 2.38× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,000.0 | 4,200.0 | 2.38× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,209.5 | 1,347.6 | 2.38× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 1,733.0 | 727.5 | 2.38× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 14,546.0 | 6,104.8 | 2.38× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,200.0 | 1,342.9 | 2.38× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 97,405.5 | 40,859.2 | 2.38× faster |
| clip | 1,024 elements | 1,207.9 | 506.6 | 2.38× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 14,501.6 | 6,081.5 | 2.38× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 355.5 | 149.0 | 2.39× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 304.2 | 127.5 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,193.4 | 918.4 | 2.39× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 234.7 | 98.3 | 2.39× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 435.9 | 182.4 | 2.39× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,209.5 | 1,342.9 | 2.39× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,456.9 | 609.2 | 2.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,280.5 | 952.7 | 2.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 543.4 | 227.0 | 2.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 550.4 | 229.7 | 2.40× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 439.0 | 183.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,223.8 | 1,342.9 | 2.40× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 76,133.3 | 31,700.0 | 2.40× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 61,966.7 | 25,800.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,193.4 | 912.9 | 2.40× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 485.5 | 202.0 | 2.40× faster |
| Arguments: diag offset | 512 × 3, float64 | 505.0 | 210.0 | 2.40× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 377.0 | 156.8 | 2.41× faster |
| copysign | 1,024 elements | 678.0 | 281.7 | 2.41× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 97,979.2 | 40,713.2 | 2.41× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,775.0 | 737.5 | 2.41× faster |
| Contour: flatnonzero sparse | 10,000 elements | 1,710.0 | 710.0 | 2.41× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 2,788.8 | 1,157.9 | 2.41× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 271,696.0 | 112,776.0 | 2.41× faster |
| Arguments: tile reps | 512 × 3, float64 | 7,230.0 | 3,000.0 | 2.41× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 270,374.0 | 112,142.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 644.5 | 267.3 | 2.41× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 11,927.3 | 4,945.5 | 2.41× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 269,546.0 | 111,746.0 | 2.41× faster |
| copysign | 3 elements | 245.0 | 101.5 | 2.41× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 14,821.6 | 6,140.2 | 2.41× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 96,297.5 | 39,888.5 | 2.41× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 291.4 | 120.7 | 2.41× faster |
| arange: float dtype | 576 elements | 414.2 | 171.5 | 2.42× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 409.5 | 169.5 | 2.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 760.9 | 314.8 | 2.42× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 97,657.0 | 40,405.0 | 2.42× faster |
| Output reuse: sign | 8 × 3, float64 | 198.2 | 82.0 | 2.42× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,774.5 | 733.7 | 2.42× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 24,825.0 | 10,262.5 | 2.42× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 71,018.0 | 29,336.0 | 2.42× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 11,909.1 | 4,918.2 | 2.42× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 1,475.4 | 609.2 | 2.42× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 14,820.8 | 6,119.3 | 2.42× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,664.5 | 27,935.0 | 2.42× faster |
| Output reuse: rint | 8 × 3, float64 | 169.8 | 70.0 | 2.43× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 97,051.7 | 39,983.5 | 2.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: not equal | 512 × 3, float64 | 498.5 | 205.3 | 2.43× faster |
| Output reuse: signbit | 8 × 3, float64 | 192.5 | 79.2 | 2.43× faster |
| fmin | 3 elements | 250.2 | 103.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 560.9 | 230.9 | 2.43× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 78,000.0 | 32,100.0 | 2.43× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,476.9 | 607.7 | 2.43× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 270,262.0 | 111,198.0 | 2.43× faster |
| positive | 1,024 elements | 513.3 | 211.2 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 431.3 | 177.3 | 2.43× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,481.5 | 609.2 | 2.43× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,478.5 | 607.7 | 2.43× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 96,332.0 | 39,582.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,732.5 | 14,263.5 | 2.44× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,025.2 | 3,295.3 | 2.44× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,476.9 | 606.2 | 2.44× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,730.0 | 710.0 | 2.44× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 90,823.7 | 37,263.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 433.6 | 177.7 | 2.44× faster |
| fabs | 3 elements | 195.2 | 80.0 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 293.7 | 120.3 | 2.44× faster |
| remainder | 3 elements | 207.0 | 84.8 | 2.44× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,040.4 | 835.1 | 2.44× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 90,483.0 | 37,012.8 | 2.44× faster |
| trunc | 3 elements | 214.0 | 87.5 | 2.45× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 1,487.7 | 607.7 | 2.45× faster |
| Output reuse: fmax: paired column views, independent, separate | 512 rows, parent width 8, float64 | 499.5 | 204.0 | 2.45× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 701,200.0 | 286,300.0 | 2.45× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 549.2 | 224.2 | 2.45× faster |
| signbit | 3 elements | 193.8 | 79.0 | 2.45× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,164.8 | 882.4 | 2.45× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 324.5 | 132.3 | 2.45× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 533.2 | 217.2 | 2.46× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 8,399.5 | 3,421.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,186.3 | 890.2 | 2.46× faster |
| Output reuse: negative | 8 × 3, float64 | 200.2 | 81.5 | 2.46× faster |
| isnan | 3 elements | 196.0 | 79.8 | 2.46× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,764.7 | 717.5 | 2.46× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,197.5 | 1,706.0 | 2.46× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 62,333.3 | 25,333.3 | 2.46× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,212.9 | 898.8 | 2.46× faster |
| Arguments: array dtype | 512 × 3, int64 | 70,090.0 | 28,450.0 | 2.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 744.1 | 301.6 | 2.47× faster |
| deg2rad | 3 elements | 176.3 | 71.4 | 2.47× faster |
| Output reuse: degrees | 8 × 3, float64 | 185.7 | 75.3 | 2.47× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,163.6 | 4,927.3 | 2.47× faster |
| integer remainder | 3 elements, int64 | 198.1 | 80.2 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,201.6 | 891.4 | 2.47× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,745.0 | 706.5 | 2.47× faster |
| Output reuse: logical not | 8 × 3, float64 | 178.3 | 72.0 | 2.48× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,340.2 | 944.9 | 2.48× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,982.0 | 2,011.5 | 2.48× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 424,933.3 | 171,466.7 | 2.48× faster |
| atleast 1d | 3 elements | 143.7 | 58.0 | 2.48× faster |
| radians | 3 elements | 178.2 | 71.8 | 2.48× faster |
| arange: integer step | 576 elements | 429.2 | 173.0 | 2.48× faster |
| floor divide | 3 elements | 209.3 | 84.3 | 2.48× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,215.2 | 892.6 | 2.48× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,424,560.0 | 573,740.2 | 2.48× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 17,133.3 | 6,900.0 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,269.5 | 913.7 | 2.48× faster |
| Output reuse: assign float to bool | 576 elements | 262.7 | 105.8 | 2.48× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,482.5 | 596.5 | 2.49× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,713.0 | 689.2 | 2.49× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 25,426,016.2 | 10,225,333.0 | 2.49× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,216.7 | 1,291.7 | 2.49× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,513.8 | 607.7 | 2.49× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 9,466.7 | 3,800.0 | 2.49× faster |
| Contour: readonly view | 100 × 2, float64 | 149.5 | 60.0 | 2.49× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,108.3 | 2,852.2 | 2.49× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 36,745.0 | 14,743.0 | 2.49× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,168.8 | 869.5 | 2.49× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 569.1 | 228.1 | 2.49× faster |
| Output reuse: invert | 8 × 3, int64 | 192.7 | 77.2 | 2.50× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,264.0 | 94,623.7 | 2.50× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 88,733.3 | 35,533.3 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,065.6 | 1,226.6 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| rad2deg | 3 elements | 179.9 | 71.9 | 2.50× faster |
| integer mod | 3 elements, int64 | 201.2 | 80.5 | 2.50× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 31,433.3 | 12,566.7 | 2.50× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 90,047.7 | 35,976.7 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 540.2 | 215.6 | 2.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 544.5 | 217.2 | 2.51× faster |
| isinf | 3 elements | 198.7 | 79.2 | 2.51× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 90,856.7 | 36,223.2 | 2.51× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 425.4 | 169.5 | 2.51× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 31,366.7 | 12,500.0 | 2.51× faster |
| integer floor divide | 3 elements, int64 | 199.0 | 79.3 | 2.51× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,281.8 | 4,890.9 | 2.51× faster |
| Arguments: argsort axis | 8 × 3, float64 | 750.3 | 298.7 | 2.51× faster |
| random.rand | 1,024 elements | 3,528.0 | 1,404.2 | 2.51× faster |
| result type | 1,024 elements | 106.2 | 42.2 | 2.51× faster |
| bincount | 3 elements | 250.7 | 99.8 | 2.51× faster |
| Output reuse: fmin: paired column views, independent, separate | 512 rows, parent width 9, float64 | 510.5 | 203.0 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 569.1 | 226.2 | 2.52× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 8, float64 | 494.5 | 196.5 | 2.52× faster |
| degrees | 3 elements | 180.3 | 71.6 | 2.52× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,031.2 | 806.6 | 2.52× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,551.2 | 93,927.5 | 2.52× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 489.0 | 194.0 | 2.52× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,470.0 | 1,773.0 | 2.52× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 476.5 | 189.0 | 2.52× faster |
| result type | 3 elements | 106.3 | 42.2 | 2.52× faster |
| Output reuse: ceil | 8 × 3, float64 | 176.5 | 70.0 | 2.52× faster |
| concatenate | 3 elements | 325.5 | 129.0 | 2.52× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 2,891.7 | 1,145.8 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,163.7 | 856.3 | 2.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 441.4 | 174.6 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 598.4 | 236.7 | 2.53× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 2,887.5 | 1,141.7 | 2.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,702.0 | 672.7 | 2.53× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 79,200.0 | 31,300.0 | 2.53× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 2,883.3 | 1,137.5 | 2.53× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 2,883.3 | 1,137.5 | 2.53× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,650.0 | 650.0 | 2.54× faster |
| Output reuse: abs | 8 × 3, float64 | 207.0 | 81.5 | 2.54× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 88,833.3 | 34,966.7 | 2.54× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 428.9 | 168.8 | 2.54× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 1,989.5 | 782.5 | 2.54× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 88,933.3 | 34,966.7 | 2.54× faster |
| empty like | 1,024 elements | 180.0 | 70.7 | 2.54× faster |
| hypot | 3 elements | 206.1 | 81.0 | 2.54× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 17,133.3 | 6,733.3 | 2.54× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 578.5 | 227.3 | 2.54× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,717.5 | 1,853.7 | 2.54× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,309.1 | 4,836.4 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,147.7 | 843.4 | 2.55× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,183.3 | 1,250.0 | 2.55× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,034.2 | 406.0 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,361.3 | 926.6 | 2.55× faster |
| Arguments: index tuple | 8 × 3, float64 | 729.0 | 286.0 | 2.55× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,390.9 | 4,854.5 | 2.55× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 2,904.2 | 1,137.5 | 2.55× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 4,136.0 | 1,619.3 | 2.55× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 92,465,215.3 | 36,199,166.2 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,170.3 | 849.2 | 2.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 553.1 | 216.4 | 2.56× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,758.3 | 687.8 | 2.56× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 2,908.3 | 1,137.5 | 2.56× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 2,908.3 | 1,137.5 | 2.56× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 506.5 | 198.0 | 2.56× faster |
| Output reuse: radians | 8 × 3, float64 | 195.7 | 76.5 | 2.56× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,380.0 | 930.0 | 2.56× faster |
| shape | 1,024 elements | 129.3 | 50.5 | 2.56× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 16,466.7 | 6,433.3 | 2.56× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 8,533.3 | 3,333.3 | 2.56× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 13,336.4 | 5,209.1 | 2.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 440.2 | 171.9 | 2.56× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 9,236.5 | 3,604.0 | 2.56× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 150,945.8 | 58,889.0 | 2.56× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 983.2 | 383.5 | 2.56× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 241,943.5 | 94,283.7 | 2.57× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,563.6 | 609.1 | 2.57× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,608.5 | 626.5 | 2.57× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 9,500.0 | 3,700.0 | 2.57× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,536.4 | 4,881.8 | 2.57× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,250.5 | 1,654.5 | 2.57× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 437,233.3 | 170,166.7 | 2.57× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,447.4 | 563.2 | 2.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,900.7 | 739.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 439.1 | 170.7 | 2.57× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 517.0 | 201.0 | 2.57× faster |
| Output reuse: positive | 8 × 3, float64 | 179.5 | 69.8 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 571.1 | 221.9 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 591.4 | 229.7 | 2.57× faster |
| Output reuse: assign bool to bool | 576 elements | 273.3 | 106.0 | 2.58× faster |
| rint | 3 elements | 210.8 | 81.7 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 552.0 | 214.1 | 2.58× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 2,933.3 | 1,137.5 | 2.58× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,725.5 | 669.0 | 2.58× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,443.5 | 559.5 | 2.58× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 242,002.5 | 93,703.7 | 2.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,299,740.0 | 503,000.0 | 2.58× faster |
| Output reuse: isinf | 8 × 3, float64 | 199.0 | 77.0 | 2.58× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,775.5 | 687.0 | 2.58× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 8,533.3 | 3,300.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,400.0 | 1,700.0 | 2.59× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,486.5 | 1,733.0 | 2.59× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,402.0 | 540.0 | 2.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,409.8 | 928.1 | 2.60× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,100.0 | 808.8 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,366.8 | 911.3 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 546.9 | 210.5 | 2.60× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,892.5 | 2,268.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 429.3 | 165.2 | 2.60× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,170.0 | 1,220.0 | 2.60× faster |
| logical or | 1,024 elements | 662.7 | 254.9 | 2.60× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 86,374.0 | 33,218.0 | 2.60× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,754.2 | 1,058.3 | 2.60× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 421,966.7 | 161,966.7 | 2.61× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 548,840.2 | 210,620.0 | 2.61× faster |
| Output reuse: divmod | 512 × 3, float64 | 11,197.7 | 4,294.0 | 2.61× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 314.8 | 120.6 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,152.7 | 825.0 | 2.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 153,656.5 | 58,824.7 | 2.61× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,224,740.2 | 468,820.0 | 2.61× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,725.8 | 660.5 | 2.61× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 1,704.8 | 652.4 | 2.61× faster |
| sqrt | 3 elements | 176.8 | 67.6 | 2.61× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 650.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,700.0 | 650.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 637.9 | 243.8 | 2.62× faster |
| Arguments: sort axis | 512 × 3, float64 | 21,965.0 | 8,390.0 | 2.62× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 362.1 | 138.3 | 2.62× faster |
| atleast 1d | 1,024 elements | 151.3 | 57.8 | 2.62× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,352.6 | 898.2 | 2.62× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 83,666.0 | 31,932.0 | 2.62× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 434,133.3 | 165,666.7 | 2.62× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 563.5 | 215.0 | 2.62× faster |
| integer positive | 3 elements, int64 | 178.1 | 68.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,339.5 | 892.6 | 2.62× faster |
| arange | 3 elements | 206.1 | 78.6 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 563.3 | 214.8 | 2.62× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 419.8 | 160.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.63× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 13,672.7 | 5,200.0 | 2.63× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,818.2 | 690.9 | 2.63× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 518.5 | 197.0 | 2.63× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 2,827.3 | 1,072.7 | 2.64× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,218.0 | 2,738.5 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| Output reuse: isfinite | 8 × 3, float64 | 205.8 | 78.0 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 553.5 | 209.8 | 2.64× faster |
| copy | 1,024 elements | 393.2 | 149.0 | 2.64× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,743.8 | 660.3 | 2.64× faster |
| diagonal | 1 × 3 | 367.5 | 139.0 | 2.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 2,851.6 | 1,078.5 | 2.64× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 17,100.0 | 6,466.7 | 2.64× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 301.5 | 114.0 | 2.64× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 2,730.0 | 1,030.0 | 2.65× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 25,737.5 | 9,700.0 | 2.65× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,266.2 | 1,607.7 | 2.65× faster |
| positive | 3 elements | 181.8 | 68.5 | 2.65× faster |
| frombuffer.offset | 1,024 elements | 254.8 | 96.0 | 2.65× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,527.0 | 952.0 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 587.1 | 221.1 | 2.66× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,073.7 | 780.7 | 2.66× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,826.0 | 1,440.2 | 2.66× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,894.5 | 1,465.5 | 2.66× faster |
| round | 1,024 elements | 631.0 | 237.4 | 2.66× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 83,022.0 | 31,236.0 | 2.66× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,773.7 | 666.7 | 2.66× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,198.2 | 826.3 | 2.66× faster |
| divmod | 1,024 elements | 7,589.5 | 2,851.3 | 2.66× faster |
| integer multiply | 3 elements, int64 | 200.3 | 75.2 | 2.66× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,548.8 | 956.6 | 2.66× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,264.9 | 849.1 | 2.67× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,280.8 | 1,604.5 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,060.2 | 771.5 | 2.67× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 8,821.2 | 3,302.2 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,256.3 | 844.5 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,278.1 | 852.3 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 305.1 | 114.1 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,165.2 | 809.0 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,271.1 | 848.4 | 2.68× faster |
| fromiter | 1,024 elements | 13,621.0 | 5,087.5 | 2.68× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 317.5 | 118.5 | 2.68× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 8,666.7 | 3,233.3 | 2.68× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 273,523.3 | 102,041.3 | 2.68× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 26,633.3 | 9,933.3 | 2.68× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 273,864.5 | 102,063.0 | 2.68× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 438.7 | 163.3 | 2.69× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 26,600.0 | 9,900.0 | 2.69× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 26,600.0 | 9,900.0 | 2.69× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 357.0 | 132.8 | 2.69× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,883.3 | 1,444.0 | 2.69× faster |
| logical and | 1,024 elements | 680.4 | 252.9 | 2.69× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 26,633.3 | 9,900.0 | 2.69× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 26,633.3 | 9,900.0 | 2.69× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 1,962.0 | 729.0 | 2.69× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,750.0 | 650.0 | 2.69× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 26,666.7 | 9,900.0 | 2.69× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 275,101.5 | 102,056.5 | 2.70× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 25,146.0 | 9,321.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,308.2 | 855.5 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 26,666.7 | 9,866.7 | 2.70× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 26,666.7 | 9,866.7 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,323.8 | 859.8 | 2.70× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 275,239.5 | 101,748.5 | 2.71× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,209,440.0 | 447,080.0 | 2.71× faster |
| atleast 2d | 3 elements | 280.0 | 103.5 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 563.3 | 208.2 | 2.71× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 340.0 | 2.71× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 8,666.7 | 3,200.0 | 2.71× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 71,966.7 | 26,566.7 | 2.71× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,558.3 | 575.0 | 2.71× faster |
| bool | scalar 3 | 164.0 | 60.5 | 2.71× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,908.5 | 1,441.7 | 2.71× faster |
| right shift | 3 elements | 198.2 | 73.1 | 2.71× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 451.5 | 166.5 | 2.71× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,332.4 | 859.8 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,398.0 | 515.0 | 2.71× faster |
| floor | 3 elements | 182.4 | 67.2 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 649.2 | 239.1 | 2.72× faster |
| divide | 3 elements | 196.6 | 72.3 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 540.6 | 198.8 | 2.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,424.0 | 523.0 | 2.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 427.7 | 157.0 | 2.72× faster |
| logical or | 3 elements | 203.5 | 74.7 | 2.72× faster |
| true divide | 3 elements | 196.9 | 72.2 | 2.73× faster |
| Arguments: eye dtype | 512 × 3, int64 | 845.0 | 310.0 | 2.73× faster |
| bitwise and | 3 elements | 198.9 | 72.9 | 2.73× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 432.4 | 158.6 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,325.0 | 1,585.8 | 2.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,267.2 | 831.2 | 2.73× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 508.2 | 186.3 | 2.73× faster |
| integer absolute | 3 elements, int64 | 178.0 | 65.3 | 2.73× faster |
| logical not | 3 elements | 182.0 | 66.7 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,324.2 | 851.2 | 2.73× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 4,600.0 | 1,683.3 | 2.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 2,920.3 | 1,068.4 | 2.73× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,536.7 | 927.0 | 2.74× faster |
| diagonal | 32 × 32 | 357.5 | 130.2 | 2.74× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,707.0 | 1,714.1 | 2.75× faster |
| integer add | 3 elements, int64 | 196.5 | 71.6 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,266.8 | 825.4 | 2.75× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,405.0 | 1,603.5 | 2.75× faster |
| 2D vector absolute value | pre-existing rows | 181.1 | 65.9 | 2.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,850.0 | 1,400.0 | 2.75× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,711.7 | 1,713.3 | 2.75× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 26,166.7 | 9,500.0 | 2.75× faster |
| integer negative | 3 elements, int64 | 177.7 | 64.5 | 2.75× faster |
| integer subtract | 3 elements, int64 | 198.1 | 71.9 | 2.76× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 510.2 | 185.2 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,563.3 | 929.7 | 2.76× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 573.0 | 207.8 | 2.76× faster |
| sign | 3 elements | 185.7 | 67.3 | 2.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,900.0 | 2,500.0 | 2.76× faster |
| logical and | 3 elements | 202.8 | 73.5 | 2.76× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 555.5 | 201.2 | 2.76× faster |
| frombuffer.offset | 3 elements | 252.0 | 91.3 | 2.76× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,442.0 | 522.0 | 2.76× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 16,400.0 | 5,933.3 | 2.76× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,591.7 | 937.5 | 2.76× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 850.0 | 2.76× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 19,081.0 | 6,900.0 | 2.77× faster |
| maximum | 3 elements | 201.7 | 72.9 | 2.77× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,754.8 | 3,888.0 | 2.77× faster |
| bitwise xor | 3 elements | 199.2 | 72.0 | 2.77× faster |
| minimum | 3 elements | 203.2 | 73.4 | 2.77× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 9,500.0 | 3,433.3 | 2.77× faster |
| bool | scalar 1,024 | 164.8 | 59.5 | 2.77× faster |
| transpose | 1 × 3 | 228.5 | 82.5 | 2.77× faster |
| integer maximum | 3 elements, int64 | 199.7 | 72.1 | 2.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 421.1 | 152.0 | 2.77× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 23,100.0 | 8,333.3 | 2.77× faster |
| bitwise or | 3 elements | 199.2 | 71.9 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 539.5 | 194.5 | 2.77× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,284.6 | 463.1 | 2.77× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 31,266.7 | 11,266.7 | 2.78× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 23,133.3 | 8,333.3 | 2.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 428.5 | 154.3 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 429.7 | 154.7 | 2.78× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,349.2 | 845.7 | 2.78× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 23,066.7 | 8,300.0 | 2.78× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 23,066.7 | 8,300.0 | 2.78× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 23,066.7 | 8,300.0 | 2.78× faster |
| subtract | 3 elements | 200.7 | 72.1 | 2.78× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 1,733.3 | 622.9 | 2.78× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 23,100.0 | 8,300.0 | 2.78× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 23,100.0 | 8,300.0 | 2.78× faster |
| logical xor | 3 elements | 201.4 | 72.3 | 2.78× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 4,966.7 | 1,783.3 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| bitwise invert | 3 elements | 182.5 | 65.5 | 2.79× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 61,766.7 | 22,166.7 | 2.79× faster |
| abs | 3 elements | 182.2 | 65.4 | 2.79× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 23,133.3 | 8,300.0 | 2.79× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 617.5 | 221.5 | 2.79× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 4,600.0 | 1,650.0 | 2.79× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 443.4 | 159.0 | 2.79× faster |
| invert | 3 elements | 182.5 | 65.4 | 2.79× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,831.5 | 3,879.5 | 2.79× faster |
| bitwise not | 3 elements | 183.0 | 65.5 | 2.79× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 1,745.8 | 625.0 | 2.79× faster |
| integer minimum | 3 elements, int64 | 200.0 | 71.6 | 2.79× faster |
| Arguments: transpose axes | 8 × 3, float64 | 275.3 | 98.5 | 2.79× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 79,466.7 | 28,433.3 | 2.79× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 1,735.4 | 620.8 | 2.80× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,275.3 | 7,961.3 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,697.7 | 964.1 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| integer abs | 3 elements, int64 | 180.5 | 64.4 | 2.80× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 8,500.0 | 3,033.3 | 2.80× faster |
| operator.floordiv | 3 elements | 208.8 | 74.5 | 2.80× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,604.2 | 929.2 | 2.80× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 607.3 | 216.5 | 2.80× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,290.8 | 460.0 | 2.81× faster |
| ceil | 3 elements | 183.8 | 65.4 | 2.81× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,318.5 | 469.2 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 531.2 | 189.1 | 2.81× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,587.5 | 920.8 | 2.81× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 1,752.1 | 622.9 | 2.81× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,789.2 | 1,701.8 | 2.81× faster |
| transpose | 16 × 64 | 235.0 | 83.5 | 2.81× faster |
| Arguments: full array fill | 512 × 3, float64 | 1,690.0 | 600.0 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,684.4 | 952.7 | 2.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 429.3 | 152.3 | 2.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 23,075.0 | 8,187.5 | 2.82× faster |
| add | 3 elements | 202.6 | 71.9 | 2.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 440.6 | 156.3 | 2.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 655.5 | 232.4 | 2.82× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 4,710.0 | 1,670.0 | 2.82× faster |
| Arguments: diag offset | 8 × 3, float64 | 495.7 | 175.8 | 2.82× faster |
| Array method: prod | 3 elements | 369.0 | 130.7 | 2.82× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 1,758.3 | 622.9 | 2.82× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,093.3 | 387.2 | 2.82× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,329.2 | 470.8 | 2.82× faster |
| Output reuse: floor | 8 × 3, float64 | 204.0 | 72.2 | 2.82× faster |
| integer operator.remainder | 3 elements, int64 | 213.7 | 75.7 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 182.4 | 64.5 | 2.83× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 311.0 | 110.0 | 2.83× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,604.2 | 920.8 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 426.6 | 150.8 | 2.83× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 13,381.8 | 4,727.3 | 2.83× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 3,357.1 | 1,185.7 | 2.83× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,264.0 | 799.5 | 2.83× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 1,764.6 | 622.9 | 2.83× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,812.2 | 95,242.2 | 2.83× faster |
| around.decimals | 3 elements | 1,236.0 | 436.3 | 2.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 8,500.0 | 3,000.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 4,983.3 | 1,758.3 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 460.5 | 162.5 | 2.83× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,486.0 | 524.0 | 2.84× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,409.2 | 496.9 | 2.84× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 1,762.5 | 620.8 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 441.4 | 155.5 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 422.7 | 148.8 | 2.84× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 9,466.7 | 3,333.3 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 549.6 | 193.4 | 2.84× faster |
| negative | 3 elements | 185.3 | 65.2 | 2.84× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,097.0 | 737.2 | 2.84× faster |
| absolute | 3 elements | 183.6 | 64.4 | 2.85× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,587.5 | 908.3 | 2.85× faster |
| atleast 2d | 1,024 elements | 292.8 | 102.8 | 2.85× faster |
| left shift | 3 elements | 200.4 | 70.3 | 2.85× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,626.7 | 94,623.2 | 2.85× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 17,100.0 | 6,000.0 | 2.85× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,654.5 | 4,436.4 | 2.85× faster |
| Output reuse: copysign | 512 × 3, float64 | 888.7 | 311.5 | 2.85× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 427.0 | 149.6 | 2.85× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,604.2 | 912.5 | 2.85× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 1,772.9 | 620.8 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: index memoryview | 8 × 3, float64 | 763.5 | 266.5 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 671.9 | 234.4 | 2.87× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 422,900.3 | 147,500.0 | 2.87× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,020.7 | 704.7 | 2.87× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 497.7 | 173.4 | 2.87× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,404.6 | 489.2 | 2.87× faster |
| divmod | 3 elements | 473.1 | 164.8 | 2.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 564.5 | 196.5 | 2.87× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,180.8 | 410.7 | 2.87× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 436,100.0 | 151,700.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 3,957.1 | 1,376.2 | 2.88× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 37,100.0 | 12,900.0 | 2.88× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,447.4 | 850.9 | 2.88× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 443.0 | 154.0 | 2.88× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,161.0 | 1,445.0 | 2.88× faster |
| Arguments: repeat counts | 8 × 3, float64 | 448.5 | 155.7 | 2.88× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,200.5 | 41,392.5 | 2.88× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 3,952.4 | 1,371.4 | 2.88× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 14,422.0 | 5,001.5 | 2.88× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 17,740.3 | 6,149.3 | 2.88× faster |
| Arguments: full like array fill | 512 × 3, float64 | 1,760.0 | 610.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,718.8 | 942.2 | 2.89× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 204.2 | 70.7 | 2.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,950.0 | 3,100.0 | 2.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,950.0 | 3,100.0 | 2.89× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 71,800.0 | 24,866.7 | 2.89× faster |
| intp | scalar 3 | 173.2 | 60.0 | 2.89× faster |
| Output reuse: hypot | 8 × 3, float64 | 373.3 | 129.3 | 2.89× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,159.2 | 41,251.0 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 547.3 | 189.5 | 2.89× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 23,400.0 | 8,100.0 | 2.89× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,256.1 | 780.7 | 2.89× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 431.3 | 149.2 | 2.89× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 261,230.3 | 90,361.0 | 2.89× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 571.0 | 197.5 | 2.89× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 18,000.0 | 6,225.0 | 2.89× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 606.8 | 209.7 | 2.89× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 261,284.8 | 90,318.5 | 2.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 425.0 | 146.9 | 2.89× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,268.2 | 3,548.0 | 2.89× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 441.0 | 152.3 | 2.89× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 432.0 | 149.2 | 2.90× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 1,111.0 | 383.0 | 2.90× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,060.2 | 710.0 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 580.5 | 200.0 | 2.90× faster |
| squared distance | 1,024 elements | 1,042.8 | 359.3 | 2.90× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 9,171.4 | 3,157.1 | 2.90× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 84,166.7 | 28,966.7 | 2.91× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 422.7 | 145.3 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| logical xor | 1,024 elements | 735.0 | 252.6 | 2.91× faster |
| fmin.different | 3 elements | 235.0 | 80.7 | 2.91× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,088.3 | 1,404.8 | 2.91× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,164.9 | 743.9 | 2.91× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,648.8 | 909.8 | 2.91× faster |
| arange: integer step | 10,000 elements | 2,820.0 | 968.5 | 2.91× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,023.8 | 1,381.0 | 2.91× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 17,786.7 | 6,103.9 | 2.91× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,587.5 | 887.5 | 2.92× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 432.8 | 148.4 | 2.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| integer less | 3 elements, int64 | 200.9 | 68.9 | 2.92× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 17,761.3 | 6,085.5 | 2.92× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 433.6 | 148.4 | 2.92× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 13,689.3 | 4,684.7 | 2.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,659.8 | 910.2 | 2.92× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,714.0 | 1,613.0 | 2.92× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 9,185.7 | 3,142.9 | 2.92× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 274.7 | 94.0 | 2.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| round.decimals | 3 elements | 1,193.5 | 408.2 | 2.92× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 17,909.3 | 6,122.1 | 2.93× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 23,700.0 | 8,100.0 | 2.93× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 23,700.0 | 8,100.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 7,100.0 | 2,423.8 | 2.93× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 120,712.0 | 41,203.5 | 2.93× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 423.4 | 144.5 | 2.93× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 84,500.0 | 28,833.3 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 547.3 | 186.7 | 2.93× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,626.5 | 554.5 | 2.93× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,329.0 | 453.0 | 2.93× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 435.5 | 148.4 | 2.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,626.2 | 894.5 | 2.94× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 388.5 | 132.2 | 2.94× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 3,982.2 | 1,355.3 | 2.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 214.0 | 72.7 | 2.94× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 3,973.5 | 1,350.0 | 2.94× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 427.7 | 145.3 | 2.94× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 121,229.5 | 41,184.3 | 2.94× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,335.1 | 793.0 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,684.8 | 911.3 | 2.95× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,355.5 | 5,210.5 | 2.95× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 4,666.7 | 1,583.3 | 2.95× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 443.4 | 150.4 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,675.4 | 907.4 | 2.95× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 350.4 | 118.7 | 2.95× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 23,733.3 | 8,033.3 | 2.95× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 9,285.7 | 3,142.9 | 2.95× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 425.0 | 143.8 | 2.96× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,178.5 | 736.3 | 2.96× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 85,933.3 | 29,033.3 | 2.96× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 435.9 | 147.3 | 2.96× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,972.5 | 1,679.0 | 2.96× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 9,271.4 | 3,128.6 | 2.96× faster |
| arange | 1,024 elements | 499.4 | 168.5 | 2.96× faster |
| integer equal | 3 elements, int64 | 198.7 | 67.0 | 2.97× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 84,633.3 | 28,533.3 | 2.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,200.0 | 3,100.0 | 2.97× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 1,708.8 | 575.4 | 2.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,800.0 | 3,300.0 | 2.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,800.0 | 3,300.0 | 2.97× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 696.5 | 234.5 | 2.97× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 436.3 | 146.9 | 2.97× faster |
| Arguments: take clip | 8 × 3, float64 | 502.2 | 169.0 | 2.97× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,133.3 | 1,054.2 | 2.97× faster |
| integer less equal | 3 elements, int64 | 199.7 | 67.1 | 2.97× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,026.5 | 1,353.5 | 2.97× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 466.0 | 156.6 | 2.98× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 5,058.3 | 1,700.0 | 2.98× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,805,720.2 | 606,240.0 | 2.98× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 220,600.0 | 74,020.0 | 2.98× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 457.8 | 153.5 | 2.98× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 475.4 | 159.4 | 2.98× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 17,412.5 | 5,837.5 | 2.98× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,541.7 | 516.7 | 2.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,250.0 | 3,100.0 | 2.98× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,607,700.2 | 1,208,740.0 | 2.98× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,231.2 | 1,417.2 | 2.99× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 3,952.4 | 1,323.8 | 2.99× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 4,583.3 | 1,533.3 | 2.99× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 85,600.0 | 28,633.3 | 2.99× faster |
| integer not equal | 3 elements, int64 | 200.6 | 67.1 | 2.99× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 53,733.3 | 17,966.7 | 2.99× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 1,666.7 | 557.1 | 2.99× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 395,920.0 | 132,340.0 | 2.99× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,461.8 | 1,490.3 | 2.99× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 423.4 | 141.4 | 2.99× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 18,312.5 | 6,112.5 | 3.00× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,943.5 | 1,649.5 | 3.00× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,411.3 | 1,471.5 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,660.5 | 887.5 | 3.00× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,109.5 | 2,371.4 | 3.00× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 53,766.7 | 17,933.3 | 3.00× faster |
| Arguments: interp boundaries | 8 elements | 799.3 | 266.5 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 4,600.0 | 1,533.3 | 3.00× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 5,000.0 | 1,666.7 | 3.00× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,491.0 | 497.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| Arguments: fromiter count | 512 Python integers | 6,470.0 | 2,155.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 563.0 | 187.5 | 3.00× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 14,200.0 | 4,727.3 | 3.00× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 652,040.0 | 216,940.2 | 3.01× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 261,020.8 | 86,809.0 | 3.01× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 53,333.3 | 17,733.3 | 3.01× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 53,133.3 | 17,666.7 | 3.01× faster |
| integer greater | 3 elements, int64 | 201.9 | 67.1 | 3.01× faster |
| Arguments: eye dtype | 8 × 3, int64 | 617.7 | 205.0 | 3.01× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 60,318.0 | 20,015.0 | 3.01× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 53,100.0 | 17,600.0 | 3.02× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 261,981.8 | 86,819.3 | 3.02× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 674.5 | 223.5 | 3.02× faster |
| equal | 3 elements | 201.0 | 66.6 | 3.02× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,306.5 | 1,426.7 | 3.02× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 244.5 | 81.0 | 3.02× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 52,433.3 | 17,366.7 | 3.02× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,264.0 | 1,412.3 | 3.02× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 23,825.0 | 7,887.5 | 3.02× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 453.1 | 150.0 | 3.02× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 4,683.3 | 1,550.0 | 3.02× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 426.2 | 141.0 | 3.02× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,409.2 | 466.2 | 3.02× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,838.5 | 1,600.5 | 3.02× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 558.2 | 184.4 | 3.03× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 559.0 | 184.4 | 3.03× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 50,533.3 | 16,666.7 | 3.03× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 441.8 | 145.7 | 3.03× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 10,700.0 | 3,528.6 | 3.03× faster |
| less | 3 elements | 204.5 | 67.4 | 3.03× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,409.2 | 464.6 | 3.03× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 72,800.0 | 24,000.0 | 3.03× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,422.8 | 798.2 | 3.04× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 84,400.0 | 27,800.0 | 3.04× faster |
| integer greater equal | 3 elements, int64 | 202.3 | 66.6 | 3.04× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,276.7 | 1,408.0 | 3.04× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,337.5 | 1,427.0 | 3.04× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 51,066.7 | 16,800.0 | 3.04× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 422,933.3 | 139,133.3 | 3.04× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 472.7 | 155.5 | 3.04× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 427.7 | 140.6 | 3.04× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 62,866.7 | 20,666.7 | 3.04× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,304.0 | 1,414.5 | 3.04× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 54,266.7 | 17,833.3 | 3.04× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 219,280.0 | 72,060.0 | 3.04× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 10,657.1 | 3,500.0 | 3.04× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 772.7 | 253.7 | 3.05× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,523.0 | 500.0 | 3.05× faster |
| less equal | 3 elements | 205.2 | 67.4 | 3.05× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,400.0 | 787.7 | 3.05× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,398.7 | 459.0 | 3.05× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 426.2 | 139.8 | 3.05× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 822,020.2 | 269,620.0 | 3.05× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 6,671.2 | 2,187.8 | 3.05× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,150.0 | 3,000.0 | 3.05× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 449.2 | 147.3 | 3.05× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,125.3 | 1,351.7 | 3.05× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 217,340.0 | 71,180.0 | 3.05× faster |
| array equal | 1,024 elements | 870.2 | 284.7 | 3.06× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 26,300.0 | 8,600.0 | 3.06× faster |
| random.uniform | 1,024 elements | 4,459.7 | 1,458.2 | 3.06× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 3,966.8 | 1,297.0 | 3.06× faster |
| greater | 3 elements | 204.1 | 66.7 | 3.06× faster |
| broadcast arrays | 1,024 elements | 681.5 | 222.8 | 3.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,100.0 | 3,300.0 | 3.06× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 55,500.0 | 18,133.3 | 3.06× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 261,840.0 | 85,500.0 | 3.06× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 980.0 | 320.0 | 3.06× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 3,193.4 | 1,042.2 | 3.06× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,346.2 | 1,417.7 | 3.07× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,060.0 | 1,323.5 | 3.07× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 439.8 | 143.4 | 3.07× faster |
| not equal | 3 elements | 203.8 | 66.4 | 3.07× faster |
| greater equal | 3 elements | 205.6 | 67.0 | 3.07× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 10,657.1 | 3,471.4 | 3.07× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 500.4 | 162.9 | 3.07× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 42,886.5 | 13,957.8 | 3.07× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 429.7 | 139.8 | 3.07× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 511.7 | 166.5 | 3.07× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,355.3 | 1,416.7 | 3.07× faster |
| interp.periodic | 1,024 elements | 26,814.3 | 8,717.2 | 3.08× faster |
| diag | 3 elements | 614.5 | 199.8 | 3.08× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 52,200.0 | 16,966.7 | 3.08× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 31,103.5 | 10,104.0 | 3.08× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,162.3 | 1,352.0 | 3.08× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 129,891.7 | 42,157.2 | 3.08× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 485.5 | 157.5 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 428.9 | 139.1 | 3.08× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 446.1 | 144.5 | 3.09× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 85,600.0 | 27,733.3 | 3.09× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 72,033.3 | 23,333.3 | 3.09× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 41,098.0 | 13,311.5 | 3.09× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 420,700.0 | 136,066.7 | 3.09× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 432.4 | 139.8 | 3.09× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 855.5 | 276.5 | 3.09× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,045.8 | 337.5 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 85,466.7 | 27,533.3 | 3.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,100.0 | 3,250.0 | 3.11× faster |
| Arguments: argsort axis | 512 × 3, float64 | 25,025.0 | 8,050.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 623.4 | 200.4 | 3.11× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,954.5 | 1,590.9 | 3.11× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 433.2 | 139.1 | 3.12× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 55,566.7 | 17,833.3 | 3.12× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,307.2 | 1,380.2 | 3.12× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,552.4 | 2,419.0 | 3.12× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 553.9 | 177.3 | 3.12× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 1,754.4 | 561.4 | 3.12× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 422.0 | 135.0 | 3.13× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,221.0 | 710.2 | 3.13× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,365.0 | 1,395.7 | 3.13× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 274,653.3 | 87,792.3 | 3.13× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 274,285.5 | 87,659.8 | 3.13× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 274,243.3 | 87,600.8 | 3.13× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,248.2 | 41,589.2 | 3.13× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 260,660.2 | 83,160.0 | 3.13× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 274,622.5 | 87,575.8 | 3.14× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 358,020.0 | 114,120.0 | 3.14× faster |
| Arguments: full like array fill | 8 × 3, float64 | 434.0 | 138.2 | 3.14× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 275,729.1 | 87,796.7 | 3.14× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 365.6 | 116.4 | 3.14× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 55,500.0 | 17,666.7 | 3.14× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 3,681.0 | 1,171.4 | 3.14× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,382.3 | 1,394.5 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 700.0 | 3.14× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 435.9 | 138.7 | 3.14× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,945.5 | 1,572.7 | 3.14× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,350.0 | 429.2 | 3.15× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,000.0 | 3,814.3 | 3.15× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,683.5 | 1,488.0 | 3.15× faster |
| Array method: sum | 1,024 elements | 436.1 | 138.5 | 3.15× faster |
| squeeze | 1 × 3 | 190.5 | 60.5 | 3.15× faster |
| Output reuse: take | 8 × 3, float64 | 723.5 | 229.8 | 3.15× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 276,280.1 | 87,692.7 | 3.15× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 487.5 | 154.7 | 3.15× faster |
| fliplr | 1,024 elements | 223.0 | 70.7 | 3.15× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 468.0 | 148.4 | 3.15× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 275,729.3 | 87,445.0 | 3.15× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 276,400.3 | 87,619.5 | 3.15× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 564.5 | 178.9 | 3.16× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 1,822.9 | 577.1 | 3.16× faster |
| operator.divmod | 3 elements | 467.7 | 148.0 | 3.16× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 551.5 | 174.5 | 3.16× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 474.2 | 150.0 | 3.16× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 275,813.5 | 87,225.3 | 3.16× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,462.5 | 462.5 | 3.16× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 6,857.1 | 2,166.7 | 3.16× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 254,408.0 | 80,382.3 | 3.16× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,210.0 | 1,330.0 | 3.17× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 276,295.3 | 87,255.4 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,500.0 | 3,000.0 | 3.17× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 55,533.3 | 17,533.3 | 3.17× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 274,260.0 | 86,540.0 | 3.17× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,118.2 | 982.2 | 3.17× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,681.5 | 844.6 | 3.17× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,334.0 | 420.0 | 3.18× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 274,147.3 | 86,313.0 | 3.18× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 253,909.0 | 79,887.3 | 3.18× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 500.8 | 157.4 | 3.18× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,878.9 | 904.7 | 3.18× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,758.0 | 552.2 | 3.18× faster |
| reshape | 3 elements | 427.5 | 134.2 | 3.18× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,224.6 | 698.2 | 3.19× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 17,612.5 | 5,525.0 | 3.19× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 562.9 | 176.6 | 3.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,937.1 | 921.1 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 488.3 | 153.1 | 3.19× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,298.8 | 720.7 | 3.19× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 30,200.0 | 9,466.7 | 3.19× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 75,033.3 | 23,500.0 | 3.19× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,166.7 | 1,304.8 | 3.19× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 566.4 | 177.3 | 3.19× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 13,366.7 | 4,183.3 | 3.20× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,897.3 | 906.2 | 3.20× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,759,520.0 | 550,280.0 | 3.20× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 13,233.3 | 4,133.3 | 3.20× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 254,155.0 | 79,382.5 | 3.20× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 301.0 | 94.0 | 3.20× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 863,820.0 | 269,760.0 | 3.20× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 847.0 | 264.5 | 3.20× faster |
| diff | 1,024 elements | 1,200.2 | 374.7 | 3.20× faster |
| flip | 1,024 elements | 259.5 | 81.0 | 3.20× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 274,340.0 | 85,600.0 | 3.20× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 13,250.0 | 4,133.3 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,986.7 | 931.6 | 3.21× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 477.3 | 148.8 | 3.21× faster |
| cumprod | 1,024 elements | 3,537.1 | 1,102.4 | 3.21× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 467.6 | 145.7 | 3.21× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 274,339.4 | 85,477.0 | 3.21× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 13,745.5 | 4,281.8 | 3.21× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 11,285.7 | 3,514.3 | 3.21× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 716,460.0 | 223,020.0 | 3.21× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 1,996.1 | 619.9 | 3.22× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 484.4 | 150.4 | 3.22× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 3,625.0 | 1,125.0 | 3.22× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,020.8 | 316.7 | 3.22× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 515.2 | 159.8 | 3.22× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 212,800.0 | 65,920.0 | 3.23× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 254,776.0 | 78,913.5 | 3.23× faster |
| flip | 3 elements | 271.2 | 84.0 | 3.23× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 13,350.0 | 4,133.3 | 3.23× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 501.6 | 155.1 | 3.23× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 6,857.1 | 2,119.0 | 3.24× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 13,433.3 | 4,150.0 | 3.24× faster |
| unique: return index | 512 elements | 7,240.0 | 2,230.0 | 3.25× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,675.4 | 515.8 | 3.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 7,309.5 | 2,247.6 | 3.25× faster |
| Array method: min | 1,024 elements | 381.7 | 117.3 | 3.25× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,004.8 | 2,152.4 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 507.4 | 155.9 | 3.26× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 4,966.7 | 1,525.0 | 3.26× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 3,625.0 | 1,112.5 | 3.26× faster |
| Arguments: randint dtype | 512 Boolean elements | 2,510.0 | 770.0 | 3.26× faster |
| Array method: max | 1,024 elements | 385.2 | 118.2 | 3.26× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 477.7 | 146.5 | 3.26× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 276,440.0 | 84,740.0 | 3.26× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 608.2 | 186.3 | 3.26× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 500.0 | 153.1 | 3.27× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 488.7 | 149.6 | 3.27× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 486.3 | 148.8 | 3.27× faster |
| integer operator.bitwise and | 3 elements, int64 | 212.6 | 65.0 | 3.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 605.5 | 185.2 | 3.27× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 276,020.0 | 84,400.0 | 3.27× faster |
| integer operator.positive | 3 elements, int64 | 192.9 | 59.0 | 3.27× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 477.0 | 145.7 | 3.27× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 13,533.3 | 4,133.3 | 3.27× faster |
| sort | 3 elements, non-monotonic | 481.7 | 147.0 | 3.28× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,678.9 | 512.3 | 3.28× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 217,633.3 | 66,333.3 | 3.28× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 606.3 | 184.8 | 3.28× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 13,566.7 | 4,133.3 | 3.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,974.2 | 905.9 | 3.28× faster |
| integer operator.absolute | 3 elements, int64 | 195.6 | 59.6 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 498.0 | 151.6 | 3.29× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,326.5 | 1,316.5 | 3.29× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,792,040.0 | 545,180.0 | 3.29× faster |
| integer operator.add | 3 elements, int64 | 218.1 | 66.3 | 3.29× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 13,550.0 | 4,116.7 | 3.29× faster |
| 3D vector component-wise division | pre-existing rows | 213.8 | 64.9 | 3.29× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 18,187.5 | 5,512.5 | 3.30× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 2,812.3 | 852.3 | 3.30× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 76,466.7 | 23,166.7 | 3.30× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 88,366.7 | 26,766.7 | 3.30× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 53,266.7 | 16,133.3 | 3.30× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 532.8 | 161.3 | 3.30× faster |
| integer operator.subtract | 3 elements, int64 | 217.1 | 65.7 | 3.31× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,331.6 | 705.3 | 3.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,145.2 | 1,252.2 | 3.31× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 218,966.7 | 66,133.3 | 3.31× faster |
| operator.left shift | 3 elements | 215.6 | 65.1 | 3.31× faster |
| integer divmod | 3 elements, int64 | 456.0 | 137.6 | 3.31× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,900.0 | 7,512.5 | 3.31× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 2,815.4 | 849.2 | 3.32× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 7,123.8 | 2,147.6 | 3.32× faster |
| operator.right shift | 3 elements | 215.7 | 65.0 | 3.32× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,095.0 | 1,233.5 | 3.32× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,400.0 | 1,323.8 | 3.32× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 11,785.7 | 3,542.9 | 3.33× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,414.0 | 425.0 | 3.33× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 52,800.0 | 15,866.7 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| ix | 1,024 elements | 1,056.8 | 317.0 | 3.33× faster |
| integer operator.invert | 3 elements, int64 | 198.8 | 59.6 | 3.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 568.0 | 170.3 | 3.33× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 941.5 | 282.3 | 3.34× faster |
| Contour: multiply row | 32 × 3, float64 | 505.5 | 151.5 | 3.34× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,172.5 | 1,249.7 | 3.34× faster |
| integer operator.multiply | 3 elements, int64 | 219.2 | 65.7 | 3.34× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 18,537.5 | 5,550.0 | 3.34× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,382.5 | 1,312.0 | 3.34× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,373.7 | 710.5 | 3.34× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 520.7 | 155.9 | 3.34× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,024.2 | 905.0 | 3.34× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 484.4 | 144.9 | 3.34× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,165.5 | 348.5 | 3.34× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,378.0 | 412.0 | 3.34× faster |
| multiply | 3 elements | 221.4 | 66.2 | 3.34× faster |
| 2D vector component-wise division | pre-existing rows | 215.1 | 64.3 | 3.34× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 52,966.7 | 15,833.3 | 3.35× faster |
| 2D vector unary plus | pre-existing rows | 194.8 | 58.2 | 3.35× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 18,500.0 | 5,525.0 | 3.35× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 566.4 | 169.1 | 3.35× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,803.1 | 836.9 | 3.35× faster |
| array equiv | 1,024 elements | 978.0 | 292.0 | 3.35× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 2,949.2 | 880.0 | 3.35× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 18,537.5 | 5,525.0 | 3.36× faster |
| trace | 32 × 32 | 589.8 | 175.7 | 3.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 500.8 | 149.2 | 3.36× faster |
| 3D vector unary plus | pre-existing rows | 196.0 | 58.4 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 700.0 | 3.36× faster |
| 3D vector addition | pre-existing rows | 220.7 | 65.7 | 3.36× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,262.5 | 7,225.0 | 3.36× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,554.2 | 1,058.3 | 3.36× faster |
| int64 | scalar 3 | 173.0 | 51.5 | 3.36× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 17,196.2 | 5,118.0 | 3.36× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 241,380.0 | 71,840.0 | 3.36× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 53,200.0 | 15,833.3 | 3.36× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,505.3 | 745.6 | 3.36× faster |
| intp | scalar 1,024 | 177.2 | 52.7 | 3.36× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 11,857.1 | 3,528.6 | 3.36× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 679.0 | 202.0 | 3.36× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 496.5 | 147.7 | 3.36× faster |
| 3D vector subtraction | pre-existing rows | 218.1 | 64.8 | 3.36× faster |
| where | 3 elements | 406.7 | 120.9 | 3.36× faster |
| integer operator.negative | 3 elements, int64 | 194.8 | 57.9 | 3.36× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 468.0 | 139.1 | 3.37× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,336.0 | 397.0 | 3.37× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 52,966.7 | 15,733.3 | 3.37× faster |
| operator.xor | 3 elements | 218.4 | 64.8 | 3.37× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 566.0 | 168.0 | 3.37× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 476.6 | 141.4 | 3.37× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 242,020.0 | 71,780.0 | 3.37× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 474.2 | 140.6 | 3.37× faster |
| integer operator.bitwise or | 3 elements, int64 | 221.1 | 65.5 | 3.37× faster |
| Arguments: take wrap | 8 × 3, float64 | 518.8 | 153.8 | 3.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| vecdot | 1,024 elements | 723.5 | 214.2 | 3.38× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,124.7 | 1,221.2 | 3.38× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,655.0 | 490.0 | 3.38× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 401,600.0 | 118,840.0 | 3.38× faster |
| 3D vector component-wise multiplication | pre-existing rows | 220.1 | 65.1 | 3.38× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,295.8 | 383.3 | 3.38× faster |
| 2D vector negation | pre-existing rows | 197.7 | 58.5 | 3.38× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 29,533.3 | 8,733.3 | 3.38× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 11,642.9 | 3,442.9 | 3.38× faster |
| 3D vector negation | pre-existing rows | 197.9 | 58.5 | 3.38× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,105.0 | 4,170.0 | 3.38× faster |
| 2D vector addition | pre-existing rows | 217.7 | 64.3 | 3.39× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 780.0 | 230.0 | 3.39× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 500.8 | 147.7 | 3.39× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 78,600.3 | 23,166.7 | 3.39× faster |
| Output reuse: logical not | 512 × 3, float64 | 768.5 | 226.5 | 3.39× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 54,033.3 | 15,900.0 | 3.40× faster |
| 2D vector subtraction | pre-existing rows | 218.9 | 64.4 | 3.40× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 53,833.3 | 15,833.3 | 3.40× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 2,961.5 | 870.8 | 3.40× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,340.5 | 688.0 | 3.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 534.4 | 157.0 | 3.40× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 53,666.7 | 15,766.7 | 3.40× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 53,700.0 | 15,766.7 | 3.41× faster |
| 2D vector component-wise multiplication | pre-existing rows | 218.7 | 64.2 | 3.41× faster |
| rollaxis | 16 × 64 | 340.0 | 99.7 | 3.41× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 562.1 | 164.8 | 3.41× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,279.2 | 375.0 | 3.41× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 27,633.3 | 8,100.0 | 3.41× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,020.2 | 592.0 | 3.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 509.4 | 149.2 | 3.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 628.1 | 184.0 | 3.41× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 11,200.0 | 3,280.0 | 3.41× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 3,985.7 | 1,166.7 | 3.42× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 633.2 | 185.2 | 3.42× faster |
| vector norm: ord=3, axis=0 | 8 elements | 1,780.0 | 520.0 | 3.42× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 481.6 | 140.6 | 3.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 484.4 | 141.4 | 3.43× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,186.6 | 346.4 | 3.43× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,063.0 | 601.7 | 3.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 700.0 | 3.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 609.4 | 177.7 | 3.43× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 5,058.3 | 1,475.0 | 3.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 514.5 | 150.0 | 3.43× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,009.0 | 585.2 | 3.43× faster |
| trace | 1 × 3 | 602.5 | 175.5 | 3.43× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,359.5 | 8,551.5 | 3.43× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 27,700.0 | 8,066.7 | 3.43× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 29,766.7 | 8,666.7 | 3.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 625.4 | 182.0 | 3.44× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,150.5 | 1,207.5 | 3.44× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 480.9 | 139.8 | 3.44× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,131.8 | 910.5 | 3.44× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 513.3 | 149.2 | 3.44× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,095.2 | 1,190.5 | 3.44× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 543.0 | 157.8 | 3.44× faster |
| diag | 32 elements | 851.7 | 247.5 | 3.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 261,462.1 | 75,955.9 | 3.44× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 1,790.0 | 520.0 | 3.44× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 516.4 | 150.0 | 3.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 301.2 | 87.5 | 3.44× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 14,985.2 | 4,351.5 | 3.44× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 608.2 | 176.6 | 3.44× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 649.5 | 188.5 | 3.45× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,618,640.0 | 469,660.0 | 3.45× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 2,763.1 | 801.5 | 3.45× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,608.5 | 3,077.2 | 3.45× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,438.1 | 2,157.1 | 3.45× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,838.5 | 6,912.5 | 3.45× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 611.7 | 177.3 | 3.45× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,458.0 | 8,537.0 | 3.45× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 505.5 | 146.5 | 3.45× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 4,975.0 | 1,441.7 | 3.45× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 75,000.0 | 21,733.3 | 3.45× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 27,966.7 | 8,100.0 | 3.45× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 217,033.3 | 62,833.3 | 3.45× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 262,363.3 | 75,943.4 | 3.45× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 52,433.3 | 15,166.7 | 3.46× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 676.0 | 195.5 | 3.46× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 545.7 | 157.8 | 3.46× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 13,527.5 | 3,908.5 | 3.46× faster |
| fliplr | 3 elements | 236.3 | 68.2 | 3.46× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 30,000.0 | 8,666.7 | 3.46× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,163.3 | 1,202.0 | 3.46× faster |
| hstack | 1,024 elements | 1,065.6 | 307.6 | 3.46× faster |
| Output reuse: logical xor | 512 × 3, float64 | 914.0 | 263.8 | 3.47× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,161.2 | 911.8 | 3.47× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 901.5 | 260.0 | 3.47× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 629.5 | 181.5 | 3.47× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 257,040.2 | 74,100.0 | 3.47× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 29,833.3 | 8,600.0 | 3.47× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 28,100.3 | 8,100.0 | 3.47× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 55,166.7 | 15,900.0 | 3.47× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,010.8 | 867.7 | 3.47× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,136.2 | 1,192.0 | 3.47× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 54,366.7 | 15,666.7 | 3.47× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 80,300.0 | 23,133.3 | 3.47× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 539.8 | 155.5 | 3.47× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 545.3 | 157.0 | 3.47× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 613.0 | 176.5 | 3.47× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,063.6 | 3,472.7 | 3.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 262,223.1 | 75,416.9 | 3.48× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,066.2 | 593.8 | 3.48× faster |
| Array method: all | 1,024 elements | 625.2 | 179.6 | 3.48× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 767,980.0 | 220,560.2 | 3.48× faster |
| copy | 3 elements | 234.2 | 67.3 | 3.48× faster |
| random.rand | 3 elements | 342.5 | 98.2 | 3.49× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,139.8 | 1,186.5 | 3.49× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,224.6 | 350.9 | 3.49× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 30,600.0 | 8,766.7 | 3.49× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 820.5 | 235.0 | 3.49× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 262,941.6 | 75,280.2 | 3.49× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,207.2 | 345.4 | 3.50× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,248.0 | 357.0 | 3.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,195.0 | 1,200.0 | 3.50× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 769,180.2 | 219,680.0 | 3.50× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,300.0 | 3,509.1 | 3.51× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,382.0 | 394.0 | 3.51× faster |
| broadcast arrays | 3 elements | 694.8 | 198.0 | 3.51× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 376,097.3 | 107,168.0 | 3.51× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 30,300.0 | 8,633.3 | 3.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,026.6 | 577.3 | 3.51× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 491.0 | 139.8 | 3.51× faster |
| Array protocol: iter | 3 int64 elements | 286.8 | 81.6 | 3.51× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 660.5 | 188.0 | 3.51× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,253.5 | 641.4 | 3.51× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 261,580.0 | 74,400.0 | 3.52× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 39,783.2 | 11,313.3 | 3.52× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 18,600.0 | 5,287.5 | 3.52× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 18,600.0 | 5,287.5 | 3.52× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 18,612.5 | 5,287.5 | 3.52× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 54,400.0 | 15,433.3 | 3.52× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,665.3 | 4,159.0 | 3.53× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 515.2 | 146.1 | 3.53× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 255,300.0 | 72,366.7 | 3.53× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,598,880.2 | 453,060.0 | 3.53× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 540.6 | 153.1 | 3.53× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,219.0 | 4,310.5 | 3.53× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,629.0 | 744.5 | 3.53× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 494.1 | 139.8 | 3.53× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 618.5 | 175.0 | 3.53× faster |
| integer operator.equal | 3 elements, int64 | 211.8 | 59.9 | 3.54× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 18,612.5 | 5,262.5 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 650.0 | 3.54× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 110,966.7 | 31,333.3 | 3.54× faster |
| integer operator.greater | 3 elements, int64 | 213.0 | 60.1 | 3.54× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,147.0 | 1,170.0 | 3.54× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 763.9 | 215.5 | 3.55× faster |
| Contour: assign row | 40 × 2, float64 | 152.5 | 43.0 | 3.55× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,124.0 | 1,162.5 | 3.55× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 715.5 | 201.5 | 3.55× faster |
| vstack | 1,024 elements | 1,329.2 | 374.3 | 3.55× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 530.5 | 149.2 | 3.55× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 527.7 | 148.4 | 3.56× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 47,589.7 | 13,385.2 | 3.56× faster |
| Contour: add row in-place | 31 × 3, float64 | 445.0 | 125.0 | 3.56× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 110,966.7 | 31,166.7 | 3.56× faster |
| Output reuse: any | 512 × 3, float64 | 4,200.0 | 1,179.0 | 3.56× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,107.0 | 1,432.5 | 3.57× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,657.9 | 464.9 | 3.57× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 804.5 | 225.5 | 3.57× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,563.6 | 3,518.2 | 3.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,281.0 | 2,038.1 | 3.57× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 262,010.3 | 73,340.3 | 3.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 477.3 | 133.6 | 3.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 623.4 | 174.2 | 3.58× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 714.0 | 199.5 | 3.58× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,104.5 | 866.5 | 3.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,150.0 | 600.0 | 3.58× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 1,791.7 | 500.0 | 3.58× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 111,100.0 | 31,000.0 | 3.58× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 262,050.3 | 73,102.8 | 3.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 2,912.3 | 812.3 | 3.59× faster |
| Arguments: searchsorted right | 512 elements | 610.0 | 170.0 | 3.59× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,342.0 | 374.0 | 3.59× faster |
| integer operator.less | 3 elements, int64 | 215.7 | 60.1 | 3.59× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 627.3 | 174.6 | 3.59× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,360.0 | 1,770.0 | 3.59× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 628.9 | 175.0 | 3.59× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,433.3 | 1,233.3 | 3.59× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 697.5 | 194.0 | 3.60× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 253,360.2 | 70,440.0 | 3.60× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,227.0 | 4,231.5 | 3.60× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,114.8 | 865.3 | 3.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 538.7 | 149.6 | 3.60× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,473.0 | 409.0 | 3.60× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 261,583.0 | 72,611.0 | 3.60× faster |
| int64 | scalar 1,024 | 174.0 | 48.2 | 3.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 7,423.8 | 2,057.1 | 3.61× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 31,166.7 | 8,633.3 | 3.61× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,737.5 | 6,850.0 | 3.61× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 12,400.0 | 3,433.3 | 3.61× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 3,612.5 | 1,000.0 | 3.61× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,492.0 | 413.0 | 3.61× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,068.8 | 1,124.3 | 3.62× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,041.5 | 4,430.5 | 3.62× faster |
| integer operator.less equal | 3 elements, int64 | 217.4 | 60.0 | 3.62× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,206.0 | 333.0 | 3.62× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 818.5 | 226.0 | 3.62× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 261,743.0 | 72,193.0 | 3.63× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 2,852.3 | 786.2 | 3.63× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 804.0 | 221.5 | 3.63× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 261,292.3 | 71,981.0 | 3.63× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,690.9 | 3,490.9 | 3.64× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,034.0 | 559.3 | 3.64× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 113,966.7 | 31,333.3 | 3.64× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 530.1 | 145.7 | 3.64× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,646.2 | 452.3 | 3.64× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 252,520.0 | 69,380.0 | 3.64× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,672.7 | 3,481.8 | 3.64× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 262,789.0 | 72,193.0 | 3.64× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,051.0 | 838.0 | 3.64× faster |
| distance | 1,024 elements | 1,402.5 | 385.2 | 3.64× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 24,600.0 | 6,750.0 | 3.64× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 550.0 | 150.8 | 3.65× faster |
| Output reuse: argmax | 8 × 3, float64 | 433.2 | 118.7 | 3.65× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,825.0 | 6,800.0 | 3.65× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 802.0 | 219.5 | 3.65× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 80,900.0 | 22,133.3 | 3.66× faster |
| rollaxis | 1 × 3 | 349.2 | 95.5 | 3.66× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,412.0 | 386.0 | 3.66× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 3,612.5 | 987.5 | 3.66× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 24,925.0 | 6,812.5 | 3.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,300.0 | 5,275.0 | 3.66× faster |
| ix | 3 elements | 1,189.8 | 325.0 | 3.66× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 1,808.3 | 493.7 | 3.66× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,151.2 | 860.2 | 3.66× faster |
| logical not | 1,024 elements | 596.5 | 162.8 | 3.66× faster |
| integer operator.greater equal | 3 elements, int64 | 215.3 | 58.7 | 3.67× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 880.0 | 240.0 | 3.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 260,740.0 | 71,060.0 | 3.67× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 261,917.3 | 71,375.5 | 3.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 566.4 | 154.3 | 3.67× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 24,962.5 | 6,800.0 | 3.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 1,963.7 | 534.8 | 3.67× faster |
| eye | 32 × 32 | 852.0 | 232.0 | 3.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 483.6 | 131.6 | 3.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 516.8 | 140.6 | 3.68× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 24,875.0 | 6,762.5 | 3.68× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 262,870.8 | 71,448.8 | 3.68× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 399,258.3 | 108,505.5 | 3.68× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 539.1 | 146.5 | 3.68× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,550.0 | 5,312.5 | 3.68× faster |
| Contour: add row in-place | 32 × 3, float64 | 456.5 | 124.0 | 3.68× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,512.3 | 410.8 | 3.68× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,223.8 | 1,961.9 | 3.68× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 648.5 | 176.0 | 3.68× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,352.4 | 1,181.0 | 3.69× faster |
| Arguments: full dtype | 8 × 3, int64 | 454.3 | 123.3 | 3.69× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 2,852.3 | 773.8 | 3.69× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 54,633.3 | 14,800.0 | 3.69× faster |
| Contour: column slice add | 40 × 2, float64 | 487.5 | 132.0 | 3.69× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 841.0 | 227.5 | 3.70× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,342.0 | 363.0 | 3.70× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 519.9 | 140.6 | 3.70× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,052.7 | 825.0 | 3.70× faster |
| Output reuse: prod | 512 × 3, float64 | 3,681.3 | 994.7 | 3.70× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 794,260.2 | 214,620.0 | 3.70× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 25,075.0 | 6,775.0 | 3.70× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 558.6 | 150.8 | 3.70× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,260.0 | 340.0 | 3.71× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 583.0 | 157.2 | 3.71× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 486.7 | 131.3 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 530.1 | 142.6 | 3.72× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 802,400.0 | 215,720.0 | 3.72× faster |
| Output reuse: argmin | 8 × 3, float64 | 467.8 | 125.7 | 3.72× faster |
| Contour: multiply row | 31 × 3, float64 | 493.0 | 132.5 | 3.72× faster |
| Output reuse: add | 8 × 3, float64 | 296.0 | 79.5 | 3.72× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 194,677.0 | 52,274.0 | 3.72× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,025.3 | 812.0 | 3.73× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,471.4 | 2,004.8 | 3.73× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 13,937.0 | 3,737.5 | 3.73× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,153.0 | 845.0 | 3.73× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 308,326.7 | 82,620.2 | 3.73× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 25,012.5 | 6,700.0 | 3.73× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 557.4 | 149.2 | 3.74× faster |
| nonzero | 1,024 elements | 1,899.7 | 508.5 | 3.74× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,044.5 | 814.2 | 3.74× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 482.4 | 128.9 | 3.74× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,528.0 | 408.0 | 3.75× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,145.0 | 572.5 | 3.75× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 194,697.3 | 51,961.3 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 506.6 | 135.2 | 3.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,154.7 | 841.5 | 3.75× faster |
| Output reuse: maximum | 8 × 3, float64 | 296.5 | 79.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 555.9 | 148.0 | 3.75× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,061.5 | 814.5 | 3.76× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,168.0 | 842.5 | 3.76× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,783.5 | 3,399.5 | 3.76× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 2,410.0 | 640.5 | 3.76× faster |
| Output reuse: remainder | 8 × 3, float64 | 434.7 | 115.5 | 3.76× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 486.7 | 129.3 | 3.76× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,352.0 | 359.0 | 3.77× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,660.3 | 51,902.0 | 3.77× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,752.6 | 464.9 | 3.77× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 27,510.0 | 7,297.0 | 3.77× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 481.6 | 127.7 | 3.77× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 598.4 | 158.6 | 3.77× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,224.0 | 1,649.0 | 3.77× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 5,725.7 | 1,516.2 | 3.78× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 11,974.6 | 3,170.3 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,100.0 | 1,350.0 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 2,801.5 | 741.5 | 3.78× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,000.0 | 1,852.4 | 3.78× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 38,200.0 | 10,100.0 | 3.78× faster |
| Output reuse: fmax | 8 × 3, float64 | 301.8 | 79.7 | 3.78× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 27,479.5 | 7,259.0 | 3.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,856.2 | 490.2 | 3.79× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 1,871.5 | 493.7 | 3.79× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 196,097.5 | 51,722.0 | 3.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,867.6 | 492.6 | 3.79× faster |
| dot | 1,024 elements | 636.5 | 167.8 | 3.79× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 1,858.2 | 489.8 | 3.79× faster |
| Output reuse: subtract | 8 × 3, float64 | 302.8 | 79.8 | 3.80× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 55,466.7 | 14,600.0 | 3.80× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 2,764.6 | 727.7 | 3.80× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 2,566.7 | 675.0 | 3.80× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 2,846.5 | 747.7 | 3.81× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,213.4 | 318.6 | 3.81× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,181.0 | 834.7 | 3.81× faster |
| Output reuse: floor divide | 8 × 3, float64 | 436.5 | 114.5 | 3.81× faster |
| Output reuse: copysign | 8 × 3, float64 | 301.3 | 79.0 | 3.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,864.1 | 488.3 | 3.82× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 1,868.4 | 489.1 | 3.82× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,215.8 | 317.5 | 3.83× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,907.2 | 1,020.5 | 3.83× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 31,033.3 | 8,100.0 | 3.83× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 529.7 | 138.3 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,450.0 | 900.0 | 3.83× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 359.4 | 93.7 | 3.83× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 2,807.7 | 732.3 | 3.83× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,217.5 | 317.5 | 3.83× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 2,952.0 | 769.7 | 3.84× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 31,066.7 | 8,100.0 | 3.84× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 2,558.3 | 666.7 | 3.84× faster |
| Output reuse: divide | 8 × 3, float64 | 319.5 | 83.2 | 3.84× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,000.0 | 260.0 | 3.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 482.4 | 125.4 | 3.85× faster |
| Contour: flatnonzero sparse | 2,048 elements | 809.3 | 210.3 | 3.85× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,142.2 | 816.5 | 3.85× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 24,587.5 | 6,387.5 | 3.85× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,332.0 | 346.0 | 3.85× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 18,437.5 | 4,787.5 | 3.85× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,006.2 | 520.8 | 3.85× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,038.7 | 269.5 | 3.85× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,236.1 | 320.6 | 3.86× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 282,280.0 | 73,200.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 2,809.1 | 727.3 | 3.86× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,237.2 | 836.7 | 3.87× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 565.2 | 146.1 | 3.87× faster |
| Output reuse: fmin | 8 × 3, float64 | 313.5 | 81.0 | 3.87× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,503.0 | 388.0 | 3.87× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 141,033.3 | 36,400.0 | 3.87× faster |
| Output reuse: all | 512 × 3, float64 | 4,455.5 | 1,149.5 | 3.88× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 31,400.0 | 8,100.0 | 3.88× faster |
| eye | 2 × 2 | 591.8 | 152.5 | 3.88× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 357.8 | 92.2 | 3.88× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 253,233.3 | 65,233.3 | 3.88× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 121,933.3 | 31,400.0 | 3.88× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 141,366.7 | 36,400.0 | 3.88× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 1,961.5 | 505.0 | 3.88× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 121,066.7 | 31,166.7 | 3.88× faster |
| Output reuse: multiply | 8 × 3, float64 | 312.8 | 80.5 | 3.89× faster |
| unique: return counts | 512 elements | 5,595.0 | 1,440.0 | 3.89× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,158.8 | 812.7 | 3.89× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 341,880.0 | 87,960.0 | 3.89× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,646,300.0 | 423,320.0 | 3.89× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,219.6 | 313.4 | 3.89× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 252,433.3 | 64,866.7 | 3.89× faster |
| Contour: add row in-place | 47 × 2, float64 | 483.0 | 124.0 | 3.90× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,842.2 | 986.2 | 3.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 557.0 | 143.0 | 3.90× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 31,333.3 | 8,033.3 | 3.90× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 283,160.0 | 72,560.0 | 3.90× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,070.5 | 786.7 | 3.90× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 2,736.4 | 700.0 | 3.91× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 53,333.3 | 13,633.3 | 3.91× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 122,035.3 | 31,180.5 | 3.91× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 18,450.0 | 4,712.5 | 3.92× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,558.0 | 5,250.0 | 3.92× faster |
| Arguments: diff order axis | 8 × 3, float64 | 1,845.0 | 471.0 | 3.92× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 759.8 | 193.8 | 3.92× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 53,466.7 | 13,633.3 | 3.92× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,044.8 | 521.2 | 3.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,035.0 | 773.5 | 3.92× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 121,983.3 | 31,086.2 | 3.92× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,090.7 | 787.3 | 3.93× faster |
| Contour: add row in-place | 36 × 2, float64 | 453.5 | 115.5 | 3.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 5,900.0 | 1,500.0 | 3.93× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,467.0 | 1,642.5 | 3.94× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,050.5 | 774.7 | 3.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 15,087.0 | 3,830.5 | 3.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,218.8 | 563.3 | 3.94× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 278,030.7 | 70,523.8 | 3.94× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 6,453.0 | 1,633.0 | 3.95× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 289,940.0 | 73,340.0 | 3.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,350.0 | 1,100.0 | 3.95× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 511.3 | 129.3 | 3.95× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,523.5 | 385.0 | 3.96× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 364.8 | 92.2 | 3.96× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 364.8 | 92.2 | 3.96× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,082.5 | 778.2 | 3.96× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 14,136.5 | 3,566.5 | 3.96× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 13,500.0 | 3,400.0 | 3.97× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,497.0 | 377.0 | 3.97× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 493.4 | 124.2 | 3.97× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 14,155.0 | 3,561.5 | 3.97× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,629.3 | 660.5 | 3.98× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 2,994.3 | 751.5 | 3.98× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,903.5 | 979.0 | 3.99× faster |
| Arguments: full like dtype | 8 × 3, int64 | 569.5 | 142.8 | 3.99× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,030.5 | 759.2 | 3.99× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 12,792.8 | 3,200.5 | 4.00× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,081.5 | 770.8 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 880.0 | 220.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,208.5 | 1,802.0 | 4.00× faster |
| Arguments: index range | 512 × 3, float64 | 15,740.0 | 3,930.0 | 4.01× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,443.0 | 360.0 | 4.01× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 363.3 | 90.6 | 4.01× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,092.5 | 771.2 | 4.01× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 429.7 | 107.1 | 4.01× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 566.8 | 141.0 | 4.02× faster |
| sum method: out | 8 × 4 × 3, float64 | 965.0 | 240.0 | 4.02× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 12,805.9 | 3,184.6 | 4.02× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 14,776.0 | 3,672.0 | 4.02× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 364.8 | 90.6 | 4.03× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 12,807.3 | 3,180.4 | 4.03× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 28,402.0 | 7,051.5 | 4.03× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,506.2 | 373.8 | 4.03× faster |
| Contour: multiply row | 36 × 2, float64 | 512.0 | 127.0 | 4.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,500.0 | 3,100.0 | 4.03× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 1,934.0 | 479.5 | 4.03× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,319.0 | 1,814.3 | 4.03× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 443.2 | 109.9 | 4.03× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 251,233.3 | 62,266.7 | 4.03× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,182.5 | 293.0 | 4.04× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,877.8 | 960.8 | 4.04× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,445.0 | 5,064.0 | 4.04× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 524.2 | 129.7 | 4.04× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,084.0 | 762.3 | 4.05× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 9,670.0 | 2,390.0 | 4.05× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,036.2 | 503.2 | 4.05× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 252,200.0 | 62,300.0 | 4.05× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,093.5 | 1,750.5 | 4.05× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 541.4 | 133.6 | 4.05× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,416.0 | 349.0 | 4.06× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 548.4 | 135.2 | 4.06× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 434.1 | 106.9 | 4.06× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 245,209.3 | 60,316.8 | 4.07× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,109.7 | 764.3 | 4.07× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 12,914.8 | 3,173.7 | 4.07× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 6,653.5 | 1,634.5 | 4.07× faster |
| zeros like: dtype=int | 8 elements | 570.0 | 140.0 | 4.07× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,710.0 | 420.0 | 4.07× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 486.7 | 119.5 | 4.07× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,609.0 | 395.0 | 4.07× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 2,964.6 | 727.7 | 4.07× faster |
| argsort | 3 elements, non-monotonic | 564.2 | 138.5 | 4.07× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 28,361.0 | 6,959.5 | 4.08× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 7,376.2 | 1,809.5 | 4.08× faster |
| 2D vector addition | indexed row, tuple as left operand | 435.9 | 106.9 | 4.08× faster |
| repeat | 1,024 elements | 1,512.5 | 371.0 | 4.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,650.0 | 650.0 | 4.08× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,431.5 | 351.0 | 4.08× faster |
| Array method: max | 3 elements | 300.9 | 73.8 | 4.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,650.0 | 3,100.0 | 4.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 448.2 | 109.8 | 4.08× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 2,987.3 | 732.0 | 4.08× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 14,654.5 | 3,590.9 | 4.08× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,441.0 | 353.0 | 4.08× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 8,430.0 | 2,065.0 | 4.08× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 243,551.3 | 59,633.0 | 4.08× faster |
| Output reuse: round | 8 × 3, float64 | 486.5 | 119.0 | 4.09× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,113.3 | 272.3 | 4.09× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,385.5 | 1,561.0 | 4.09× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 244,298.0 | 59,715.0 | 4.09× faster |
| 3D vector addition | indexed row, tuple as left operand | 451.7 | 110.2 | 4.10× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 244,065.0 | 59,523.5 | 4.10× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,510.0 | 368.0 | 4.10× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,580.0 | 385.0 | 4.10× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,039.7 | 740.2 | 4.11× faster |
| normalize | 1,024 elements | 1,523.5 | 371.0 | 4.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 438.5 | 106.6 | 4.12× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,008.0 | 487.8 | 4.12× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,093,940.0 | 265,620.0 | 4.12× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,733,760.0 | 420,920.0 | 4.12× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 51,546.5 | 12,510.3 | 4.12× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,071.0 | 1,473.0 | 4.12× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,690.0 | 410.0 | 4.12× faster |
| vecdot | 3 elements | 411.3 | 99.8 | 4.12× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,529.2 | 370.8 | 4.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,800.0 | 3,100.0 | 4.13× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,518.5 | 367.7 | 4.13× faster |
| Array method: min | 3 elements | 299.2 | 72.4 | 4.13× faster |
| flatnonzero | 3 elements | 607.3 | 147.0 | 4.13× faster |
| Arguments: identity dtype | 8 × 8, int64 | 902.7 | 218.5 | 4.13× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 3,512.5 | 850.0 | 4.13× faster |
| Output reuse: minimum | 8 × 3, float64 | 330.7 | 80.0 | 4.13× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 2,000.0 | 483.3 | 4.14× faster |
| Arguments: isclose atol | 512 × 3, float64 | 8,450.0 | 2,040.0 | 4.14× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 194,596.8 | 46,977.0 | 4.14× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,249,380.2 | 542,940.0 | 4.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 1,714.1 | 413.7 | 4.14× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 196,024.6 | 47,301.2 | 4.14× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,793.7 | 432.8 | 4.14× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,922.5 | 704.7 | 4.15× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 21,063.0 | 5,078.4 | 4.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,152.7 | 518.8 | 4.15× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 196,814.9 | 47,365.0 | 4.16× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 1,795.7 | 432.0 | 4.16× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,101.6 | 505.5 | 4.16× faster |
| Arguments: ones like shape | 8 × 3, float64 | 605.0 | 145.5 | 4.16× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 1,843.7 | 443.4 | 4.16× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 1,796.9 | 432.0 | 4.16× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,554.5 | 3,018.2 | 4.16× faster |
| inner | 1,024 elements | 741.5 | 178.3 | 4.16× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 453.8 | 109.1 | 4.16× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,125.7 | 270.5 | 4.16× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,048.0 | 732.3 | 4.16× faster |
| array equal | 3 elements | 650.5 | 156.2 | 4.16× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 620.5 | 149.0 | 4.16× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,000.0 | 2,400.0 | 4.17× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,207.2 | 289.7 | 4.17× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 25,375.0 | 6,087.5 | 4.17× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 439.3 | 105.3 | 4.17× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,209.3 | 289.7 | 4.17× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,016.2 | 722.5 | 4.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,805.5 | 432.4 | 4.18× faster |
| 3D vector addition | indexed row, tuple as right operand | 459.8 | 110.1 | 4.18× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 2,981.0 | 713.5 | 4.18× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 442.0 | 105.7 | 4.18× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 8,535.0 | 2,040.0 | 4.18× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,216.5 | 290.7 | 4.18× faster |
| Array method: sum | 3 elements | 297.2 | 71.0 | 4.19× faster |
| Output reuse: equal | 8 × 3, float64 | 302.5 | 72.3 | 4.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 616.8 | 147.3 | 4.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 458.3 | 109.4 | 4.19× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,089,980.2 | 260,080.0 | 4.19× faster |
| Output reuse: greater equal | 8 × 3, float64 | 303.0 | 72.2 | 4.19× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,536.1 | 46,610.0 | 4.20× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 442.5 | 105.5 | 4.20× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 197,143.8 | 46,977.5 | 4.20× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,969.3 | 46,662.3 | 4.20× faster |
| squared length | 1,024 elements | 667.5 | 158.9 | 4.20× faster |
| Output reuse: right shift | 8 × 3, int64 | 355.0 | 84.5 | 4.20× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 454.5 | 108.1 | 4.20× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,015.3 | 717.3 | 4.20× faster |
| 2D vector addition | indexed row, tuple as right operand | 447.4 | 106.4 | 4.20× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 195,789.3 | 46,533.5 | 4.21× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,100.0 | 2,400.0 | 4.21× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,100.0 | 2,400.0 | 4.21× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,100.0 | 2,400.0 | 4.21× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,206.2 | 286.6 | 4.21× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 195,573.8 | 46,445.7 | 4.21× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,562.5 | 46,417.2 | 4.21× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 196,372.3 | 46,604.8 | 4.21× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 970.0 | 230.0 | 4.22× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,926.3 | 693.7 | 4.22× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 2,566.7 | 608.3 | 4.22× faster |
| integer operator.not equal | 3 elements, int64 | 234.2 | 55.4 | 4.22× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,601,820.0 | 378,940.2 | 4.23× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 941.8 | 222.8 | 4.23× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 461.1 | 109.0 | 4.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,120.5 | 737.0 | 4.23× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 1,830.1 | 432.0 | 4.24× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,220.5 | 760.0 | 4.24× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 36,486.5 | 8,605.5 | 4.24× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,520.0 | 43,982.3 | 4.24× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 196,383.4 | 46,281.0 | 4.24× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,276,460.0 | 536,480.0 | 4.24× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,407.5 | 44,162.8 | 4.24× faster |
| repeat | 3 elements | 490.2 | 115.5 | 4.24× faster |
| Contour: add row in-place | 48 × 2, float64 | 526.5 | 124.0 | 4.25× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,685.5 | 44,201.8 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 850.0 | 200.0 | 4.25× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,836.8 | 43,949.5 | 4.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 641.0 | 150.8 | 4.25× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,049.8 | 481.0 | 4.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,790.0 | 420.0 | 4.26× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,836.3 | 430.9 | 4.26× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 1,863.3 | 437.1 | 4.26× faster |
| 2D vector cross product | pre-existing rows | 247.5 | 58.0 | 4.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,800.0 | 3,000.0 | 4.27× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,114.1 | 2,839.1 | 4.27× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,750.0 | 410.0 | 4.27× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,475.4 | 345.6 | 4.27× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 1,898.8 | 444.7 | 4.27× faster |
| Array method: any | 3 elements | 586.0 | 137.3 | 4.27× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,740.0 | 1,110.0 | 4.27× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 121,707.8 | 28,470.5 | 4.27× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,004.8 | 45,612.3 | 4.28× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,623.5 | 3,654.0 | 4.28× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 121,992.8 | 28,498.8 | 4.28× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 1,961.7 | 458.2 | 4.28× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,092.5 | 722.3 | 4.28× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 739.0 | 172.5 | 4.28× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,938.5 | 685.8 | 4.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 2,985.5 | 696.5 | 4.29× faster |
| cumsum | 1,024 elements | 3,609.2 | 841.2 | 4.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,300.0 | 2,400.0 | 4.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,300.0 | 2,400.0 | 4.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,300.0 | 2,400.0 | 4.29× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 405,461.0 | 94,444.0 | 4.29× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,520.8 | 354.2 | 4.29× faster |
| Output reuse: less | 8 × 3, float64 | 310.0 | 72.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,122.9 | 260.4 | 4.31× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 638.7 | 148.0 | 4.31× faster |
| flatnonzero | 1,024 elements | 2,230.7 | 516.8 | 4.32× faster |
| Output reuse: greater | 8 × 3, float64 | 307.7 | 71.2 | 4.32× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,218.0 | 975.8 | 4.32× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 2,558.3 | 591.7 | 4.32× faster |
| Arguments: full like shape | 8 × 3, float64 | 627.5 | 145.0 | 4.33× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 122,591.5 | 28,321.3 | 4.33× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 203,460.0 | 47,000.0 | 4.33× faster |
| integer divide | 1,024 elements, int64 | 1,048.7 | 242.2 | 4.33× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,148.7 | 265.2 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,400.0 | 2,400.0 | 4.33× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,547.0 | 357.0 | 4.33× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,128.1 | 2,798.4 | 4.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 1,860.2 | 428.9 | 4.34× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 122,116.3 | 28,134.8 | 4.34× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,217.5 | 280.4 | 4.34× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 2,845.5 | 654.5 | 4.35× faster |
| integer true divide | 1,024 elements, int64 | 1,058.0 | 243.3 | 4.35× faster |
| interp.unordered | 3 elements | 478.3 | 110.0 | 4.35× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,000.0 | 920.0 | 4.35× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,955.0 | 909.5 | 4.35× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 122,130.0 | 28,084.0 | 4.35× faster |
| ptp | 1,024 elements | 1,271.2 | 292.0 | 4.35× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,519.5 | 1,267.5 | 4.35× faster |
| Contour: add row in-place | 40 × 2, float64 | 514.0 | 118.0 | 4.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,100.0 | 1,400.0 | 4.36× faster |
| zeros like: dtype=bool | 512 elements | 610.0 | 140.0 | 4.36× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 174,903.5 | 40,116.8 | 4.36× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 627.7 | 143.8 | 4.37× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,650.6 | 42,967.7 | 4.37× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 10,810.0 | 2,475.0 | 4.37× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 175,127.8 | 40,095.0 | 4.37× faster |
| Array protocol: repr | 1,024 int64 elements | 12,033.0 | 2,754.4 | 4.37× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 122,435.8 | 28,019.3 | 4.37× faster |
| Contour: multiply row | 48 × 2, float64 | 590.0 | 135.0 | 4.37× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 5,744.5 | 1,313.2 | 4.37× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,008.5 | 687.8 | 4.37× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,126.8 | 486.0 | 4.38× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 25,002.8 | 5,713.3 | 4.38× faster |
| diff | 3 elements | 970.5 | 221.7 | 4.38× faster |
| Contour: multiply row | 47 × 2, float64 | 582.5 | 133.0 | 4.38× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,153.0 | 263.0 | 4.38× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,936.5 | 669.5 | 4.39× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 215,440.0 | 49,100.0 | 4.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,492.2 | 2,844.9 | 4.39× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 1,652.4 | 376.2 | 4.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,936.5 | 667.8 | 4.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 1,977.0 | 449.2 | 4.40× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 5,863.8 | 1,332.0 | 4.40× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,135.0 | 712.0 | 4.40× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,410.0 | 320.0 | 4.41× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,500.0 | 340.0 | 4.41× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 5,897.7 | 1,336.8 | 4.41× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,255.0 | 1,190.0 | 4.42× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 355.5 | 80.5 | 4.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,132.8 | 2,746.5 | 4.42× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 1,661.9 | 376.2 | 4.42× faster |
| stack | 1,024 elements | 1,444.3 | 326.9 | 4.42× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,870.5 | 649.5 | 4.42× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 647.7 | 146.5 | 4.42× faster |
| logical and: int64 / int scalar first | 10,000 elements | 5,850.5 | 1,323.0 | 4.42× faster |
| zeros like: dtype=float | 8 elements | 575.0 | 130.0 | 4.42× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 5,913.2 | 1,336.8 | 4.42× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 359.5 | 81.3 | 4.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 11,986.3 | 2,708.2 | 4.43× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,263.9 | 285.6 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,915.5 | 658.2 | 4.43× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 486.3 | 109.8 | 4.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 359.0 | 80.8 | 4.45× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,100.0 | 1,370.5 | 4.45× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 11,972.7 | 2,685.9 | 4.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,800.0 | 1,300.0 | 4.46× faster |
| zeros like: dtype=bool | 8 elements | 580.0 | 130.0 | 4.46× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 1,933.6 | 433.2 | 4.46× faster |
| logical and: int64 / float scalar first | 10,000 elements | 5,823.0 | 1,304.2 | 4.46× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,035.9 | 232.0 | 4.46× faster |
| logical and: int64 / int scalar | 10,000 elements | 5,888.8 | 1,318.3 | 4.47× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 186,428.5 | 41,692.3 | 4.47× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,602.0 | 358.0 | 4.47× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 9,510.0 | 2,125.0 | 4.48× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,212.5 | 494.3 | 4.48× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 1,894.8 | 423.3 | 4.48× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,484.4 | 2,787.9 | 4.48× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 1,916.8 | 427.7 | 4.48× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 204,480.0 | 45,620.0 | 4.48× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 38,142.0 | 8,509.5 | 4.48× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 749.5 | 167.0 | 4.49× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 186,364.8 | 41,513.3 | 4.49× faster |
| logical and: int64 / float scalar | 10,000 elements | 5,847.8 | 1,302.3 | 4.49× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,593.5 | 800.0 | 4.49× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 906.2 | 201.5 | 4.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 1,946.9 | 432.8 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 38,247.5 | 8,499.0 | 4.50× faster |
| rad2deg | 1,024 elements | 997.6 | 221.7 | 4.50× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 5,990.8 | 1,330.7 | 4.50× faster |
| radians | 1,024 elements | 992.9 | 220.5 | 4.50× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,014.6 | 225.0 | 4.51× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 6,273.0 | 1,391.0 | 4.51× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,006.3 | 222.9 | 4.51× faster |
| Output reuse: less equal | 8 × 3, float64 | 324.3 | 71.8 | 4.52× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 206,120.0 | 45,560.0 | 4.52× faster |
| Output reuse: left shift | 8 × 3, int64 | 358.8 | 79.3 | 4.53× faster |
| identity | 32 × 32 | 1,112.0 | 245.5 | 4.53× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,405.0 | 310.0 | 4.53× faster |
| Arguments: allclose atol | 512 × 3, float64 | 9,615.0 | 2,120.0 | 4.54× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,757.8 | 387.5 | 4.54× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 1,950.0 | 429.3 | 4.54× faster |
| interp | 3 elements | 458.0 | 100.8 | 4.55× faster |
| Contour: multiply row | 40 × 2, float64 | 586.5 | 129.0 | 4.55× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 1,971.2 | 433.3 | 4.55× faster |
| deg2rad | 1,024 elements | 996.2 | 218.9 | 4.55× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,058.6 | 452.3 | 4.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,507.8 | 2,746.1 | 4.55× faster |
| argsort | 16 × 64, bool, strided axis 0 | 10,969.7 | 2,408.0 | 4.56× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,205.5 | 1,581.0 | 4.56× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,896.2 | 635.3 | 4.56× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 27,895.0 | 6,118.3 | 4.56× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 1,979.5 | 434.0 | 4.56× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 26,075.0 | 5,712.5 | 4.56× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 213,900.0 | 46,820.0 | 4.57× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,931.2 | 641.3 | 4.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| around | 3 elements | 469.7 | 102.7 | 4.57× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 787,400.0 | 172,220.0 | 4.57× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 1,962.1 | 428.5 | 4.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 4,803.1 | 1,048.4 | 4.58× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 755.7 | 164.9 | 4.58× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,949.8 | 643.5 | 4.58× faster |
| array equiv | 3 elements | 772.7 | 168.5 | 4.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 1,996.1 | 435.2 | 4.59× faster |
| vector norm: ord=1, axis=0 | 8 elements | 780.0 | 170.0 | 4.59× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 1,896.5 | 413.2 | 4.59× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 120,340.0 | 26,220.0 | 4.59× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 464.8 | 101.2 | 4.59× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 357.8 | 77.9 | 4.59× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 2,804.6 | 610.8 | 4.59× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,111.5 | 458.7 | 4.60× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 6,615.5 | 1,437.0 | 4.60× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,899.0 | 412.2 | 4.61× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,803.5 | 391.4 | 4.61× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 210,660.0 | 45,660.0 | 4.61× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 1,775.0 | 384.4 | 4.62× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 4,100.0 | 887.5 | 4.62× faster |
| inner | 3 elements | 389.8 | 84.3 | 4.63× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 22,162.0 | 4,790.5 | 4.63× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 1,980.9 | 427.3 | 4.64× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,091.4 | 235.4 | 4.64× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,061.5 | 658.8 | 4.65× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,485.0 | 965.0 | 4.65× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 893.8 | 192.3 | 4.65× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,944.3 | 633.0 | 4.65× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 2,906.2 | 624.6 | 4.65× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 1,900.0 | 408.3 | 4.65× faster |
| Output reuse: not equal | 8 × 3, float64 | 336.3 | 72.3 | 4.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,207.4 | 474.2 | 4.65× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,005.0 | 645.5 | 4.66× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,851.0 | 397.5 | 4.66× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 88,463.0 | 18,964.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,084.0 | 232.0 | 4.67× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,590.0 | 340.0 | 4.68× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,165.5 | 1,314.5 | 4.69× faster |
| operator.matmul | 1,024 elements | 731.0 | 155.5 | 4.70× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 229,440.0 | 48,800.0 | 4.70× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,013.3 | 639.8 | 4.71× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 2,827.3 | 600.0 | 4.71× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 186,456.3 | 39,565.3 | 4.71× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,032.4 | 431.3 | 4.71× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,572.0 | 39,789.7 | 4.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,604.5 | 4,158.0 | 4.71× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,679.5 | 4,173.5 | 4.72× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 187,391.5 | 39,727.5 | 4.72× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 231,680.0 | 49,060.0 | 4.72× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 1,820.7 | 385.2 | 4.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,046.5 | 432.4 | 4.73× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,580.0 | 544.6 | 4.74× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,340.0 | 705.0 | 4.74× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 26,075.0 | 5,500.0 | 4.74× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 26,137.5 | 5,512.5 | 4.74× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,565.0 | 330.0 | 4.74× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,868.8 | 39,593.3 | 4.74× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 6,766.5 | 1,426.0 | 4.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,194.9 | 39,436.5 | 4.75× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,947.0 | 39,562.7 | 4.75× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,474.6 | 39,454.2 | 4.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 351.7 | 74.0 | 4.75× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,238.0 | 39,153.3 | 4.76× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,843.8 | 39,275.3 | 4.76× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,371.8 | 39,362.8 | 4.76× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,032.8 | 39,280.5 | 4.76× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,224.1 | 39,275.7 | 4.77× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,186.0 | 39,246.5 | 4.77× faster |
| ptp | 3 elements | 1,065.5 | 223.2 | 4.77× faster |
| Arguments: ones dtype | 8 × 3, int64 | 478.5 | 100.3 | 4.77× faster |
| argmax | 1,024 elements | 762.8 | 159.8 | 4.77× faster |
| array | 1,024 elements | 16,350.0 | 3,423.5 | 4.78× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 2,964.6 | 620.0 | 4.78× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,917.0 | 400.8 | 4.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,584.6 | 540.0 | 4.79× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 26,037.5 | 5,437.5 | 4.79× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,634.8 | 550.0 | 4.79× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,642.1 | 968.4 | 4.79× faster |
| Arguments: searchsorted right | 8 elements | 486.7 | 101.5 | 4.80× faster |
| zeros like: dtype=float | 512 elements | 720.0 | 150.0 | 4.80× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,680.0 | 350.0 | 4.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,875.4 | 390.6 | 4.80× faster |
| column stack | 3 elements | 955.2 | 198.7 | 4.81× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,626.2 | 546.2 | 4.81× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 373.9 | 77.6 | 4.82× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,887.2 | 599.2 | 4.82× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,953.8 | 613.0 | 4.82× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 5,809.5 | 1,205.0 | 4.82× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 2,965.2 | 614.7 | 4.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,888.3 | 391.4 | 4.82× faster |
| full | 3 elements | 372.7 | 77.2 | 4.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,893.4 | 392.2 | 4.83× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,816.0 | 4,311.5 | 4.83× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,960.8 | 613.0 | 4.83× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,601.5 | 538.5 | 4.83× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,874.2 | 387.5 | 4.84× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 113,764.3 | 23,513.7 | 4.84× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,419.3 | 293.0 | 4.84× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 2,630.8 | 543.1 | 4.84× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,065.2 | 632.7 | 4.84× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,405.0 | 290.0 | 4.84× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,597.7 | 329.7 | 4.85× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 50,733.3 | 10,466.7 | 4.85× faster |
| meshgrid | two 32-element vectors | 6,090.3 | 1,256.3 | 4.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 608.7 | 125.2 | 4.86× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,216.0 | 250.0 | 4.86× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,841.8 | 378.0 | 4.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 372.7 | 76.4 | 4.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,932.8 | 396.1 | 4.88× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,181.0 | 242.0 | 4.88× faster |
| outer | 1,024 elements | 5,995.7 | 1,227.8 | 4.88× faster |
| identity | 2 × 2 | 817.0 | 167.2 | 4.88× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,422.0 | 291.0 | 4.89× faster |
| indices | 32 × 32 | 1,996.7 | 408.5 | 4.89× faster |
| full like | 3 elements | 468.2 | 95.7 | 4.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,385.5 | 487.5 | 4.89× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 29,587.8 | 6,039.8 | 4.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,800.0 | 2,000.0 | 4.90× faster |
| moveaxis | 16 × 64 | 1,290.7 | 263.0 | 4.91× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,917.0 | 389.8 | 4.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,894.5 | 385.2 | 4.92× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,388.3 | 485.2 | 4.92× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,629.8 | 940.4 | 4.92× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,216.0 | 450.0 | 4.92× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 180,297.5 | 36,606.0 | 4.93× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,550.0 | 720.0 | 4.93× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,801.8 | 973.7 | 4.93× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 114,334.0 | 23,160.0 | 4.94× faster |
| 2D vector subtraction | existing row, tuple as left operand | 364.3 | 73.8 | 4.94× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 656.6 | 132.8 | 4.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,939.5 | 392.2 | 4.95× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,272,000.0 | 257,140.0 | 4.95× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 1,824.8 | 368.7 | 4.95× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,942.5 | 796.5 | 4.95× faster |
| linspace: dtype=int64 | 512 samples | 3,170.0 | 640.0 | 4.95× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,028.8 | 409.5 | 4.95× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,098.5 | 5,669.0 | 4.96× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 25,162.5 | 5,075.0 | 4.96× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 18,100.0 | 3,650.0 | 4.96× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,796.8 | 362.3 | 4.96× faster |
| zeros like: dtype=int | 512 elements | 720.0 | 145.0 | 4.97× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,750.9 | 956.1 | 4.97× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 422,620.0 | 84,960.0 | 4.97× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 179,952.5 | 36,158.5 | 4.98× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,583.0 | 1,523.5 | 4.98× faster |
| Output reuse: radians | 512 × 3, float64 | 1,371.5 | 275.0 | 4.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,250.5 | 651.5 | 4.99× faster |
| take | 3 elements | 520.3 | 104.2 | 4.99× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 18,225.0 | 3,650.0 | 4.99× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,319.0 | 35,308.3 | 4.99× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,373.5 | 275.0 | 4.99× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,594.7 | 919.3 | 5.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,650.0 | 330.0 | 5.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,500.0 | 1,700.0 | 5.00× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,208.0 | 35,157.0 | 5.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,050.0 | 2,000.0 | 5.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,800.0 | 1,950.0 | 5.03× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,200.0 | 35,035.0 | 5.03× faster |
| matmul | 1,024 elements | 855.3 | 169.8 | 5.04× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 363.9 | 72.2 | 5.04× faster |
| 3D vector addition | existing row, tuple as left operand | 382.5 | 75.8 | 5.04× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 12,300.5 | 2,434.8 | 5.05× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 180,257.3 | 35,678.5 | 5.05× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 177,187.5 | 34,999.3 | 5.06× faster |
| searchsorted | 3 elements | 443.0 | 87.5 | 5.06× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,649.1 | 917.5 | 5.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,173.8 | 428.9 | 5.07× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 7,047.5 | 1,390.5 | 5.07× faster |
| 2D vector addition | existing row, tuple as right operand | 369.4 | 72.8 | 5.07× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 380.9 | 75.0 | 5.08× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 181,334.3 | 35,718.0 | 5.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 650.0 | 5.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,234.5 | 637.0 | 5.08× faster |
| remainder | 1,024 elements | 7,281.7 | 1,432.7 | 5.08× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,959.8 | 582.3 | 5.08× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,757.9 | 935.1 | 5.09× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,687.7 | 921.1 | 5.09× faster |
| mod | 1,024 elements | 8,556.3 | 1,677.6 | 5.10× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,221.1 | 435.2 | 5.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 970.0 | 190.0 | 5.11× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,129.0 | 221.0 | 5.11× faster |
| Arguments: index range | 8 × 3, float64 | 1,024.7 | 200.5 | 5.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,555.9 | 500.0 | 5.11× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,809.3 | 744.7 | 5.11× faster |
| floor divide | 1,024 elements | 7,282.3 | 1,423.6 | 5.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,280.1 | 444.9 | 5.12× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,115.0 | 995.0 | 5.14× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 10,530.8 | 2,048.3 | 5.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,339.8 | 649.5 | 5.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,750.0 | 1,700.0 | 5.15× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 203,700.0 | 39,540.0 | 5.15× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,227.0 | 430.5 | 5.17× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,185.0 | 1,001.8 | 5.18× faster |
| Output reuse: sum | 512 × 3, float64 | 4,295.5 | 829.5 | 5.18× faster |
| moveaxis | 1 × 3 | 1,289.7 | 249.0 | 5.18× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 4,754.4 | 917.5 | 5.18× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 2,752.3 | 530.8 | 5.19× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 12,256.3 | 2,362.9 | 5.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 367.1 | 70.7 | 5.19× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,893.8 | 365.0 | 5.19× faster |
| Contour: bound column add | 40 × 2, float64 | 275.0 | 53.0 | 5.19× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 194,220.0 | 37,380.0 | 5.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 386.3 | 74.3 | 5.20× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,219,000.0 | 234,580.0 | 5.20× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,133,700.0 | 218,160.0 | 5.20× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,687.7 | 901.8 | 5.20× faster |
| Arguments: flip axis | 512 × 3, float64 | 780.0 | 150.0 | 5.20× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,138,860.0 | 218,720.0 | 5.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,500.0 | 2,400.0 | 5.21× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 26,062.5 | 5,000.0 | 5.21× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,310.0 | 251.0 | 5.22× faster |
| round | 3 elements | 472.7 | 90.5 | 5.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,258.2 | 432.0 | 5.23× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,366.5 | 644.0 | 5.23× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,242.5 | 811.5 | 5.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,251.2 | 430.5 | 5.23× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 373,360.0 | 71,380.0 | 5.23× faster |
| coplanar: integer points | 10,000 elements | 64,026.5 | 12,225.2 | 5.24× faster |
| Arguments: unique options | 512 elements | 13,030.0 | 2,485.0 | 5.24× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 12,459.8 | 2,374.2 | 5.25× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 24,700.0 | 4,700.0 | 5.26× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 12,230.5 | 2,326.2 | 5.26× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 12,495.7 | 2,374.2 | 5.26× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,282.0 | 433.2 | 5.27× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 2,933.8 | 556.9 | 5.27× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 54,100.0 | 10,266.7 | 5.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,650.0 | 2,400.0 | 5.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,700.0 | 1,650.0 | 5.27× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,554.4 | 294.7 | 5.27× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 192,920.0 | 36,560.0 | 5.28× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,142.1 | 973.7 | 5.28× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 3D vector subtraction | existing row, tuple as left operand | 401.1 | 75.8 | 5.29× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,178.7 | 222.8 | 5.29× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,224.0 | 231.0 | 5.30× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,283.2 | 430.5 | 5.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,500.0 | 1,600.0 | 5.31× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 53,666.7 | 10,100.0 | 5.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,100.0 | 1,900.0 | 5.32× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 12,232.8 | 2,296.1 | 5.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,386.8 | 635.5 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,800.0 | 2,400.0 | 5.33× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,228.0 | 230.0 | 5.34× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,351.0 | 253.0 | 5.34× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 114,518.3 | 21,444.5 | 5.34× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 2,835.4 | 530.8 | 5.34× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,310.0 | 245.0 | 5.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,310.9 | 432.0 | 5.35× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,531,120.2 | 473,160.0 | 5.35× faster |
| 2D vector addition | existing row, tuple as left operand | 398.0 | 74.4 | 5.35× faster |
| degrees | 1,024 elements | 1,164.3 | 217.3 | 5.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 115,860.5 | 21,620.0 | 5.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,900.0 | 2,400.0 | 5.38× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,329,820.0 | 433,380.0 | 5.38× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 596.8 | 111.0 | 5.38× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 2,835.4 | 526.2 | 5.39× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 176,762.9 | 32,790.2 | 5.39× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 12,203.5 | 2,262.1 | 5.39× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,518,060.2 | 466,120.0 | 5.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,332.4 | 431.6 | 5.40× faster |
| unique: return index, return counts, return inverse | 512 elements | 13,510.0 | 2,500.0 | 5.40× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 193,020.0 | 35,700.0 | 5.41× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 12,204.7 | 2,253.1 | 5.42× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 114,545.3 | 21,135.2 | 5.42× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 4,647.4 | 856.1 | 5.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 12,234.8 | 2,253.5 | 5.43× faster |
| Arguments: argsort descending | 8 × 3, float64 | 924.5 | 170.0 | 5.44× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,509.5 | 645.0 | 5.44× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,520.0 | 830.0 | 5.45× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 12,505.5 | 2,296.1 | 5.45× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 115,196.0 | 21,149.0 | 5.45× faster |
| Output reuse: remainder | 512 × 3, float64 | 10,938.0 | 2,007.7 | 5.45× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 29,762.5 | 5,462.5 | 5.45× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,336,500.0 | 428,620.0 | 5.45× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 175,570.5 | 32,183.0 | 5.46× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 14,992.5 | 2,748.0 | 5.46× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,989.0 | 32,427.3 | 5.46× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 193,900.0 | 35,480.0 | 5.47× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 8,095.2 | 1,481.0 | 5.47× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 937.5 | 171.5 | 5.47× faster |
| Output reuse: floor divide | 512 × 3, float64 | 10,908.2 | 1,995.0 | 5.47× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,596.5 | 840.4 | 5.47× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,298.0 | 237.0 | 5.48× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 175,860.0 | 32,105.3 | 5.48× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,260.0 | 230.0 | 5.48× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 176,324.3 | 32,172.5 | 5.48× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 177,808.5 | 32,441.5 | 5.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,791.2 | 32,255.2 | 5.48× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 29,762.5 | 5,425.0 | 5.49× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,562.0 | 648.5 | 5.49× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,762.8 | 32,174.3 | 5.49× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 39,445.5 | 7,179.5 | 5.49× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 176,183.0 | 32,054.3 | 5.50× faster |
| mean: empty rows | 576 elements | 3,197.2 | 581.5 | 5.50× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 116,232.0 | 21,137.0 | 5.50× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 39,568.0 | 7,192.0 | 5.50× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 115,383.5 | 20,968.5 | 5.50× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 175,466.5 | 31,871.2 | 5.51× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 6,876.2 | 1,247.6 | 5.51× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,047.6 | 1,276.2 | 5.52× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 114,016.8 | 20,643.2 | 5.52× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,126.3 | 928.1 | 5.52× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 25,625.0 | 4,637.5 | 5.53× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 832,358.3 | 150,520.5 | 5.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 176,626.6 | 31,917.0 | 5.53× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 20,153.5 | 3,637.0 | 5.54× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,698.5 | 667.0 | 5.54× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,621.1 | 833.3 | 5.55× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,689.5 | 845.6 | 5.55× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 205,260.0 | 36,960.0 | 5.55× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,000.0 | 900.0 | 5.56× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,224,860.2 | 220,460.0 | 5.56× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,673.5 | 31,789.5 | 5.56× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 20,022.0 | 3,601.5 | 5.56× faster |
| integer operator.matmul | 3 elements, int64 | 377.4 | 67.8 | 5.56× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 203,260.0 | 36,480.0 | 5.57× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,316.0 | 236.0 | 5.58× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,188.0 | 213.0 | 5.58× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 6,938.1 | 1,242.9 | 5.58× faster |
| vstack | 3 elements | 982.5 | 176.0 | 5.58× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 54,000.0 | 9,666.7 | 5.59× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 435,700.0 | 77,960.0 | 5.59× faster |
| Arguments: interp period | 512 elements | 9,250.0 | 1,655.0 | 5.59× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,777.2 | 852.6 | 5.60× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 1,658.8 | 295.7 | 5.61× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 8,200.0 | 1,461.9 | 5.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 7,038.1 | 1,252.4 | 5.62× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 8,028.6 | 1,428.6 | 5.62× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 271,524.8 | 48,224.5 | 5.63× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 6,866.7 | 1,219.0 | 5.63× faster |
| tile | 1,024 elements | 1,620.0 | 287.5 | 5.63× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 1,832.0 | 324.7 | 5.64× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 4,671.9 | 828.1 | 5.64× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,262.5 | 223.8 | 5.64× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 1,662.9 | 294.5 | 5.65× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 17,950.0 | 3,175.0 | 5.65× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 205,440.0 | 36,300.0 | 5.66× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,360.0 | 240.0 | 5.67× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 6,723.8 | 1,185.7 | 5.67× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 6,728.6 | 1,185.7 | 5.67× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 6,728.6 | 1,185.7 | 5.67× faster |
| 3D vector subtraction | existing row, tuple as right operand | 382.7 | 67.4 | 5.68× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,318.0 | 232.0 | 5.68× faster |
| argmin | 1,024 elements | 763.3 | 134.3 | 5.69× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,759.6 | 836.8 | 5.69× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 113,327.3 | 19,921.2 | 5.69× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,663.2 | 819.3 | 5.69× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 6,723.8 | 1,181.0 | 5.69× faster |
| 2D vector subtraction | existing row, tuple as right operand | 368.3 | 64.6 | 5.70× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,682.5 | 821.1 | 5.70× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,360.0 | 238.0 | 5.71× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,315.0 | 230.0 | 5.72× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,506.0 | 263.3 | 5.72× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,150.0 | 900.0 | 5.72× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,242.5 | 739.0 | 5.74× faster |
| Array method: any | 1,024 elements | 700.0 | 121.7 | 5.75× faster |
| Output reuse: mean | 512 × 3, float64 | 5,193.8 | 903.3 | 5.75× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 10,591.0 | 1,840.2 | 5.76× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 42,468.0 | 7,378.5 | 5.76× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,415.8 | 245.3 | 5.77× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 17,837.5 | 3,087.5 | 5.78× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 4,660.8 | 805.8 | 5.78× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 52,100.0 | 9,000.0 | 5.79× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,194.5 | 724.5 | 5.79× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,229.5 | 212.3 | 5.79× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 171,377.8 | 29,560.5 | 5.80× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 5,414.0 | 933.0 | 5.80× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 113,590.8 | 19,564.0 | 5.81× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 170,814.5 | 29,417.0 | 5.81× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,258.0 | 216.0 | 5.82× faster |
| all | 1,024 elements | 1,002.6 | 172.0 | 5.83× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,400.0 | 240.0 | 5.83× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 18,275.0 | 3,125.0 | 5.85× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 42,378.0 | 7,231.5 | 5.86× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 5,650.0 | 963.5 | 5.86× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,647.4 | 791.2 | 5.87× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,587.7 | 780.7 | 5.88× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 1,878.8 | 319.2 | 5.88× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,363.0 | 741.0 | 5.89× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,280.1 | 216.8 | 5.90× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,504.5 | 1,269.5 | 5.91× faster |
| Output reuse: std | 512 × 3, float64 | 13,428.5 | 2,268.7 | 5.92× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 170,628.5 | 28,822.8 | 5.92× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 171,494.8 | 28,949.0 | 5.92× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,000.0 | 1,350.0 | 5.93× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,612.3 | 777.2 | 5.93× faster |
| broadcast shapes | 1,024 elements | 696.0 | 117.3 | 5.94× faster |
| linalg.norm | 1,024 elements | 901.2 | 151.8 | 5.94× faster |
| interp.unordered | 1,024 elements | 38,663.0 | 6,511.0 | 5.94× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,030.0 | 510.0 | 5.94× faster |
| random.randint | 1,024 elements | 7,477.0 | 1,256.0 | 5.95× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,733.3 | 794.7 | 5.96× faster |
| cross | 1,024 × 3 | 12,864.5 | 2,159.3 | 5.96× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 997.0 | 167.2 | 5.96× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 159,394.3 | 26,720.7 | 5.97× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 18,812.5 | 3,150.0 | 5.97× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,375.0 | 230.0 | 5.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,640.8 | 608.0 | 5.99× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 5,531.0 | 921.5 | 6.00× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 83,260.0 | 13,860.0 | 6.01× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 28,600.0 | 4,760.0 | 6.01× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,175.0 | 3,187.5 | 6.02× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,025.7 | 170.5 | 6.02× faster |
| broadcast shapes | 3 elements | 688.2 | 114.3 | 6.02× faster |
| Arguments: split axis | 512 × 3, float64 | 2,840.0 | 470.0 | 6.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,100.0 | 1,500.0 | 6.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,100.0 | 1,500.0 | 6.07× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,240.8 | 204.3 | 6.07× faster |
| Output reuse: isneginf | 512 × 3, float64 | 997.0 | 164.0 | 6.08× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 21,775.0 | 3,578.5 | 6.08× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,775.0 | 620.0 | 6.09× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 55,500.0 | 9,100.0 | 6.10× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 21,764.5 | 3,560.0 | 6.11× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,603.5 | 750.9 | 6.13× faster |
| matmul | 3 elements | 375.2 | 61.1 | 6.14× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,174.5 | 354.0 | 6.14× faster |
| argwhere | 1,024 elements | 3,026.6 | 492.6 | 6.14× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,805.5 | 619.0 | 6.15× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,474.0 | 239.7 | 6.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,300.0 | 1,350.0 | 6.15× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,190.8 | 518.7 | 6.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,000.0 | 1,300.0 | 6.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,000.0 | 1,300.0 | 6.15× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,025.0 | 3,087.5 | 6.16× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,550.0 | 900.0 | 6.17× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,332.0 | 216.0 | 6.17× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 54,300.0 | 8,800.0 | 6.17× faster |
| isclose | 1,024 elements | 8,614.8 | 1,394.5 | 6.18× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 202,080.0 | 32,700.0 | 6.18× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,233.6 | 199.2 | 6.19× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 54,300.0 | 8,766.7 | 6.19× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,240.0 | 200.0 | 6.20× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 17,050.0 | 2,750.0 | 6.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,455.0 | 2,170.0 | 6.20× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 7,380.0 | 1,190.0 | 6.20× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,755.5 | 605.5 | 6.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,525.0 | 2,180.0 | 6.20× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 17,025.0 | 2,737.5 | 6.22× faster |
| integer true divide | 3 elements, int64 | 450.8 | 72.4 | 6.22× faster |
| Output reuse: var | 512 × 3, float64 | 13,085.0 | 2,102.3 | 6.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,100.0 | 1,300.0 | 6.23× faster |
| Arguments: std correction | 512 × 3, float64 | 13,660.0 | 2,190.0 | 6.24× faster |
| integer divide | 3 elements, int64 | 447.8 | 71.6 | 6.26× faster |
| expand dims | 1,024 elements | 785.8 | 125.5 | 6.26× faster |
| operator.matmul | 3 elements | 364.7 | 58.3 | 6.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,400.0 | 1,500.0 | 6.27× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 7,170.1 | 1,140.0 | 6.29× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,900.0 | 2,050.0 | 6.29× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 7,175.0 | 1,140.0 | 6.29× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 348.5 | 55.2 | 6.31× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 17,037.5 | 2,700.0 | 6.31× faster |
| Output reuse: stack | 8 × 3, float64 | 1,199.8 | 189.2 | 6.34× faster |
| Array method: mean | 1,024 elements | 1,246.5 | 196.5 | 6.34× faster |
| outer | 3 elements | 842.2 | 132.3 | 6.37× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 347.8 | 54.5 | 6.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,300.0 | 1,300.0 | 6.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,300.0 | 1,300.0 | 6.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,300.0 | 1,300.0 | 6.38× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,905.0 | 2,020.0 | 6.39× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 5,842.5 | 914.5 | 6.39× faster |
| Output reuse: stack | 512 × 3, float64 | 4,268.7 | 667.5 | 6.40× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 17,350.0 | 2,712.5 | 6.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 1,912.9 | 298.8 | 6.40× faster |
| broadcast to | 3 elements | 1,153.0 | 179.7 | 6.41× faster |
| isneginf | 1,024 elements | 971.0 | 150.8 | 6.44× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,800.0 | 900.0 | 6.44× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,350.0 | 1,450.0 | 6.45× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 50,300.0 | 7,800.0 | 6.45× faster |
| linspace: dtype=bool | 512 samples | 2,840.0 | 440.0 | 6.45× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,400.7 | 217.0 | 6.46× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,333.0 | 206.5 | 6.46× faster |
| linspace: subnormal scalar endpoints | 512 samples | 2,970.0 | 460.0 | 6.46× faster |
| ones | 3 elements | 441.7 | 68.4 | 6.46× faster |
| ones like | 3 elements | 552.8 | 85.5 | 6.46× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 50,066.7 | 7,733.3 | 6.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 50,100.0 | 7,733.3 | 6.48× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,940.4 | 761.4 | 6.49× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 201,940.0 | 31,120.0 | 6.49× faster |
| allclose | 1,024 elements | 9,506.0 | 1,462.7 | 6.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,200.0 | 800.0 | 6.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,100.0 | 1,400.0 | 6.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 800.0 | 6.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 50,066.7 | 7,700.0 | 6.50× faster |
| Arguments: var correction | 512 × 3, float64 | 13,240.0 | 2,035.0 | 6.51× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,467.3 | 224.2 | 6.54× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,440.0 | 220.0 | 6.55× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,420.5 | 216.7 | 6.55× faster |
| broadcast to | 1,024 elements | 1,156.2 | 176.3 | 6.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,200.0 | 1,400.0 | 6.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 1,647.3 | 250.4 | 6.58× faster |
| Output reuse: sum | 8 × 3, float64 | 946.7 | 143.7 | 6.59× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 4,160.0 | 630.0 | 6.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,847.5 | 582.5 | 6.61× faster |
| unique: return index | 8 elements | 2,250.0 | 340.0 | 6.62× faster |
| Output reuse: clip | 8 × 3, float64 | 1,049.0 | 158.2 | 6.63× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,434.2 | 215.3 | 6.66× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 107,975.5 | 16,175.3 | 6.68× faster |
| hstack | 3 elements | 707.5 | 106.0 | 6.68× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 21,880.0 | 3,270.0 | 6.69× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,032.8 | 153.9 | 6.71× faster |
| sum | 1,024 elements | 844.9 | 125.9 | 6.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,400.0 | 1,400.0 | 6.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,400.0 | 1,400.0 | 6.71× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 975.0 | 145.0 | 6.72× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,164.7 | 470.0 | 6.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 947.3 | 140.2 | 6.75× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,578.0 | 677.0 | 6.76× faster |
| Arguments: array split axis | 512 × 3, float64 | 2,640.0 | 390.0 | 6.77× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,044.2 | 154.3 | 6.77× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 108,670.5 | 16,048.8 | 6.77× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 24,988.3 | 3,690.0 | 6.77× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,240.0 | 330.0 | 6.79× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,327.2 | 489.2 | 6.80× faster |
| integer operator.true divide | 3 elements, int64 | 444.0 | 65.2 | 6.81× faster |
| zeros like | 1,024 elements | 703.6 | 103.1 | 6.82× faster |
| Output reuse: all | 8 × 3, float64 | 894.2 | 131.0 | 6.83× faster |
| clip | 3 elements | 1,047.9 | 153.4 | 6.83× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,577.0 | 669.5 | 6.84× faster |
| sort | 16 × 64, bool, strided axis 0 | 10,363.8 | 1,515.5 | 6.84× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 764.2 | 111.8 | 6.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,500.0 | 800.0 | 6.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 800.0 | 6.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,500.0 | 800.0 | 6.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 800.0 | 6.88× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,342.8 | 486.0 | 6.88× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 224,080.0 | 32,540.0 | 6.89× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 998.5 | 144.8 | 6.90× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,060.5 | 588.5 | 6.90× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 860.8 | 124.5 | 6.91× faster |
| logical and: int64 / float scalar | 576 elements | 909.5 | 131.5 | 6.92× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,057.0 | 586.0 | 6.92× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 105,756.3 | 15,226.0 | 6.95× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,216.5 | 607.0 | 6.95× faster |
| logical and: int64 / float scalar first | 576 elements | 903.5 | 130.0 | 6.95× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,502.8 | 503.8 | 6.95× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,054.3 | 151.6 | 6.96× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 106,270.3 | 15,234.0 | 6.98× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 8,970.5 | 1,284.5 | 6.98× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,024.2 | 146.5 | 6.99× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 22,785.0 | 3,250.0 | 7.01× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,151.5 | 591.5 | 7.02× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 1,670.7 | 237.5 | 7.03× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 24,520.0 | 3,485.0 | 7.04× faster |
| linspace: dtype=int64 | 8 samples | 2,570.0 | 365.0 | 7.04× faster |
| meshgrid | two 3-element vectors | 5,482.7 | 778.5 | 7.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,008.6 | 285.2 | 7.04× faster |
| Arguments: tile reps | 8 × 3, float64 | 1,639.7 | 232.5 | 7.05× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,546.3 | 218.2 | 7.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,700.0 | 800.0 | 7.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,700.0 | 800.0 | 7.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 800.0 | 7.13× faster |
| amin | 1,024 elements | 770.6 | 107.8 | 7.15× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,821.3 | 394.3 | 7.16× faster |
| amax | 1,024 elements | 773.3 | 107.8 | 7.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,017.6 | 141.8 | 7.18× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,220.0 | 170.0 | 7.18× faster |
| argmin | 3 elements | 496.0 | 69.0 | 7.19× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,108.2 | 153.9 | 7.20× faster |
| Arguments: split axis | 8 × 3, float64 | 2,988.8 | 414.2 | 7.21× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,704.5 | 513.0 | 7.22× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,290.5 | 592.0 | 7.25× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 728.8 | 100.5 | 7.25× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 237,540.0 | 32,720.0 | 7.26× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,176.8 | 850.0 | 7.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| logical and: int64 / int scalar | 576 elements | 937.3 | 128.5 | 7.29× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,213.0 | 440.5 | 7.29× faster |
| Array method: all | 3 elements | 487.9 | 66.8 | 7.30× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 23,980.0 | 3,280.0 | 7.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,850.0 | 800.0 | 7.31× faster |
| Output reuse: any | 8 × 3, float64 | 909.3 | 124.2 | 7.32× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 27,155.0 | 3,705.0 | 7.33× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 3,390.5 | 461.9 | 7.34× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,707.8 | 504.5 | 7.35× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 256,560.0 | 34,900.0 | 7.35× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,026.2 | 139.5 | 7.36× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,324.8 | 451.8 | 7.36× faster |
| logical and: int64 / int scalar first | 576 elements | 944.0 | 128.0 | 7.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,900.0 | 800.0 | 7.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,900.0 | 800.0 | 7.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,900.0 | 800.0 | 7.38× faster |
| diagflat | 32 elements | 2,248.0 | 304.7 | 7.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,108.2 | 150.0 | 7.39× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 3,925.0 | 530.0 | 7.41× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,780.0 | 240.0 | 7.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,020.7 | 272.0 | 7.43× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,288.5 | 576.5 | 7.44× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 27,515.0 | 3,690.0 | 7.46× faster |
| indices | 2 × 2 | 1,347.2 | 180.2 | 7.47× faster |
| Arguments: flip axis | 8 × 3, float64 | 802.3 | 107.3 | 7.48× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,348.8 | 447.5 | 7.48× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,370.0 | 3,250.0 | 7.50× faster |
| linspace: dtype=bool | 8 samples | 2,400.0 | 320.0 | 7.50× faster |
| linspace: endpoint=False | 512 samples | 2,250.0 | 300.0 | 7.50× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,365.8 | 182.0 | 7.50× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 106,568.5 | 14,194.7 | 7.51× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,573.5 | 209.0 | 7.53× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 106,159.5 | 14,068.3 | 7.55× faster |
| dot | 3 elements | 284.2 | 37.6 | 7.56× faster |
| Array method: mean | 3 elements | 1,031.5 | 136.2 | 7.57× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 105,996.3 | 13,996.2 | 7.57× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 106,848.3 | 14,098.5 | 7.58× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 239,760.0 | 31,620.0 | 7.58× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 106,300.0 | 14,018.5 | 7.58× faster |
| cumsum | 3 elements | 747.5 | 98.5 | 7.59× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 1,900.0 | 250.0 | 7.60× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,510.0 | 330.0 | 7.61× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 3,661.9 | 481.0 | 7.61× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,255.8 | 164.7 | 7.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,100.0 | 800.0 | 7.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,100.0 | 800.0 | 7.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,100.0 | 800.0 | 7.63× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,715.0 | 880.0 | 7.63× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,035.0 | 3,275.0 | 7.64× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,378.8 | 180.2 | 7.65× faster |
| Output reuse: isneginf | 8 × 3, float64 | 608.0 | 79.2 | 7.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,039.1 | 135.2 | 7.69× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,770.0 | 230.0 | 7.70× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,025.0 | 3,250.0 | 7.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,400.0 | 700.0 | 7.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,400.0 | 700.0 | 7.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,400.0 | 700.0 | 7.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 700.0 | 7.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,400.0 | 700.0 | 7.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 700.0 | 7.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 700.0 | 7.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 700.0 | 7.71× faster |
| split | 1,024 elements | 3,461.8 | 447.2 | 7.74× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,404.5 | 439.8 | 7.74× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,563.1 | 330.8 | 7.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,200.0 | 800.0 | 7.75× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,465.0 | 3,280.0 | 7.76× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 107,063.0 | 13,758.3 | 7.78× faster |
| expand dims | 3 elements | 786.5 | 101.0 | 7.79× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 25,130.0 | 3,220.0 | 7.80× faster |
| 2D vector dot product | pre-existing rows | 290.1 | 37.1 | 7.83× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,480.0 | 3,250.0 | 7.84× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,698.8 | 471.5 | 7.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 700.0 | 7.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 700.0 | 7.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 700.0 | 7.86× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,578.5 | 327.7 | 7.87× faster |
| argmax | 3 elements | 533.2 | 67.5 | 7.90× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,237.5 | 156.5 | 7.91× faster |
| Output reuse: logical xor | 8 × 3, float64 | 742.2 | 93.8 | 7.92× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,333.0 | 294.3 | 7.93× faster |
| isneginf | 3 elements | 656.5 | 82.8 | 7.93× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,635.2 | 456.8 | 7.96× faster |
| isposinf | 1,024 elements | 1,194.8 | 149.7 | 7.98× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,424.2 | 178.0 | 8.00× faster |
| linspace: retstep=True | 512 samples | 2,410.0 | 300.0 | 8.03× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,597.0 | 447.5 | 8.04× faster |
| array split | 1,024 elements | 3,213.5 | 399.7 | 8.04× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,576.0 | 195.7 | 8.05× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,473.5 | 182.5 | 8.07× faster |
| fabs | 1,024 elements | 1,809.3 | 224.0 | 8.08× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,146.5 | 141.5 | 8.10× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,017.8 | 493.8 | 8.14× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,654.0 | 449.0 | 8.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,700.0 | 700.0 | 8.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,700.0 | 700.0 | 8.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,700.0 | 700.0 | 8.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,700.0 | 700.0 | 8.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,700.0 | 700.0 | 8.14× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,417.0 | 665.0 | 8.15× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,424.2 | 665.3 | 8.15× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,329.5 | 163.0 | 8.16× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,403.0 | 662.0 | 8.16× faster |
| prod | 3 elements | 719.0 | 88.0 | 8.17× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 5,160.0 | 630.0 | 8.19× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,498.5 | 423.3 | 8.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,800.0 | 700.0 | 8.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,800.0 | 700.0 | 8.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,800.0 | 700.0 | 8.29× faster |
| 3D vector squared length | pre-existing rows | 320.1 | 38.6 | 8.29× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,249.5 | 150.5 | 8.30× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,394.3 | 649.2 | 8.31× faster |
| determinant | 3 × 3 | 1,077.2 | 129.6 | 8.31× faster |
| random.uniform | 3 elements | 950.5 | 114.3 | 8.32× faster |
| 2D vector squared length | pre-existing rows | 319.9 | 38.0 | 8.41× faster |
| Arguments: size axis | 512 × 3, float64 | 1,010.0 | 120.0 | 8.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,900.0 | 700.0 | 8.43× faster |
| 3D vector dot product | pre-existing rows | 314.6 | 37.3 | 8.44× faster |
| squared length | 3 elements | 325.7 | 38.6 | 8.44× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,233.2 | 145.7 | 8.46× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,160.0 | 255.0 | 8.47× faster |
| Output reuse: prod | 8 × 3, float64 | 925.0 | 108.7 | 8.51× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,676.0 | 430.7 | 8.53× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 30,543.0 | 3,569.0 | 8.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 700.0 | 8.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,000.0 | 700.0 | 8.57× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,109.8 | 477.7 | 8.60× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 61,291.5 | 7,113.5 | 8.62× faster |
| mean method: out | 8 × 4 × 3, float64 | 1,810.0 | 210.0 | 8.62× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,080.0 | 240.0 | 8.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 10,575.0 | 1,220.0 | 8.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 27,030.0 | 3,100.0 | 8.72× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,853,420.0 | 212,400.0 | 8.73× faster |
| linspace: endpoint=False | 8 samples | 1,920.0 | 220.0 | 8.73× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,723,520.0 | 423,180.0 | 8.80× faster |
| stack | 3 elements | 1,030.9 | 116.7 | 8.84× faster |
| Output reuse: logical and | 8 × 3, float64 | 746.0 | 83.5 | 8.93× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,055.0 | 230.0 | 8.93× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,453.8 | 162.5 | 8.95× faster |
| linspace: dtype=float64 | 512 samples | 2,600.0 | 290.0 | 8.97× faster |
| linspace | 1,024 elements | 2,646.3 | 294.3 | 8.99× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 3,841.0 | 426.7 | 9.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,225.0 | 3,135.0 | 9.00× faster |
| linspace: retstep=True | 8 samples | 2,075.0 | 230.0 | 9.02× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 9,157.1 | 1,014.3 | 9.03× faster |
| roll | 1,024 elements | 3,104.0 | 343.2 | 9.04× faster |
| Arguments: array split axis | 8 × 3, float64 | 2,712.0 | 299.8 | 9.05× faster |
| zeros like | 3 elements | 514.7 | 56.7 | 9.08× faster |
| diagflat | 3 elements | 1,921.2 | 211.5 | 9.08× faster |
| split | 3 elements | 2,848.0 | 313.2 | 9.09× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 1,647.0 | 181.0 | 9.10× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,498.5 | 164.2 | 9.12× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,957.3 | 433.8 | 9.12× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 9,914.3 | 1,085.7 | 9.13× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 28,595.1 | 3,130.0 | 9.14× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 28,590.0 | 3,125.0 | 9.15× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,246.8 | 136.0 | 9.17× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,467.8 | 590.2 | 9.26× faster |
| array split | 3 elements | 2,659.0 | 286.3 | 9.29× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,316.7 | 141.5 | 9.31× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,019.3 | 109.2 | 9.33× faster |
| Output reuse: cumsum | 8 × 3, float64 | 924.0 | 99.0 | 9.33× faster |
| Output reuse: amin | 8 × 3, float64 | 1,040.3 | 111.0 | 9.37× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,529.7 | 269.5 | 9.39× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,844.2 | 619.0 | 9.44× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 937.8 | 99.3 | 9.45× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 23,733.3 | 2,500.0 | 9.49× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 983.5 | 103.0 | 9.55× faster |
| Output reuse: cumprod | 8 × 3, float64 | 917.8 | 96.0 | 9.56× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,415.0 | 146.5 | 9.66× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,535.5 | 158.5 | 9.69× faster |
| cumprod | 3 elements | 672.2 | 69.2 | 9.72× faster |
| mean | 1,024 elements | 1,436.5 | 147.2 | 9.76× faster |
| any | 3 elements | 865.5 | 88.5 | 9.78× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,345.0 | 2,590.0 | 9.79× faster |
| Output reuse: logical or | 8 × 3, float64 | 760.3 | 77.2 | 9.84× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,070.0 | 210.0 | 9.86× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 23,666.7 | 2,400.0 | 9.86× faster |
| isposinf | 3 elements | 809.5 | 82.0 | 9.87× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 5,200.5 | 523.5 | 9.93× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,235.0 | 2,540.0 | 9.94× faster |
| Arguments: interp period | 8 elements | 4,689.3 | 471.2 | 9.95× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,114.5 | 512.0 | 9.99× faster |
| Output reuse: amax | 8 × 3, float64 | 960.5 | 96.0 | 10.01× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 25,970.0 | 2,590.0 | 10.03× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 36,266.5 | 3,611.5 | 10.04× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 5,430.5 | 540.0 | 10.06× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 72,283.0 | 7,179.5 | 10.07× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 47,809.7 | 4,738.0 | 10.09× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 78,471.5 | 7,763.8 | 10.11× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,186,660.0 | 215,640.0 | 10.14× faster |
| mean function: out | 512 × 4 × 3, float64 | 25,760.0 | 2,540.0 | 10.14× faster |
| linspace: dtype=float64 | 8 samples | 2,240.0 | 220.0 | 10.18× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,082.0 | 495.7 | 10.25× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,260.0 | 220.0 | 10.27× faster |
| interp.periodic | 3 elements | 4,387.7 | 426.8 | 10.28× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,082.5 | 493.2 | 10.30× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,138.8 | 498.3 | 10.31× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,354,660.2 | 421,480.0 | 10.33× faster |
| nanmax | 1,024 elements, finite/NaN | 1,583.5 | 153.2 | 10.33× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,018.0 | 98.5 | 10.34× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 102,078.5 | 9,869.2 | 10.34× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 101,565.5 | 9,773.7 | 10.39× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 210,620.0 | 20,160.0 | 10.45× faster |
| amax | 3 elements | 676.8 | 64.7 | 10.46× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 3,810.3 | 361.8 | 10.53× faster |
| amin | 3 elements | 683.8 | 64.2 | 10.65× faster |
| Output reuse: isposinf | 8 × 3, float64 | 772.8 | 72.5 | 10.66× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,763.5 | 165.0 | 10.69× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 5,768.5 | 535.0 | 10.78× faster |
| tile | 3 elements | 1,328.2 | 122.3 | 10.87× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 190,605.0 | 17,486.8 | 10.90× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 191,640.8 | 17,556.5 | 10.92× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 191,295.8 | 17,496.3 | 10.93× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 191,538.8 | 17,492.8 | 10.95× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 2,580.0 | 235.0 | 10.98× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 23,530.0 | 2,140.0 | 11.00× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,118.2 | 189.5 | 11.18× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 6,050.1 | 540.0 | 11.20× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 72,233.3 | 6,433.3 | 11.23× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 196,627.0 | 17,359.3 | 11.33× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 5,887.0 | 518.0 | 11.36× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 24,325.0 | 2,140.0 | 11.37× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 197,515.5 | 17,351.5 | 11.38× faster |
| Arguments: unique equal nan | 8 elements | 3,844.5 | 337.3 | 11.40× faster |
| 3D vector length (norm) | pre-existing rows | 528.5 | 46.3 | 11.41× faster |
| nanmin | 1,024 elements, finite/NaN | 1,563.0 | 136.5 | 11.45× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 206,820.0 | 18,040.0 | 11.46× faster |
| squared distance | 3 elements | 522.9 | 45.6 | 11.47× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,525.0 | 220.0 | 11.48× faster |
| sum function: out | 512 × 4 × 3, float64 | 23,970.0 | 2,085.0 | 11.50× faster |
| Output reuse: ptp | 512 × 3, float64 | 14,313.2 | 1,244.2 | 11.50× faster |
| argwhere | 3 elements | 1,098.0 | 95.4 | 11.51× faster |
| sum | 3 elements | 699.6 | 60.7 | 11.53× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 74,233.3 | 6,433.3 | 11.54× faster |
| 3D vector squared distance | pre-existing rows | 522.1 | 45.2 | 11.55× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,359.8 | 463.2 | 11.57× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,850.2 | 677.5 | 11.59× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 340,495.3 | 29,339.5 | 11.61× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 346,745.3 | 29,858.0 | 11.61× faster |
| roll | 3 elements | 2,808.5 | 241.5 | 11.63× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 14,310.0 | 1,230.0 | 11.63× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 14,240.0 | 1,220.0 | 11.67× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 340,866.5 | 29,188.8 | 11.68× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 347,961.8 | 29,548.3 | 11.78× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,891.5 | 160.0 | 11.82× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,851.2 | 1,256.2 | 11.82× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 209,197.0 | 17,599.7 | 11.89× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 208,685.3 | 17,509.3 | 11.92× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 240,960.0 | 20,200.0 | 11.93× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,852.7 | 656.0 | 11.97× faster |
| linalg.norm | 3 elements | 562.5 | 46.8 | 12.03× faster |
| 2D vector squared distance | pre-existing rows | 519.5 | 43.1 | 12.06× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 211,647.3 | 17,450.5 | 12.13× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 212,731.3 | 17,505.0 | 12.15× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,505.1 | 2,080.0 | 12.26× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 6,747.6 | 547.6 | 12.32× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 6,709.5 | 542.9 | 12.36× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 7,820.0 | 630.0 | 12.41× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 224,934.3 | 17,903.0 | 12.56× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 219,125.0 | 17,430.0 | 12.57× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 7,950.0 | 630.0 | 12.62× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 219,769.5 | 17,410.0 | 12.62× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,363.3 | 107.5 | 12.68× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,509.8 | 433.7 | 12.70× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 225,374.0 | 17,738.3 | 12.71× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 373,260.5 | 29,143.0 | 12.81× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 372,779.0 | 29,098.0 | 12.81× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 226,995.5 | 17,716.0 | 12.81× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 20,382.8 | 1,588.8 | 12.83× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 226,570.5 | 17,616.0 | 12.86× faster |
| sum | 16,384 values, packed bool | 6,605.3 | 512.2 | 12.89× faster |
| 3D vector distance | pre-existing rows | 855.9 | 65.4 | 13.09× faster |
| distance | 3 elements | 869.4 | 66.3 | 13.11× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,110.5 | 84.3 | 13.18× faster |
| linspace: subnormal scalar endpoints | 8 samples | 2,510.0 | 190.0 | 13.21× faster |
| unique: axis=0, return counts | 512 × 2 | 110,220.0 | 8,190.0 | 13.46× faster |
| linspace | 3 elements | 1,998.0 | 148.3 | 13.48× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 238,115.8 | 17,346.5 | 13.73× faster |
| nanmin | 3 elements, finite/NaN | 1,438.2 | 104.8 | 13.73× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 239,494.3 | 17,432.8 | 13.74× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 88,271.2 | 6,419.2 | 13.75× faster |
| 2D vector distance | pre-existing rows | 861.5 | 62.6 | 13.77× faster |
| Arguments: size axis | 8 × 3, float64 | 1,059.2 | 76.7 | 13.80× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,299.7 | 238.8 | 13.82× faster |
| var | 1,024 elements | 4,725.2 | 337.5 | 14.00× faster |
| unique: return counts | 8 elements | 3,785.0 | 270.0 | 14.02× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 243,020.0 | 17,260.0 | 14.08× faster |
| unique: axis=0, return index | 512 × 2 | 114,980.1 | 8,160.0 | 14.09× faster |
| nanmax | 3 elements, finite/NaN | 1,426.5 | 101.0 | 14.12× faster |
| any | 1,024 elements | 1,061.7 | 75.0 | 14.16× faster |
| random.randint | 3 elements | 1,981.3 | 139.2 | 14.23× faster |
| all | 3 elements | 844.8 | 59.4 | 14.23× faster |
| 2D vector length (norm) | pre-existing rows | 642.2 | 45.1 | 14.26× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 121,550.1 | 8,440.0 | 14.40× faster |
| isclose | 16 × 16, strided int64, broadcast column | 9,453.8 | 648.0 | 14.59× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 18,140.0 | 1,240.0 | 14.63× faster |
| mean | 3 elements | 1,271.2 | 86.8 | 14.65× faster |
| unique: return index, return counts, return inverse | 8 elements | 6,650.0 | 440.0 | 15.11× faster |
| normalize | 3 elements | 920.2 | 60.7 | 15.15× faster |
| std | 1,024 elements | 5,024.5 | 330.8 | 15.19× faster |
| isclose | 16 × 16, strided float64, broadcast column | 9,101.5 | 587.5 | 15.49× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,307.7 | 148.7 | 15.51× faster |
| 2D vector normalization | pre-existing rows | 936.7 | 59.6 | 15.73× faster |
| Output reuse: mean | 8 × 3, float64 | 1,724.0 | 109.3 | 15.78× faster |
| 3D vector normalization | pre-existing rows | 961.0 | 60.4 | 15.91× faster |
| sum | 128 values, packed bool | 925.2 | 58.0 | 15.95× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 51,700.0 | 3,240.0 | 15.96× faster |
| allclose | 16 × 16, strided float64, broadcast column | 10,278.5 | 642.0 | 16.01× faster |
| Output reuse: amax | 512 × 3, float64 | 7,371.8 | 455.3 | 16.19× faster |
| linalg.det | 3 × 3 | 2,000.0 | 123.0 | 16.27× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 17,025.0 | 1,037.5 | 16.41× faster |
| Output reuse: amin | 512 × 3, float64 | 7,495.2 | 454.5 | 16.49× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 148,470.1 | 8,955.0 | 16.58× faster |
| linspace: array endpoints, axis=1 | 8 samples | 5,620.0 | 335.0 | 16.78× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 17,025.0 | 1,012.5 | 16.81× faster |
| Output reuse: var | 8 × 3, float64 | 4,266.7 | 252.0 | 16.93× faster |
| Arguments: unique options | 8 elements | 7,683.2 | 445.5 | 17.25× faster |
| Arguments: var correction | 8 × 3, float64 | 4,314.0 | 248.7 | 17.34× faster |
| linspace: array endpoints, axis=1 | 512 samples | 9,670.0 | 550.0 | 17.58× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 320,954.0 | 18,018.3 | 17.81× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 321,857.8 | 17,885.0 | 18.00× faster |
| Output reuse: std | 8 × 3, float64 | 4,588.3 | 254.3 | 18.05× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,352.0 | 240.7 | 18.08× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,305.0 | 237.7 | 18.11× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 326,425.0 | 17,891.5 | 18.24× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 328,779.8 | 18,009.0 | 18.26× faster |
| Arguments: std correction | 8 × 3, float64 | 4,584.3 | 250.0 | 18.34× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,454.7 | 133.7 | 18.35× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,551.3 | 82.5 | 18.80× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 50,066.7 | 2,633.3 | 19.01× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 50,033.3 | 2,600.0 | 19.24× faster |
| coplanar: integer points | 576 elements | 14,787.8 | 762.3 | 19.40× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 349,236.5 | 17,978.0 | 19.43× faster |
| nansum | 1,024 elements, finite/NaN | 3,759.7 | 188.8 | 19.92× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 349,369.0 | 17,538.8 | 19.92× faster |
| Array protocol: contains | 3 int64 elements | 758.6 | 37.7 | 20.14× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,197.3 | 106.5 | 20.63× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,648.5 | 223.8 | 20.78× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,612.5 | 219.2 | 21.04× faster |
| random.seed | seed value | 1,054.8 | 46.5 | 22.68× faster |
| nansum | 3 elements, finite/NaN | 1,886.5 | 82.2 | 22.94× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,191.2 | 134.8 | 23.68× faster |
| unique: axis=0, return index | 8 × 2 | 10,745.0 | 380.0 | 28.28× faster |
| unique: axis=0, return counts | 8 × 2 | 11,985.0 | 410.0 | 29.23× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 8,097.5 | 266.5 | 30.38× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 13,720.8 | 435.5 | 31.51× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 14,980.1 | 470.0 | 31.87× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 7,602.8 | 231.0 | 32.91× faster |
| Arguments: allclose atol | 8 × 3, float64 | 7,616.5 | 230.8 | 33.01× faster |
| var | 3 elements | 4,020.5 | 117.3 | 34.29× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 7,402.2 | 208.0 | 35.59× faster |
| std | 3 elements | 4,260.5 | 118.7 | 35.88× faster |
| allclose | 3 elements | 7,540.8 | 207.7 | 36.30× faster |
| unique | 3 elements | 4,500.0 | 120.8 | 37.26× faster |
| isclose | 3 elements | 6,525.8 | 171.2 | 38.11× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 6,610.7 | 173.2 | 38.16× faster |
| Arguments: isclose atol | 8 × 3, float64 | 6,655.0 | 169.8 | 39.20× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 52,639.0 | 1,053.0 | 49.99× faster |
| coplanar | 4 points | 9,942.2 | 70.7 | 140.53× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 18,998.3 | 132.0 | 143.93× faster |
| 3D vector cross product | pre-existing rows | 7,861.5 | 53.0 | 148.34× faster |
| cross | 3 elements | 7,900.8 | 53.1 | 148.75× faster |
| Array protocol: repr | 3 int64 elements | 8,720.4 | 57.5 | 151.73× faster |
| coplanar | 1,024 points | 622,548.2 | 847.3 | 734.79× faster |
| get vector math | Python setting | — | 33.9 | — |
| set vector math | Python setting | — | 28.7 | — |
| vector math | Python setting | — | 601.7 | — |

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

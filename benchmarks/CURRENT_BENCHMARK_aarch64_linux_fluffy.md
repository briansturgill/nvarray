# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-30 17:57 MST on **fred**

Transcendental math: **scalar default**

**9875 benchmark measurements** · **4936 NumPy comparisons**

nvarray faster than NumPy: **4798/4936**
Output reuse at or above 2.0× NumPy: **855/1372**
Median nvarray vs NumPy: **2.68× faster** · Average nvarray vs NumPy: **3.79× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 11,372.0 | 29,515.0 | 2.60× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 17,631.8 | 44,818.0 | 2.54× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,800.0 | 26,940.0 | 2.10× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 183.0 | 381.5 | 2.08× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,460.0 | 25,320.0 | 2.03× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,800.0 | 25,780.0 | 2.01× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,820.0 | 25,440.0 | 1.98× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,020.0 | 25,640.0 | 1.97× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 230.0 | 440.0 | 1.91× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,540.0 | 22,840.0 | 1.82× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 4,493.8 | 8,079.3 | 1.80× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 4,532.4 | 8,016.3 | 1.77× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,740.0 | 22,420.0 | 1.76× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,220.0 | 24,420.0 | 1.72× slower |
| interp **NumPy wins** | 1,024 elements | 2,878.0 | 4,760.5 | 1.65× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,259.8 | 2,072.0 | 1.64× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 4,419.2 | 7,188.8 | 1.63× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 4,621.2 | 7,227.6 | 1.56× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,240.0 | 16,540.0 | 1.47× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,980.0 | 17,020.0 | 1.42× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,680.0 | 16,420.0 | 1.41× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,540.0 | 16,220.0 | 1.41× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,440.0 | 17,420.0 | 1.40× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,460.0 | 17,260.0 | 1.39× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 1,852.5 | 2,543.2 | 1.37× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,900.0 | 16,320.0 | 1.37× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,011.4 | 1,382.3 | 1.37× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,420.0 | 16,820.0 | 1.35× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,027.0 | 1,379.6 | 1.34× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 6,100.0 | 1.33× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,380.0 | 16,360.0 | 1.32× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 1,835.0 | 2,415.0 | 1.32× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,300.0 | 4,300.0 | 1.30× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,300.0 | 17,220.0 | 1.29× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,120.0 | 18,160.0 | 1.29× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,100.0 | 16,840.0 | 1.29× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 34,140.0 | 43,720.0 | 1.28× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,840.0 | 16,420.0 | 1.28× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,080.0 | 16,720.0 | 1.28× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,980.0 | 15,240.0 | 1.27× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,040.0 | 19,100.0 | 1.27× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,960.0 | 16,440.0 | 1.27× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,100.0 | 17,660.0 | 1.25× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,820.0 | 18,560.0 | 1.25× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 2,055.0 | 2,570.0 | 1.25× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 4,500.0 | 1.25× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,920.0 | 14,900.0 | 1.25× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,780.0 | 18,420.0 | 1.25× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,680.0 | 17,000.0 | 1.24× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,059.8 | 17,460.0 | 1.24× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,720.0 | 14,520.0 | 1.24× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 40,820.0 | 50,560.0 | 1.24× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,780.0 | 15,780.0 | 1.23× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,920.0 | 18,400.0 | 1.23× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 4,550.0 | 5,600.0 | 1.23× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,880.0 | 15,820.0 | 1.23× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,200.0 | 17,400.0 | 1.23× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 4,968.8 | 6,080.4 | 1.22× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,900.0 | 16,980.0 | 1.22× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,440.0 | 17,620.0 | 1.22× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,860.0 | 15,600.0 | 1.21× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 13,360.0 | 16,160.0 | 1.21× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 34,560.0 | 41,740.0 | 1.21× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,200.0 | 17,120.0 | 1.21× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,140.0 | 14,600.0 | 1.20× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,583.9 | 1,901.9 | 1.20× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,096.9 | 6,106.7 | 1.20× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,597.5 | 1,913.1 | 1.20× slower |
| determinant **NumPy wins** | 32 × 32 | 5,077.4 | 6,025.0 | 1.19× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 49,100.0 | 58,240.0 | 1.19× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 34,080.0 | 40,040.0 | 1.17× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 32.3 | 37.8 | 1.17× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 43,120.0 | 50,260.0 | 1.17× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 13,500.0 | 15,720.0 | 1.16× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 42,880.0 | 49,880.0 | 1.16× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 18,333.3 | 21,133.3 | 1.15× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,120.0 | 17,380.0 | 1.15× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 18,333.3 | 21,033.3 | 1.15× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 18,300.0 | 20,966.7 | 1.15× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 32.5 | 37.2 | 1.14× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,600.0 | 16,560.0 | 1.13× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 39,260.0 | 44,380.0 | 1.13× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 18,333.3 | 20,666.7 | 1.13× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 18,400.0 | 20,700.0 | 1.13× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,960.0 | 15,640.0 | 1.12× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 14,540.0 | 16,280.0 | 1.12× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 14,500.0 | 16,180.0 | 1.12× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 22,040.0 | 24,580.0 | 1.12× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 22,120.0 | 24,620.0 | 1.11× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 5,541.2 | 6,157.3 | 1.11× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 30,680.0 | 33,940.0 | 1.11× slower |
| in-place power **NumPy wins** | 1,024 elements | 1,000.0 | 1,100.0 | 1.10× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 1,255.9 | 1,374.0 | 1.09× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,700.0 | 14,960.0 | 1.09× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 1,265.3 | 1,373.0 | 1.09× slower |
| linalg.det **NumPy wins** | 32 × 32 | 5,800.0 | 6,163.7 | 1.06× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 39,500.0 | 41,940.0 | 1.06× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,100.0 | 10,700.0 | 1.06× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 127,860.0 | 134,980.0 | 1.06× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 20,100.0 | 21,160.0 | 1.05× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 371.0 | 390.0 | 1.05× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,300.0 | 10,800.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 45.8 | 47.8 | 1.04× slower |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 7,886.0 | 8,170.0 | 1.04× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 37,880.0 | 39,180.0 | 1.03× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,160.0 | 1,198.0 | 1.03× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,164.0 | 1,200.0 | 1.03× slower |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 63,184.0 | 65,116.0 | 1.03× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 23,380.0 | 24,080.0 | 1.03× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,154.0 | 1,188.0 | 1.03× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 369.0 | 379.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 46.3 | 47.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 46.3 | 47.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 46.5 | 47.8 | 1.03× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 400.0 | 410.0 | 1.02× slower |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 6,806.0 | 6,954.0 | 1.02× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 406,480.0 | 414,639.8 | 1.02× slower |
| fmin.different **NumPy wins** | 1,024 elements | 430.0 | 437.8 | 1.02× slower |
| bitwise xor: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 6,750.0 | 6,870.0 | 1.02× slower |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 51,922.0 | 52,832.0 | 1.02× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 21,740.0 | 22,060.0 | 1.01× slower |
| divide: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, float64 | 63,836.0 | 64,626.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 32.0 | 32.4 | 1.01× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,178.0 | 1,190.0 | 1.01× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 65,412.0 | 66,032.0 | 1.01× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,239.3 | 5,283.8 | 1.01× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 21,600.0 | 21,760.0 | 1.01× slower |
| divide: rank 1, same shape, in-place **NumPy wins** | 300,000, float64 | 52,624.0 | 52,960.0 | 1.01× slower |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 64,294.0 | 64,698.0 | 1.01× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 7,950.5 | 7,989.0 | 1.00× slower |
| divide: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, float64 | 64,136.0 | 64,442.0 | 1.00× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 4,781.7 | 4,803.4 | 1.00× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 8,006.0 | 8,034.0 | 1.00× slower |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 52,764.0 | 52,928.0 | 1.00× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 25,812.0 | 25,889.0 | 1.00× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 21,960.0 | 22,000.0 | 1.00× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 66,482.0 | 66,550.0 | 1.00× slower |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,100.0 | 10,100.0 | 1.00× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | 1.00× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,078.0 | 7,070.0 | 1.00× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 7,912.0 | 7,900.0 | 1.00× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,086.0 | 9,058.0 | 1.00× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,635.9 | 2,627.4 | 1.00× faster |
| tan | 1,024 elements | 3,814.0 | 3,798.0 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 30.8 | 30.7 | 1.00× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,700.0 | 21,600.0 | 1.00× faster |
| Arguments: rollaxis start | 8 × 1 × 3, float64 | 356.5 | 354.8 | 1.00× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 19,540.0 | 19,440.0 | 1.01× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 6,722.0 | 6,684.0 | 1.01× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 4,898.0 | 4,870.1 | 1.01× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 4,961.9 | 4,933.2 | 1.01× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 424,660.0 | 422,099.8 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,600.0 | 1.01× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 6,740.0 | 6,684.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 10,800.0 | 10,700.0 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,900.0 | 1.01× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 19,940.0 | 19,720.0 | 1.01× faster |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 4,913.9 | 4,857.4 | 1.01× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,258.5 | 7,173.0 | 1.01× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 21,980.0 | 21,720.0 | 1.01× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 6,704.0 | 6,624.0 | 1.01× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 7,794.0 | 7,694.0 | 1.01× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 21,660.0 | 21,380.0 | 1.01× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 198,197.5 | 195,579.3 | 1.01× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,058.0 | 6,962.8 | 1.01× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 7,834.0 | 7,726.0 | 1.01× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 6,686.0 | 6,590.0 | 1.01× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 55,662.0 | 54,832.0 | 1.02× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 52,334.0 | 51,498.0 | 1.02× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 67,414.0 | 66,336.0 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 19,560.0 | 19,240.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 17,600.0 | 17,300.0 | 1.02× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 53,640.0 | 52,692.0 | 1.02× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 55,376.0 | 54,386.0 | 1.02× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 7,894.0 | 7,752.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,000.0 | 21,600.0 | 1.02× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 7,792.0 | 7,648.0 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,851.8 | 10,642.3 | 1.02× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 7,866.0 | 7,714.0 | 1.02× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,051.1 | 8,873.7 | 1.02× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 6,798.0 | 6,664.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,100.0 | 14,800.0 | 1.02× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 66,526.0 | 65,190.0 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 9,600.0 | 1.02× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,061.7 | 8,876.7 | 1.02× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 19,500.0 | 19,100.0 | 1.02× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 53,000.0 | 51,912.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 14,400.0 | 14,100.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 9,400.0 | 1.02× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,386.0 | 7,229.4 | 1.02× faster |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,079.1 | 4,970.6 | 1.02× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,138.0 | 6,982.0 | 1.02× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 66,568.0 | 65,102.0 | 1.02× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 7,158.0 | 6,998.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,800.5 | 17,400.0 | 1.02× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 19,480.0 | 19,040.0 | 1.02× faster |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 53,934.0 | 52,702.0 | 1.02× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 26,459.5 | 25,847.5 | 1.02× faster |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 53,304.0 | 52,070.0 | 1.02× faster |
| arctan2 | 1,024 elements | 7,306.5 | 7,136.9 | 1.02× faster |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,027.3 | 4,910.2 | 1.02× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,387.0 | 7,214.4 | 1.02× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 54,646.0 | 53,354.0 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,037.3 | 8,816.3 | 1.03× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 8,010.0 | 7,810.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,000.0 | 7,800.0 | 1.03× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 6,650.0 | 6,482.0 | 1.03× faster |
| log1p | 1,024 elements | 7,334.0 | 7,146.5 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,886.5 | 9,629.3 | 1.03× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 8,349.8 | 8,127.8 | 1.03× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 6,748.0 | 6,566.0 | 1.03× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 7,846.0 | 7,634.0 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 14,700.0 | 14,300.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,000.0 | 10,700.0 | 1.03× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 54,948.0 | 53,444.0 | 1.03× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 43,360.0 | 42,160.0 | 1.03× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,428.1 | 7,218.3 | 1.03× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,280.0 | 15,820.0 | 1.03× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 8,310.0 | 8,070.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,300.0 | 10,000.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,200.0 | 9,900.0 | 1.03× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 133,820.0 | 129,819.8 | 1.03× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 67,708.0 | 65,670.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 154.3 | 149.6 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,150.0 | 7,900.0 | 1.03× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 69,134.0 | 66,988.0 | 1.03× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,986.5 | 4,831.0 | 1.03× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 6,578.0 | 6,372.0 | 1.03× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,385.2 | 7,153.7 | 1.03× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 7,870.0 | 7,622.0 | 1.03× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 15,760.0 | 15,260.0 | 1.03× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,980.0 | 16,440.0 | 1.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,137.1 | 2,068.4 | 1.03× faster |
| sin | 1,024 elements | 3,427.4 | 3,314.2 | 1.03× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 34,033.3 | 32,900.0 | 1.03× faster |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,367.6 | 5,188.6 | 1.03× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 21,520.0 | 20,800.0 | 1.03× faster |
| divide: rank 3, same shape, in-place | 1,000 × 100 × 3, float64 | 54,112.0 | 52,292.0 | 1.03× faster |
| multiply: rank 2, same shape, in-place | 100,000 × 3, float64 | 54,932.0 | 53,084.0 | 1.03× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 15,980.0 | 15,440.0 | 1.03× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 67,508.0 | 65,200.0 | 1.04× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 21,620.0 | 20,879.8 | 1.04× faster |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,424.7 | 5,238.9 | 1.04× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 56,004.0 | 54,084.0 | 1.04× faster |
| sinh | 1,024 elements | 5,919.5 | 5,714.0 | 1.04× faster |
| take | 1,024 elements | 1,166.0 | 1,125.3 | 1.04× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,877.0 | 8,566.0 | 1.04× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 695.7 | 671.2 | 1.04× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 19,280.0 | 18,600.0 | 1.04× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 8,006.0 | 7,722.0 | 1.04× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 55,074.0 | 53,108.0 | 1.04× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 35,233.3 | 33,966.7 | 1.04× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 6,774.0 | 6,530.0 | 1.04× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 7,798.0 | 7,516.0 | 1.04× faster |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,416.5 | 5,219.0 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,021.3 | 4,837.5 | 1.04× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 7,796.0 | 7,510.0 | 1.04× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,179.8 | 15,580.0 | 1.04× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 6,802.0 | 6,544.0 | 1.04× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 6,742.0 | 6,486.0 | 1.04× faster |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,359.7 | 5,155.2 | 1.04× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 21,940.0 | 21,100.0 | 1.04× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,434.6 | 7,148.8 | 1.04× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 6,706.0 | 6,448.0 | 1.04× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 6,682.0 | 6,420.0 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,927.5 | 4,733.3 | 1.04× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 6,652.0 | 6,388.0 | 1.04× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 5,026.5 | 4,827.0 | 1.04× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,210.2 | 2,122.3 | 1.04× faster |
| arcsinh | 1,024 elements | 5,368.0 | 5,154.5 | 1.04× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,966.7 | 39,333.3 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,000.0 | 9,600.0 | 1.04× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,443.7 | 5,224.9 | 1.04× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 68,256.0 | 65,502.0 | 1.04× faster |
| log10 | 1,024 elements | 4,917.2 | 4,717.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,800.0 | 9,400.0 | 1.04× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,487.0 | 7,180.7 | 1.04× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,439.7 | 5,215.6 | 1.04× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 39,033.3 | 37,400.0 | 1.04× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 19,520.0 | 18,700.0 | 1.04× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 56,528.0 | 54,132.0 | 1.04× faster |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,444.3 | 5,213.4 | 1.04× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 19,220.0 | 18,400.0 | 1.04× faster |
| arccos | 1,024 elements | 3,459.2 | 3,307.5 | 1.05× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,034.0 | 5,768.0 | 1.05× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 7,944.0 | 7,592.0 | 1.05× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 13,880.0 | 13,260.0 | 1.05× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,320.0 | 13,680.0 | 1.05× faster |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 67,892.0 | 64,844.0 | 1.05× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,421.4 | 5,177.8 | 1.05× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 33,333.3 | 31,833.3 | 1.05× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 7,619.0 | 7,275.7 | 1.05× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,442.2 | 7,106.8 | 1.05× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,800.0 | 37,033.3 | 1.05× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 21,940.0 | 20,940.0 | 1.05× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 6,820.0 | 6,508.0 | 1.05× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 20,440.0 | 19,500.0 | 1.05× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 67,792.0 | 64,664.0 | 1.05× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 8,102.0 | 7,728.0 | 1.05× faster |
| arcsin | 1,024 elements | 3,372.7 | 3,215.8 | 1.05× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 32,833.3 | 31,300.0 | 1.05× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,533.8 | 7,181.9 | 1.05× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,296.0 | 8,860.0 | 1.05× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 21,580.0 | 20,560.0 | 1.05× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 8,004.0 | 7,624.0 | 1.05× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 6,610.0 | 6,296.0 | 1.05× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,476.0 | 5,215.6 | 1.05× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 32,866.7 | 31,300.0 | 1.05× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 12,980.0 | 12,360.0 | 1.05× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,040.0 | 990.0 | 1.05× faster |
| expm1 | 1,024 elements | 3,289.3 | 3,131.0 | 1.05× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 7,962.0 | 7,578.0 | 1.05× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 8,322.0 | 7,920.0 | 1.05× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,100.0 | 15,320.0 | 1.05× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,175.8 | 4,923.0 | 1.05× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 368.0 | 350.0 | 1.05× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 8,942.0 | 8,503.0 | 1.05× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 21,500.0 | 20,440.0 | 1.05× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,514.3 | 7,142.8 | 1.05× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 29,533.3 | 28,066.7 | 1.05× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 20,500.0 | 19,480.0 | 1.05× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,578.4 | 7,199.9 | 1.05× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 55,180.0 | 52,422.0 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 950.0 | 1.05× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,531.0 | 7,153.4 | 1.05× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 6,782.0 | 6,440.0 | 1.05× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 7,946.0 | 7,540.0 | 1.05× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 41,100.0 | 39,000.0 | 1.05× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,590.3 | 7,202.4 | 1.05× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,448.7 | 5,170.2 | 1.05× faster |
| cos | 1,024 elements | 3,747.8 | 3,555.2 | 1.05× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,365.5 | 6,985.7 | 1.05× faster |
| Contour: minimum identical | 4,096 elements | 762.5 | 722.9 | 1.05× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 35,200.0 | 33,366.7 | 1.05× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 7,894.0 | 7,480.0 | 1.06× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,276.0 | 6,890.0 | 1.06× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 20,700.0 | 19,599.8 | 1.06× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 15,720.0 | 14,880.0 | 1.06× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 6,690.0 | 6,332.0 | 1.06× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 20,180.0 | 19,100.0 | 1.06× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,245.0 | 4,963.8 | 1.06× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 29,800.0 | 28,200.0 | 1.06× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,520.5 | 7,114.0 | 1.06× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 850.0 | 1.06× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,572.2 | 7,149.2 | 1.06× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 56,456.0 | 53,282.0 | 1.06× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 8,034.0 | 7,582.0 | 1.06× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,492.8 | 7,067.2 | 1.06× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 369.0 | 348.0 | 1.06× faster |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,307.8 | 5,004.7 | 1.06× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 33,200.0 | 31,300.0 | 1.06× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,052.3 | 3,820.0 | 1.06× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,560.0 | 11,840.0 | 1.06× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 33,133.3 | 31,233.3 | 1.06× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 11,820.0 | 11,140.0 | 1.06× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 7,282.0 | 6,862.0 | 1.06× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 5,967.0 | 5,616.0 | 1.06× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 15,640.0 | 14,720.0 | 1.06× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 29,866.7 | 28,100.0 | 1.06× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 16,200.0 | 15,240.0 | 1.06× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,191.4 | 3,002.0 | 1.06× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,628.6 | 7,172.0 | 1.06× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 38,655.5 | 36,333.0 | 1.06× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 6,600.0 | 6,202.0 | 1.06× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,662.5 | 2,501.5 | 1.06× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 36,700.0 | 34,460.0 | 1.07× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,166.0 | 6,726.0 | 1.07× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 29,633.3 | 27,800.0 | 1.07× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 22,100.0 | 20,720.0 | 1.07× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 375.0 | 351.5 | 1.07× faster |
| sin out **Below 2.0×** | 512 elements | 1,880.0 | 1,760.0 | 1.07× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 29,600.0 | 27,700.0 | 1.07× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 20,540.0 | 19,219.8 | 1.07× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 19,540.0 | 18,280.0 | 1.07× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 16,120.0 | 15,080.0 | 1.07× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,072.5 | 5,676.0 | 1.07× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 21,940.0 | 20,500.0 | 1.07× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 30,200.0 | 28,200.0 | 1.07× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 13,880.0 | 12,960.0 | 1.07× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 29,666.7 | 27,700.0 | 1.07× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 14,380.0 | 13,420.0 | 1.07× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 45,220.0 | 42,200.0 | 1.07× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 16,340.0 | 15,240.0 | 1.07× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 30,200.0 | 28,166.7 | 1.07× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 13,880.0 | 12,940.0 | 1.07× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 16,520.0 | 15,400.0 | 1.07× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,587.7 | 5,207.3 | 1.07× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,000.0 | 13,040.0 | 1.07× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 4,737.5 | 4,412.5 | 1.07× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,880.0 | 12,920.0 | 1.07× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,720.0 | 11,840.0 | 1.07× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 54,364.0 | 50,586.0 | 1.07× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 372.5 | 346.5 | 1.08× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 390.0 | 362.5 | 1.08× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 30,233.3 | 28,100.0 | 1.08× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 29,733.3 | 27,633.3 | 1.08× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 13,800.0 | 12,820.0 | 1.08× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,360.0 | 13,340.0 | 1.08× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 8,520.0 | 7,906.0 | 1.08× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 386.5 | 358.5 | 1.08× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 58,946.0 | 54,672.0 | 1.08× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 13,980.0 | 12,960.0 | 1.08× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 15,560.0 | 14,420.0 | 1.08× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,800.0 | 12,780.0 | 1.08× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 20,280.0 | 18,780.0 | 1.08× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 15,620.0 | 14,440.0 | 1.08× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 4,787.5 | 4,425.0 | 1.08× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,200.0 | 1.08× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 13,760.0 | 12,700.0 | 1.08× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 14,340.0 | 13,220.0 | 1.08× faster |
| integer operator.power | 1,024 elements, int64 | 1,490.8 | 1,372.5 | 1.09× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,280.0 | 13,140.0 | 1.09× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,240.0 | 13,100.0 | 1.09× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,900.0 | 12,780.0 | 1.09× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 14,360.0 | 13,200.0 | 1.09× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 13,500.0 | 12,400.0 | 1.09× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 13,480.0 | 12,380.0 | 1.09× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 15,660.0 | 14,380.0 | 1.09× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 4,737.5 | 4,350.0 | 1.09× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 34,680.0 | 31,840.0 | 1.09× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 15,780.0 | 14,480.0 | 1.09× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,980.0 | 12,820.0 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,660.0 | 12,520.0 | 1.09× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 34,320.0 | 31,440.0 | 1.09× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 8,262.0 | 7,568.0 | 1.09× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 7,007.0 | 6,411.2 | 1.09× faster |
| arctan | 1,024 elements | 2,714.0 | 2,480.5 | 1.09× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 290.0 | 265.0 | 1.09× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,125,199.8 | 1,028,119.8 | 1.09× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 4,737.5 | 4,325.0 | 1.10× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,300.0 | 13,040.0 | 1.10× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 384.5 | 350.5 | 1.10× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 389.0 | 354.5 | 1.10× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 12,820.0 | 11,680.0 | 1.10× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 13,540.0 | 12,320.0 | 1.10× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 223,773.3 | 203,557.3 | 1.10× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 221,606.5 | 201,548.8 | 1.10× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: take clip | 512 × 3, float64 | 1,430.0 | 1,300.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,279.5 | 7,525.0 | 1.10× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,720.0 | 11,560.0 | 1.10× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,760.0 | 11,580.0 | 1.10× faster |
| Contour: minimum identical | 16,384 elements | 3,175.0 | 2,875.0 | 1.10× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,205.5 | 5,614.5 | 1.11× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 24,111.0 | 21,808.0 | 1.11× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 12,760.0 | 11,540.0 | 1.11× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 3,781.8 | 3,418.2 | 1.11× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 380,942.0 | 343,652.4 | 1.11× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 3,781.8 | 3,409.1 | 1.11× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,760.0 | 11,500.0 | 1.11× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 12,740.0 | 11,480.0 | 1.11× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,660.0 | 12,300.0 | 1.11× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 12,560.0 | 11,300.0 | 1.11× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,940.0 | 11,620.0 | 1.11× faster |
| Array method: tolist | 3 elements | 70.7 | 63.3 | 1.12× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,596.5 | 1,430.5 | 1.12× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 12,680.0 | 11,360.0 | 1.12× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 213,161.0 | 190,634.5 | 1.12× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 386,102.1 | 345,236.8 | 1.12× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 383,496.6 | 341,999.3 | 1.12× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,242.5 | 7,345.5 | 1.12× faster |
| fmin | 1,024 elements | 436.5 | 388.5 | 1.12× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 12,620.0 | 11,220.0 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: transpose | 3 elements | 130.5 | 116.0 | 1.13× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,780.0 | 11,360.0 | 1.13× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| Array method: tolist | 1,024 elements | 8,228.6 | 7,314.2 | 1.13× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,840.0 | 10,520.0 | 1.13× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,590.0 | 1,408.3 | 1.13× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 214,435.6 | 189,828.9 | 1.13× faster |
| stack: rank 3, bool, inner step, axis=0 | 4,097 × 3 × 5 | 12,433.3 | 11,000.0 | 1.13× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,760.0 | 10,400.0 | 1.13× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 9,234.8 | 8,163.0 | 1.13× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 383,369.2 | 337,858.2 | 1.13× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 3,890.9 | 3,427.3 | 1.14× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,611.8 | 1,415.3 | 1.14× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 221,214.4 | 194,089.1 | 1.14× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 222,235.4 | 194,572.4 | 1.14× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,607.0 | 1,406.5 | 1.14× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 280.0 | 245.0 | 1.14× faster |
| argsort | 64 × 64, bool, strided axis 0 | 21,972.3 | 19,220.0 | 1.14× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,040.0 | 10,520.0 | 1.14× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,320.0 | 11,620.0 | 1.15× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 15,956.7 | 13,900.1 | 1.15× faster |
| Contour: read-only buffer | 100 × 2, float64 | 296.5 | 258.0 | 1.15× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 11,860.0 | 10,320.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 145.5 | 126.6 | 1.15× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 368.0 | 320.0 | 1.15× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,593.8 | 1,385.8 | 1.15× faster |
| Contour: minimum identical | 10,000 elements | 2,065.0 | 1,795.0 | 1.15× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 137.0 | 119.0 | 1.15× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,588.0 | 1,376.0 | 1.15× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,443.5 | 2,115.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,034.4 | 895.2 | 1.16× faster |
| Array method: tobytes | 3 elements | 55.8 | 48.3 | 1.16× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,614.2 | 1,395.5 | 1.16× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 81,900.0 | 70,566.7 | 1.16× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 368.5 | 317.5 | 1.16× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 2,669.5 | 2,299.0 | 1.16× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 11,960.0 | 10,300.0 | 1.16× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 367.0 | 316.0 | 1.16× faster |
| pow | 1,024 elements | 6,119.5 | 5,268.8 | 1.16× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 405.0 | 348.0 | 1.16× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 926,279.8 | 795,499.8 | 1.16× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 1,690.2 | 1,450.8 | 1.17× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 389.5 | 334.0 | 1.17× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,780.0 | 10,100.0 | 1.17× faster |
| in-place power | 3 elements | 700.0 | 600.0 | 1.17× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 81,866.7 | 70,166.7 | 1.17× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,405.0 | 2,058.0 | 1.17× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 12,020.0 | 10,276.5 | 1.17× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 12,043.0 | 10,292.0 | 1.17× faster |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 6,055.3 | 5,166.0 | 1.17× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 381.0 | 325.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 130.7 | 111.5 | 1.17× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,207,159.8 | 1,029,299.8 | 1.17× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 46,204.5 | 39,371.8 | 1.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 2,835.9 | 2,416.0 | 1.17× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 4,700.0 | 4,000.0 | 1.17× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 370.5 | 315.0 | 1.18× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 907,699.8 | 771,539.8 | 1.18× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 412,081.8 | 350,191.6 | 1.18× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 97,333.3 | 82,600.0 | 1.18× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 211,052.6 | 178,910.4 | 1.18× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 212,290.4 | 179,922.6 | 1.18× faster |
| Contour: read-only buffer | 12 × 2, float64 | 288.5 | 244.5 | 1.18× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 5,781.8 | 4,900.0 | 1.18× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 3,699.8 | 3,135.0 | 1.18× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 7,775.0 | 6,587.5 | 1.18× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 46,258.0 | 39,186.0 | 1.18× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 2,807.0 | 2,376.6 | 1.18× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 5,800.0 | 4,909.1 | 1.18× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,828.5 | 2,393.5 | 1.18× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 12,900.0 | 10,900.0 | 1.18× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,787.0 | 7,420.5 | 1.18× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 8,162.5 | 6,887.5 | 1.19× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 367.5 | 310.0 | 1.19× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 413,816.0 | 349,023.9 | 1.19× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 7,812.5 | 6,587.5 | 1.19× faster |
| Arguments: bincount minlength | 512 elements | 700.0 | 590.0 | 1.19× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 3,328.6 | 2,804.8 | 1.19× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 11,920.0 | 10,040.0 | 1.19× faster |
| Arguments: bincount weights | 512 elements | 760.0 | 640.0 | 1.19× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 7,825.0 | 6,587.5 | 1.19× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 8,137.5 | 6,850.0 | 1.19× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 8,200.0 | 6,900.0 | 1.19× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 11,628.5 | 9,784.3 | 1.19× faster |
| Contour: read-only buffer | 36 × 2, float64 | 293.0 | 246.5 | 1.19× faster |
| Arguments: asarray copy | 8 × 3, float64 | 63.0 | 53.0 | 1.19× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 3,300.0 | 2,776.2 | 1.19× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 7,787.5 | 6,550.0 | 1.19× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 7,787.5 | 6,550.0 | 1.19× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 415,848.6 | 349,732.8 | 1.19× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 5,827.3 | 4,900.0 | 1.19× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 32,866.7 | 27,633.3 | 1.19× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 414.0 | 348.0 | 1.19× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 3,304.8 | 2,776.2 | 1.19× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 7,800.0 | 6,550.0 | 1.19× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 377.5 | 317.0 | 1.19× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 3,736.4 | 3,136.4 | 1.19× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 6,230.0 | 5,229.5 | 1.19× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,592.0 | 1,336.0 | 1.19× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 8,150.0 | 6,837.5 | 1.19× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 33,100.0 | 27,766.7 | 1.19× faster |
| Output reuse: take **Below 2.0×** | 512 × 3, float64 | 1,570.2 | 1,316.2 | 1.19× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 1,580.0 | 1,324.0 | 1.19× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 220,866.7 | 185,033.3 | 1.19× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,586.0 | 1,328.0 | 1.19× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 33,100.0 | 27,700.0 | 1.19× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 7,812.5 | 6,537.5 | 1.20× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 7,862.5 | 6,575.0 | 1.20× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,561.7 | 3,814.8 | 1.20× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,637.0 | 7,219.5 | 1.20× faster |
| Array method: reshape | 1,024 elements | 107.5 | 89.8 | 1.20× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 3,709.1 | 3,100.0 | 1.20× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 3,357.1 | 2,804.8 | 1.20× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 5,854.5 | 4,890.9 | 1.20× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 7,125.0 | 5,950.0 | 1.20× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,600.0 | 1,336.0 | 1.20× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 33,233.3 | 27,733.3 | 1.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,250.0 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 100.0 | 1.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 371.0 | 309.0 | 1.20× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 49,766.7 | 41,400.0 | 1.20× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 7,187.5 | 5,975.0 | 1.20× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 1,993.5 | 1,655.5 | 1.20× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 7,162.5 | 5,937.5 | 1.21× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,898.0 | 4,060.0 | 1.21× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 3,737.0 | 3,095.5 | 1.21× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,255.7 | 1,039.8 | 1.21× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 7,175.0 | 5,937.5 | 1.21× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,134.8 | 5,076.5 | 1.21× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,916.0 | 8,196.1 | 1.21× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 4,033.3 | 3,333.3 | 1.21× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 416,011.5 | 343,732.4 | 1.21× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,765.6 | 8,051.2 | 1.21× faster |
| bincount | 1,024 elements | 1,084.0 | 893.5 | 1.21× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,152.8 | 5,069.5 | 1.21× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 393.0 | 323.5 | 1.21× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 7,137.5 | 5,875.0 | 1.21× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 7,125.0 | 5,862.5 | 1.22× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 267.2 | 219.7 | 1.22× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 7,162.5 | 5,875.0 | 1.22× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 698.2 | 571.7 | 1.22× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 374.5 | 306.5 | 1.22× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,047.5 | 1,675.5 | 1.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 4,400.0 | 3,600.0 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 11,284.2 | 9,221.5 | 1.22× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 7,137.5 | 5,825.0 | 1.23× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,942.5 | 2,399.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 7,500.0 | 1.23× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 6,247.5 | 5,091.3 | 1.23× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,123.5 | 4,986.5 | 1.23× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 6,217.3 | 5,060.8 | 1.23× faster |
| Contour: minimum identical | 2,048 elements | 485.6 | 394.8 | 1.23× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 49,300.0 | 40,000.0 | 1.23× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,591.0 | 2,911.0 | 1.23× faster |
| Arguments: identity dtype | 512 × 512, int64 | 19,425.0 | 15,735.0 | 1.23× faster |
| Arguments: array copy | 8 × 3, float64 | 65.5 | 53.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,350.0 | 7,550.0 | 1.24× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 420.0 | 339.0 | 1.24× faster |
| log | 1,024 elements | 3,164.5 | 2,551.2 | 1.24× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 420.5 | 339.0 | 1.24× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 716.7 | 577.5 | 1.24× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 87,033.3 | 70,033.3 | 1.24× faster |
| log2 | 1,024 elements | 3,405.3 | 2,738.7 | 1.24× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,007.0 | 10,461.0 | 1.24× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,950.0 | 8,000.0 | 1.24× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 6,000.0 | 4,809.1 | 1.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,033.3 | 827.8 | 1.25× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 5,936.4 | 4,754.5 | 1.25× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,188,879.8 | 951,479.8 | 1.25× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 700.0 | 560.0 | 1.25× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 5,954.5 | 4,763.6 | 1.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,036.5 | 829.0 | 1.25× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 3,698.5 | 2,957.5 | 1.25× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,052.5 | 4,837.0 | 1.25× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,564.5 | 6,041.0 | 1.25× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 5,545.5 | 4,427.3 | 1.25× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 5,981.8 | 4,772.7 | 1.25× faster |
| Output reuse: argmax **Below 2.0×** | 512 × 3, float64 | 1,579.2 | 1,258.8 | 1.25× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 6,437.5 | 5,123.0 | 1.26× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 5,554.5 | 4,418.2 | 1.26× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 944,779.8 | 751,420.0 | 1.26× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 48,433.3 | 38,500.0 | 1.26× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 6,009.1 | 4,772.7 | 1.26× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 5,563.6 | 4,418.2 | 1.26× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,078,239.8 | 856,100.0 | 1.26× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 6,263.6 | 4,972.7 | 1.26× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,380.5 | 5,859.0 | 1.26× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 5,936.4 | 4,709.1 | 1.26× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 56,066.3 | 44,466.7 | 1.26× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 5,563.6 | 4,409.1 | 1.26× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 5,563.6 | 4,409.1 | 1.26× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 6,300.0 | 4,990.9 | 1.26× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,100.0 | 8,000.0 | 1.26× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 36,033.3 | 28,533.3 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,417.0 | 1,122.0 | 1.26× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 8,418.2 | 6,663.6 | 1.26× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,236.4 | 4,936.4 | 1.26× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,009.1 | 4,754.5 | 1.26× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 88,766.7 | 70,200.0 | 1.26× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 88,833.3 | 70,233.3 | 1.26× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,236.4 | 4,927.3 | 1.27× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 56,166.7 | 44,366.7 | 1.27× faster |
| Arguments: interp boundaries | 512 elements | 1,570.0 | 1,240.0 | 1.27× faster |
| Arguments: tobytes order | 8 × 3, float64 | 174.7 | 138.0 | 1.27× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 5,572.7 | 4,400.0 | 1.27× faster |
| ravel multi index | 3 elements | 583.8 | 460.8 | 1.27× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 15,840.0 | 12,500.0 | 1.27× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 36,133.3 | 28,500.0 | 1.27× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 210,322.3 | 165,890.0 | 1.27× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,390.9 | 6,618.2 | 1.27× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 352.3 | 277.7 | 1.27× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 3,698.0 | 2,915.2 | 1.27× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 5,972.7 | 4,700.0 | 1.27× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 10,277.4 | 8,087.1 | 1.27× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 917,379.8 | 721,259.8 | 1.27× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,166,459.8 | 916,939.6 | 1.27× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 432.0 | 339.5 | 1.27× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 251,200.0 | 197,040.0 | 1.27× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,851.6 | 2,235.9 | 1.28× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 9,751.0 | 7,623.5 | 1.28× faster |
| squared length | 16,384 values, packed bool | 652.3 | 509.7 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 43,861.5 | 34,278.5 | 1.28× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 4,800.0 | 3,750.0 | 1.28× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 13,400.0 | 10,466.7 | 1.28× faster |
| Contour: bound column add | 1,000 × 2, float64 | 457.5 | 357.0 | 1.28× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,044,559.8 | 814,039.8 | 1.28× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,250.0 | 974.0 | 1.28× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 379.5 | 295.5 | 1.28× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,400.0 | 1.29× faster |
| count nonzero | 16,384 values, packed bool | 651.2 | 505.5 | 1.29× faster |
| integer mod | 1,024 elements, int64 | 1,380.4 | 1,071.4 | 1.29× faster |
| integer remainder | 1,024 elements, int64 | 1,379.9 | 1,070.6 | 1.29× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,246.0 | 964.0 | 1.29× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,681.5 | 2,848.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 850.0 | 1.29× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 384.5 | 297.0 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,182.0 | 912.4 | 1.30× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,384.1 | 1,066.2 | 1.30× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 1,000.0 | 1.30× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 37,233.3 | 28,633.3 | 1.30× faster |
| abs | 1,024 elements | 316.2 | 243.1 | 1.30× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 350.7 | 269.3 | 1.30× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 432.5 | 332.0 | 1.30× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 5,563.6 | 4,263.6 | 1.30× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 353.2 | 270.0 | 1.31× faster |
| Contour: isfinite all | 16,384 elements | 2,358.3 | 1,800.0 | 1.31× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,527.3 | 4,218.2 | 1.31× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 360.7 | 275.3 | 1.31× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 44,400.0 | 33,866.7 | 1.31× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 351.5 | 268.0 | 1.31× faster |
| fmax | 1,024 elements | 427.5 | 325.8 | 1.31× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,640.0 | 5,058.0 | 1.31× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 217,600.0 | 165,566.7 | 1.31× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,545.5 | 4,218.2 | 1.31× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 355.5 | 270.2 | 1.32× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 4,100.0 | 1.32× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 676.0 | 513.3 | 1.32× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 27,033.3 | 20,466.7 | 1.32× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,353,359.8 | 1,024,339.8 | 1.32× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,180.0 | 892.0 | 1.32× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,845.5 | 5,927.3 | 1.32× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,512.0 | 4,913.5 | 1.33× faster |
| power | 1,024 elements | 7,005.6 | 5,280.7 | 1.33× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,194.0 | 900.0 | 1.33× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 11,823.5 | 8,909.0 | 1.33× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 7,837.5 | 5,900.0 | 1.33× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,180.0 | 888.0 | 1.33× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 357.5 | 268.8 | 1.33× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 7,850.0 | 5,900.0 | 1.33× faster |
| isclose | 128 × 128, strided int64, broadcast column | 42,118.0 | 31,630.8 | 1.33× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,421.5 | 2,569.5 | 1.33× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 200.0 | 150.0 | 1.33× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 280.0 | 210.0 | 1.33× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 3,927.3 | 2,945.5 | 1.33× faster |
| in-place true divide | 1,024 elements | 1,200.0 | 900.0 | 1.33× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 5,681.8 | 4,254.5 | 1.34× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 7,812.5 | 5,850.0 | 1.34× faster |
| Array method: ravel | 1,024 elements | 68.7 | 51.4 | 1.34× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,550.0 | 6,400.0 | 1.34× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 38,900.0 | 29,100.0 | 1.34× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 7,812.4 | 5,837.5 | 1.34× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 10,260.9 | 7,663.7 | 1.34× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 710.0 | 530.0 | 1.34× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 38,700.0 | 28,866.7 | 1.34× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 425.0 | 317.0 | 1.34× faster |
| Array method: ravel | 3 elements | 69.2 | 51.6 | 1.34× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,020.5 | 5,970.5 | 1.34× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 102,700.1 | 76,416.0 | 1.34× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,910.2 | 7,369.2 | 1.34× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 380,279.8 | 282,320.0 | 1.35× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 13,300.0 | 9,866.7 | 1.35× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 185,641.0 | 137,538.3 | 1.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,700.0 | 2,000.0 | 1.35× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 48,833.3 | 36,133.3 | 1.35× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,345.0 | 995.0 | 1.35× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 960.0 | 710.0 | 1.35× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 381,879.8 | 282,140.0 | 1.35× faster |
| Array method: tolist.rows | 3 × 3 float64 | 109.0 | 80.5 | 1.35× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 394.3 | 290.5 | 1.36× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 950.0 | 700.0 | 1.36× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 3,936.4 | 2,900.0 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,700.0 | 6,400.0 | 1.36× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,120,479.6 | 823,599.8 | 1.36× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 634.7 | 464.8 | 1.37× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 47,666.7 | 34,866.7 | 1.37× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 27,033.3 | 19,766.7 | 1.37× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 424.0 | 310.0 | 1.37× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,913.5 | 5,782.5 | 1.37× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,103,259.6 | 805,779.8 | 1.37× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,053.9 | 2,222.7 | 1.37× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,514.0 | 2,556.2 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.37× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.37× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| hypot | 1,024 elements | 3,601.8 | 2,619.1 | 1.38× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 6,565.5 | 4,774.0 | 1.38× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,119,079.8 | 812,539.8 | 1.38× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 330.2 | 239.8 | 1.38× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,595.5 | 2,609.0 | 1.38× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,471.0 | 6,858.0 | 1.38× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 38,600.0 | 27,933.3 | 1.38× faster |
| Arguments: astype dtype | 512 × 3, float64 | 470.0 | 340.0 | 1.38× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 3,627.8 | 2,620.5 | 1.38× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 8,127.3 | 5,845.5 | 1.39× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 674,660.0 | 484,859.8 | 1.39× faster |
| Arguments: full dtype | 512 × 3, int64 | 780.0 | 560.0 | 1.39× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 6,800.0 | 4,881.8 | 1.39× faster |
| Arguments: ravel multi index modes | 8 elements | 466.7 | 334.8 | 1.39× faster |
| Array method: reshape | 3 elements | 107.1 | 76.8 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 4,876.3 | 3,495.3 | 1.40× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 379.5 | 272.0 | 1.40× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,000.0 | 2,866.7 | 1.40× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,068.4 | 2,198.4 | 1.40× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| Arguments: ones dtype | 512 × 3, int64 | 770.0 | 550.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 430.0 | 307.0 | 1.40× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,262.3 | 3,041.3 | 1.40× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 373.0 | 266.0 | 1.40× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 264,740.0 | 188,520.0 | 1.40× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 4,862.5 | 3,458.3 | 1.41× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 6,027.3 | 4,281.8 | 1.41× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 216,000.0 | 153,366.3 | 1.41× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 37,700.0 | 26,733.3 | 1.41× faster |
| where(condition): 1d | 8 elements | 240.0 | 170.0 | 1.41× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 428.5 | 303.5 | 1.41× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 13,333.3 | 9,433.3 | 1.41× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 40,500.0 | 28,633.3 | 1.41× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,554.5 | 8,872.7 | 1.41× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 674.3 | 476.3 | 1.42× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 420.0 | 296.5 | 1.42× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 3,966.7 | 2,800.0 | 1.42× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 37,566.7 | 26,500.0 | 1.42× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 8,418.2 | 5,936.4 | 1.42× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 19,633.3 | 13,833.3 | 1.42× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 12,811.2 | 9,022.8 | 1.42× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,700.0 | 1,900.0 | 1.42× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,700.0 | 1,900.0 | 1.42× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,087.5 | 4,987.0 | 1.42× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 216,666.7 | 152,433.0 | 1.42× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,009.1 | 4,227.3 | 1.42× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 27,066.7 | 19,033.3 | 1.42× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 1,920.0 | 1,350.0 | 1.42× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 30,400.0 | 21,366.7 | 1.42× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 323.7 | 227.5 | 1.42× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,100.7 | 2,178.8 | 1.42× faster |
| maximum | 1,024 elements | 361.7 | 254.0 | 1.42× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 383.5 | 269.0 | 1.43× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 27,033.3 | 18,900.0 | 1.43× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,056,639.6 | 738,059.8 | 1.43× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,077.0 | 752.3 | 1.43× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 30,500.0 | 21,300.0 | 1.43× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 6,109.1 | 4,263.6 | 1.43× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 30,333.3 | 21,166.7 | 1.43× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,027.3 | 4,200.0 | 1.44× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 13,400.0 | 9,333.3 | 1.44× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 30,400.0 | 21,133.3 | 1.44× faster |
| sqrt | 1,024 elements | 476.9 | 331.1 | 1.44× faster |
| Array method: totuples | 1,024 × 3 float64 | 55,225.8 | 38,339.5 | 1.44× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 23,400.0 | 16,233.3 | 1.44× faster |
| exp | 1,024 elements | 2,927.2 | 2,028.8 | 1.44× faster |
| zeros | 1,024 elements | 156.5 | 108.4 | 1.44× faster |
| minimum | 1,024 elements | 367.8 | 254.7 | 1.44× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 50,037.8 | 34,650.8 | 1.44× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 900.0 | 1.44× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 137.0 | 94.5 | 1.45× faster |
| Arguments: astype copy | 8 × 3, float64 | 73.3 | 50.5 | 1.45× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 2,262.5 | 1,558.3 | 1.45× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 879.0 | 605.3 | 1.45× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 50,200.0 | 34,533.3 | 1.45× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,772.7 | 8,781.8 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 48,900.0 | 33,600.0 | 1.46× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 20,133.3 | 13,833.3 | 1.46× faster |
| add | 1,024 elements | 364.9 | 250.7 | 1.46× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 2,675.0 | 1,833.3 | 1.46× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 10,444.7 | 7,156.4 | 1.46× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 434.5 | 297.5 | 1.46× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 448.0 | 306.5 | 1.46× faster |
| Output reuse: argmin **Below 2.0×** | 512 × 3, float64 | 1,836.3 | 1,256.0 | 1.46× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,137.5 | 2,829.2 | 1.46× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 3,491.7 | 2,387.5 | 1.46× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 4,887.5 | 3,337.5 | 1.46× faster |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 13,535.0 | 9,225.0 | 1.47× faster |
| Array method: astype | 1,024 elements | 349.7 | 238.2 | 1.47× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 102,022.1 | 69,452.0 | 1.47× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,071.0 | 4,811.5 | 1.47× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,104.2 | 2,791.7 | 1.47× faster |
| float64 | scalar 1,024 | 75.0 | 51.0 | 1.47× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 2,316.7 | 1,575.0 | 1.47× faster |
| float64 | scalar 3 | 74.0 | 50.3 | 1.47× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 2,725.0 | 1,850.0 | 1.47× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,162.5 | 2,825.0 | 1.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 560.0 | 380.0 | 1.47× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 1,210.0 | 820.0 | 1.48× faster |
| Contour: column slice add | 1,000 × 2, float64 | 656.0 | 444.5 | 1.48× faster |
| Arguments: tobytes order | 512 × 3, float64 | 665.0 | 450.0 | 1.48× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 3,479.2 | 2,354.2 | 1.48× faster |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 13,624.3 | 9,202.3 | 1.48× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,141.7 | 2,791.7 | 1.48× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 7,003.0 | 4,720.0 | 1.48× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 299.7 | 201.5 | 1.49× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,104.2 | 2,754.2 | 1.49× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,154.2 | 2,787.5 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,388.3 | 930.9 | 1.49× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 300.7 | 201.5 | 1.49× faster |
| equal | 1,024 elements | 322.4 | 215.9 | 1.49× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 307.0 | 205.5 | 1.49× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,304.2 | 2,879.2 | 1.49× faster |
| where | 1,024 elements | 909.8 | 608.5 | 1.50× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 2,020.0 | 1,350.0 | 1.50× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 6,509.1 | 4,345.5 | 1.50× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 762.5 | 508.5 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| in-place multiply | 1,024 elements | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,050.0 | 700.0 | 1.50× faster |
| iterable | 3 elements | 70.5 | 47.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| in-place floor divide | 3 elements | 900.0 | 600.0 | 1.50× faster |
| ceil | 1,024 elements | 311.0 | 207.1 | 1.50× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,316.7 | 2,875.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,476.2 | 982.0 | 1.50× faster |
| nvarray | 1,024 elements | 155.9 | 103.7 | 1.50× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 39,833.3 | 26,466.7 | 1.51× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,380.1 | 1,581.2 | 1.51× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 19,633.3 | 13,033.3 | 1.51× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,130.0 | 750.0 | 1.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,378.5 | 914.8 | 1.51× faster |
| iterable | 1,024 elements | 70.5 | 46.7 | 1.51× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 16,666.7 | 11,033.3 | 1.51× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 19,600.0 | 12,966.7 | 1.51× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 4,256.5 | 2,814.5 | 1.51× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 103.0 | 68.0 | 1.51× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 16,966.7 | 11,200.0 | 1.51× faster |
| sin out **Below 2.0×** | 8 elements | 250.0 | 165.0 | 1.52× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 150.0 | 99.0 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,385.2 | 911.7 | 1.52× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,350.0 | 2,862.5 | 1.52× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 6,645.5 | 4,372.7 | 1.52× faster |
| sqrt out **Below 2.0×** | 512 elements | 380.0 | 250.0 | 1.52× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 3,687.5 | 2,425.0 | 1.52× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 265.0 | 174.2 | 1.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,450.0 | 953.1 | 1.52× faster |
| floor | 1,024 elements | 315.7 | 207.3 | 1.52× faster |
| integer positive | 1,024 elements, int64 | 374.2 | 245.4 | 1.52× faster |
| absolute | 1,024 elements | 315.8 | 206.9 | 1.53× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 19,900.0 | 13,033.3 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,421.5 | 930.5 | 1.53× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 6,600.0 | 4,318.2 | 1.53× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 3,625.0 | 2,362.5 | 1.53× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 592.2 | 385.9 | 1.53× faster |
| Arguments: empty dtype | 512 × 3, int64 | 215.0 | 140.0 | 1.54× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,854.5 | 5,763.6 | 1.54× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 5,714.3 | 3,714.3 | 1.54× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,400.0 | 2,858.3 | 1.54× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 56,480.0 | 36,660.0 | 1.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,435.6 | 1,577.3 | 1.54× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 772.5 | 500.0 | 1.55× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,550.0 | 1.55× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 375.0 | 242.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,950.0 | 1,900.0 | 1.55× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 6,663.6 | 4,290.9 | 1.55× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 27,333.3 | 17,600.0 | 1.55× faster |
| isclose | 128 × 128, strided float64, broadcast column | 40,782.3 | 26,244.8 | 1.55× faster |
| where(condition): 2d | 8 × 2 | 390.0 | 250.0 | 1.56× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 666,959.8 | 426,859.8 | 1.56× faster |
| squared length | 16,384 values, stepped bool | 4,264.3 | 2,728.5 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 17,066.7 | 10,900.0 | 1.57× faster |
| Contour: isfinite all | 10,000 elements | 1,590.0 | 1,015.0 | 1.57× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 338.0 | 215.8 | 1.57× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 11,300.4 | 7,203.6 | 1.57× faster |
| Array method: astype | 3 elements | 164.7 | 105.0 | 1.57× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,327.3 | 8,490.9 | 1.57× faster |
| integer operator.multiply | 1,024 elements, int64 | 527.7 | 336.1 | 1.57× faster |
| integer negative | 1,024 elements, int64 | 323.6 | 206.1 | 1.57× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 254,260.0 | 161,820.0 | 1.57× faster |
| in-place add | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place subtract | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 11,701.2 | 7,439.9 | 1.57× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 28,033.3 | 17,800.0 | 1.57× faster |
| mean: empty rows | 10,000 elements | 6,062.8 | 3,849.5 | 1.57× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 59,933.3 | 38,033.3 | 1.58× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 54,800.0 | 34,766.7 | 1.58× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 13,941.0 | 8,841.5 | 1.58× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 19,660.0 | 12,460.0 | 1.58× faster |
| allclose | 128 × 128, strided float64, broadcast column | 42,040.0 | 26,639.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,900.0 | 1.58× faster |
| Arguments: full like dtype | 512 × 3, int64 | 900.0 | 570.0 | 1.58× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 17,633.3 | 11,166.7 | 1.58× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 32,800.0 | 20,766.7 | 1.58× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 12,000.0 | 7,583.3 | 1.58× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 32,800.0 | 20,700.0 | 1.58× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 32,833.3 | 20,700.0 | 1.59× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 48,433.3 | 30,533.3 | 1.59× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 60,266.7 | 37,966.7 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,673.1 | 1,053.9 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 32,800.0 | 20,633.3 | 1.59× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 431.5 | 270.5 | 1.60× faster |
| sort | 64 × 64, bool, strided axis 0 | 21,499.5 | 13,459.8 | 1.60× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 9,930.0 | 6,215.0 | 1.60× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 598.4 | 374.2 | 1.60× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,235.2 | 103,900.2 | 1.60× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 880.0 | 550.0 | 1.60× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 4,800.0 | 3,000.0 | 1.60× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,391.8 | 103,908.2 | 1.60× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 12,016.7 | 7,500.0 | 1.60× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 54,533.3 | 34,033.3 | 1.60× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 713.3 | 445.0 | 1.60× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 50,500.0 | 31,500.0 | 1.60× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,290.5 | 1,428.6 | 1.60× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 556.3 | 346.8 | 1.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 9,690.1 | 6,040.0 | 1.60× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 334.0 | 208.0 | 1.61× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 165,816.5 | 103,171.4 | 1.61× faster |
| integer operator.negative | 1,024 elements, int64 | 324.4 | 201.8 | 1.61× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,197.3 | 2,610.0 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 49,600.0 | 30,800.0 | 1.61× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 18,785.0 | 11,660.0 | 1.61× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 9,745.0 | 6,045.0 | 1.61× faster |
| rint | 1,024 elements | 364.7 | 226.0 | 1.61× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 27,500.0 | 17,033.3 | 1.61× faster |
| integer minimum | 1,024 elements, int64 | 350.7 | 217.2 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,627.7 | 1,007.8 | 1.62× faster |
| square | 1,024 elements | 374.7 | 232.0 | 1.62× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 336.0 | 208.0 | 1.62× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 55,133.3 | 34,100.0 | 1.62× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 5,728.6 | 3,542.9 | 1.62× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 61,500.0 | 38,033.3 | 1.62× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 20,060.0 | 12,400.0 | 1.62× faster |
| subtract | 1,024 elements | 365.3 | 225.6 | 1.62× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,880.7 | 103,064.4 | 1.62× faster |
| empty | 1,024 elements | 115.4 | 71.3 | 1.62× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 61,400.0 | 37,900.0 | 1.62× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 55,466.7 | 34,200.0 | 1.62× faster |
| multiply | 1,024 elements | 363.5 | 223.9 | 1.62× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 1,725.0 | 1,060.0 | 1.63× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 267.8 | 164.5 | 1.63× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 267.5 | 164.2 | 1.63× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 623.0 | 382.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,634.8 | 1,002.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,610.5 | 986.7 | 1.63× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 28,266.7 | 17,300.0 | 1.63× faster |
| in-place mod | 3 elements | 900.0 | 550.0 | 1.64× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 81,300.0 | 49,666.7 | 1.64× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,720.0 | 1,050.0 | 1.64× faster |
| prod | 1,024 elements | 1,773.2 | 1,082.2 | 1.64× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 410.0 | 250.0 | 1.64× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 16,733.3 | 10,200.0 | 1.64× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 342.0 | 208.0 | 1.64× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 260.0 | 158.0 | 1.65× faster |
| unravel index | 1,024 elements | 1,672.0 | 1,013.8 | 1.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 624.3 | 378.0 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 82,899.7 | 50,166.7 | 1.65× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 3,725.0 | 2,254.2 | 1.65× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 48,800.0 | 29,500.0 | 1.65× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 445.5 | 269.2 | 1.65× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 6,472.7 | 3,909.1 | 1.66× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 19,766.7 | 11,933.3 | 1.66× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 16,866.7 | 10,166.7 | 1.66× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 263.5 | 158.7 | 1.66× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 16,766.7 | 10,100.0 | 1.66× faster |
| integer maximum | 1,024 elements, int64 | 368.7 | 222.0 | 1.66× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 3,191.6 | 1,920.8 | 1.66× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 3,750.0 | 2,254.2 | 1.66× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 918.0 | 550.8 | 1.67× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 625.4 | 375.0 | 1.67× faster |
| squared length | 128 values, stepped bool | 161.5 | 96.8 | 1.67× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 16,933.3 | 10,133.3 | 1.67× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 3,733.3 | 2,233.3 | 1.67× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 17,733.7 | 10,607.5 | 1.67× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 3,762.5 | 2,250.0 | 1.67× faster |
| nvarray | 3 elements | 93.2 | 55.6 | 1.68× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 16,866.7 | 10,066.7 | 1.68× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 240,199.8 | 143,220.0 | 1.68× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 3,187.5 | 1,900.0 | 1.68× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 3,758.3 | 2,237.5 | 1.68× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 336.0 | 200.0 | 1.68× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 51,433.3 | 30,600.0 | 1.68× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 17,100.0 | 10,166.7 | 1.68× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 3,795.8 | 2,254.2 | 1.68× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 2,909.1 | 1,727.3 | 1.68× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 240,560.0 | 142,720.0 | 1.69× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 372,239.8 | 220,780.0 | 1.69× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 12,000.0 | 7,116.7 | 1.69× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 261.0 | 154.7 | 1.69× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 368.0 | 218.0 | 1.69× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 338.0 | 200.0 | 1.69× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 8,700.0 | 5,145.5 | 1.69× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 16,633.3 | 9,833.3 | 1.69× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 370.0 | 218.5 | 1.69× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 12,000.0 | 7,083.3 | 1.69× faster |
| integer absolute | 1,024 elements, int64 | 355.4 | 209.8 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,403.9 | 828.1 | 1.70× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,717.6 | 1,009.8 | 1.70× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 805,359.8 | 473,320.0 | 1.70× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 2,952.3 | 1,734.5 | 1.70× faster |
| integer equal | 1,024 elements, int64 | 315.4 | 185.3 | 1.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,701.2 | 998.8 | 1.70× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 7,372.7 | 4,327.3 | 1.70× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 17,266.7 | 10,133.3 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,900.0 | 1,700.0 | 1.71× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 16,833.3 | 9,866.7 | 1.71× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,210.0 | 1,295.0 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 27,200.0 | 15,933.3 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 329.5 | 193.0 | 1.71× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 17,366.7 | 10,166.7 | 1.71× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 83,200.0 | 48,700.0 | 1.71× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 366.0 | 214.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 642.3 | 375.5 | 1.71× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 3,081.8 | 1,800.0 | 1.71× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 82,900.0 | 48,400.0 | 1.71× faster |
| Array protocol: unpickle | 1,024 int64 elements | 1,776.7 | 1,037.1 | 1.71× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 378.0 | 220.5 | 1.71× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| negative | 1,024 elements | 355.9 | 207.2 | 1.72× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 81,400.0 | 47,400.0 | 1.72× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 377.0 | 219.5 | 1.72× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 398.5 | 232.0 | 1.72× faster |
| true divide | 1,024 elements | 386.0 | 224.7 | 1.72× faster |
| Arguments: unravel index order | 8 coordinates, F order | 466.0 | 271.3 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 16,966.7 | 9,866.7 | 1.72× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 8,475.0 | 4,925.0 | 1.72× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 5,162.5 | 3,000.0 | 1.72× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,002.5 | 2,324.8 | 1.72× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 791.5 | 459.5 | 1.72× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,560.0 | 1,485.0 | 1.72× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 5,175.0 | 3,000.0 | 1.73× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 819.5 | 475.0 | 1.73× faster |
| integer pow | 3 elements, int64 | 194.0 | 112.4 | 1.73× faster |
| trunc | 1,024 elements | 390.0 | 225.5 | 1.73× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 7,200.0 | 4,162.5 | 1.73× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 17,133.3 | 9,900.0 | 1.73× faster |
| Arguments: empty dtype | 8 × 3, int64 | 157.5 | 91.0 | 1.73× faster |
| signbit | 1,024 elements | 312.5 | 180.5 | 1.73× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 7,187.5 | 4,150.0 | 1.73× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 7,187.5 | 4,150.0 | 1.73× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 7,187.5 | 4,150.0 | 1.73× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 7,187.5 | 4,150.0 | 1.73× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 7,212.5 | 4,162.5 | 1.73× faster |
| ones | 1,024 elements | 610.6 | 352.2 | 1.73× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 6,936.4 | 4,000.0 | 1.73× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 7,200.0 | 4,150.0 | 1.73× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 7,200.0 | 4,150.0 | 1.73× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,338.1 | 1,347.6 | 1.73× faster |
| less equal | 1,024 elements | 331.2 | 190.8 | 1.74× faster |
| integer less equal | 1,024 elements, int64 | 324.4 | 186.9 | 1.74× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 27,266.7 | 15,700.0 | 1.74× faster |
| integer less | 1,024 elements, int64 | 320.4 | 184.4 | 1.74× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 165,032.5 | 94,948.9 | 1.74× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,706.7 | 95,863.9 | 1.74× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 243.5 | 140.0 | 1.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 331.5 | 190.5 | 1.74× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 52,100.0 | 29,933.3 | 1.74× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,800.0 | 5,054.5 | 1.74× faster |
| integer power | 3 elements, int64 | 195.8 | 112.5 | 1.74× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 374.0 | 214.5 | 1.74× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 374.0 | 214.5 | 1.74× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,362.2 | 95,339.4 | 1.74× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 384.0 | 220.0 | 1.75× faster |
| integer subtract | 1,024 elements, int64 | 381.2 | 218.4 | 1.75× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 247.0 | 141.5 | 1.75× faster |
| bitwise invert | 1,024 elements | 359.8 | 205.9 | 1.75× faster |
| right shift | 1,024 elements | 457.9 | 261.8 | 1.75× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,521,299.6 | 869,479.8 | 1.75× faster |
| Array method: flatten | 1,024 elements | 266.3 | 152.0 | 1.75× faster |
| integer multiply | 1,024 elements, int64 | 598.9 | 341.9 | 1.75× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 392.5 | 224.0 | 1.75× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 130,233.3 | 74,300.0 | 1.75× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 8,525.0 | 4,862.5 | 1.75× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 28,066.7 | 16,000.0 | 1.75× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 3,925.0 | 2,237.5 | 1.75× faster |
| Array method: copy | 1,024 elements | 262.0 | 149.3 | 1.75× faster |
| left shift | 1,024 elements | 435.1 | 247.9 | 1.76× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 384.5 | 219.0 | 1.76× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 382.0 | 217.5 | 1.76× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 7,662.5 | 4,362.5 | 1.76× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,884.7 | 94,996.2 | 1.76× faster |
| greater | 1,024 elements | 324.3 | 184.6 | 1.76× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,504.5 | 94,730.9 | 1.76× faster |
| invert | 1,024 elements | 362.6 | 206.3 | 1.76× faster |
| integer greater equal | 1,024 elements, int64 | 328.6 | 186.9 | 1.76× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 28,333.3 | 16,100.0 | 1.76× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 84,833.3 | 48,166.7 | 1.76× faster |
| integer greater | 1,024 elements, int64 | 328.5 | 186.5 | 1.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 659.5 | 374.3 | 1.76× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 27,100.0 | 15,366.7 | 1.76× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 253,020.0 | 143,440.0 | 1.76× faster |
| less | 1,024 elements | 328.2 | 186.0 | 1.76× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,877.8 | 1,630.8 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| Contour: same column | 10,000 × 2, float64 | 150.0 | 85.0 | 1.76× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 275.8 | 156.2 | 1.77× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 7,700.0 | 4,362.5 | 1.77× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 7,612.5 | 4,312.5 | 1.77× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 396.7 | 224.8 | 1.77× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 149,638.0 | 84,762.0 | 1.77× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,835.5 | 94,492.2 | 1.77× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 10,571.4 | 5,985.7 | 1.77× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 166,683.6 | 94,297.3 | 1.77× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 276.6 | 156.2 | 1.77× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 165,663.2 | 93,568.1 | 1.77× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 27,000.0 | 15,233.3 | 1.77× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 27,533.3 | 15,533.3 | 1.77× faster |
| integer add | 1,024 elements, int64 | 385.3 | 217.3 | 1.77× faster |
| bitwise not | 1,024 elements | 365.9 | 206.3 | 1.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,700.0 | 2,650.0 | 1.77× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 382.5 | 215.5 | 1.77× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 7,700.0 | 4,337.5 | 1.78× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 764.5 | 430.5 | 1.78× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 1,133,899.7 | 638,233.0 | 1.78× faster |
| full | 1,024 elements | 633.0 | 356.3 | 1.78× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 383.0 | 215.5 | 1.78× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 160,376.0 | 90,146.0 | 1.78× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 146,452.2 | 82,315.1 | 1.78× faster |
| greater equal | 1,024 elements | 327.7 | 184.2 | 1.78× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 356.0 | 200.0 | 1.78× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 6,789.2 | 3,812.2 | 1.78× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 375.5 | 210.8 | 1.78× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 360.0 | 202.0 | 1.78× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 271,279.8 | 152,100.0 | 1.78× faster |
| Array protocol: iter | 1,024 int64 elements | 15,172.0 | 8,501.6 | 1.78× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 10,585.7 | 5,928.6 | 1.79× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 765.5 | 428.5 | 1.79× faster |
| power | 3 elements | 209.6 | 117.3 | 1.79× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 108,394.0 | 60,666.0 | 1.79× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,081.6 | 1,164.1 | 1.79× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 166,332.3 | 93,006.6 | 1.79× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 2,300.0 | 1,285.7 | 1.79× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 145,856.0 | 81,527.9 | 1.79× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 399.0 | 223.0 | 1.79× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 27,200.0 | 15,200.0 | 1.79× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 79,933.3 | 44,666.7 | 1.79× faster |
| integer operator.absolute | 1,024 elements, int64 | 370.4 | 207.0 | 1.79× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 145,902.0 | 81,504.9 | 1.79× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 150,434.0 | 83,928.0 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 1,559.2 | 869.4 | 1.79× faster |
| integer operator.positive | 1,024 elements, int64 | 363.0 | 202.2 | 1.80× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 10,800.0 | 6,014.3 | 1.80× faster |
| arange: integer step float dtype | 576 elements | 446.3 | 248.5 | 1.80× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,592.5 | 92,761.6 | 1.80× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 80,900.0 | 45,033.3 | 1.80× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 166,072.5 | 92,432.9 | 1.80× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 126,333.0 | 70,300.0 | 1.80× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 10,757.1 | 5,985.7 | 1.80× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 10,785.7 | 6,000.0 | 1.80× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 177.4 | 98.7 | 1.80× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 1,127,966.3 | 627,033.0 | 1.80× faster |
| in-place add | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place subtract | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place multiply | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place bitwise and | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place bitwise xor | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place left shift | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place right shift | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place bitwise or | 3 elements | 900.0 | 500.0 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 6,100.0 | 3,387.5 | 1.80× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 10,757.1 | 5,971.4 | 1.80× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 10,685.7 | 5,928.6 | 1.80× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 5,137.5 | 2,850.0 | 1.80× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 5,162.5 | 2,862.5 | 1.80× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 546.9 | 303.1 | 1.80× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 388.0 | 215.0 | 1.80× faster |
| pow | 3 elements | 213.3 | 118.1 | 1.81× faster |
| searchsorted | 1,024 elements | 7,768.2 | 4,300.0 | 1.81× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 535.2 | 296.1 | 1.81× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 5,175.0 | 2,862.5 | 1.81× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 536.7 | 296.9 | 1.81× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 10,800.0 | 5,971.4 | 1.81× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,209.1 | 7,854.5 | 1.81× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 605.8 | 334.8 | 1.81× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 304.0 | 168.0 | 1.81× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 145,679.5 | 80,486.1 | 1.81× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 5,137.5 | 2,837.5 | 1.81× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 290.0 | 160.0 | 1.81× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 356.3 | 196.5 | 1.81× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 166,541.2 | 91,858.6 | 1.81× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 131,566.7 | 72,566.7 | 1.81× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 776,539.8 | 428,300.0 | 1.81× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 521.0 | 287.3 | 1.81× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 355.5 | 196.0 | 1.81× faster |
| Arguments: astype dtype | 8 × 3, float64 | 168.5 | 92.7 | 1.82× faster |
| isinf | 1,024 elements | 337.5 | 185.8 | 1.82× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,357.5 | 1,846.5 | 1.82× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 508.3 | 279.3 | 1.82× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 6,942.9 | 3,814.3 | 1.82× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 536.3 | 294.5 | 1.82× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 349.8 | 191.8 | 1.82× faster |
| empty | 3 elements | 92.9 | 51.0 | 1.82× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 1,167,533.0 | 639,400.0 | 1.83× faster |
| Arguments: ones like shape | 512 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 375.0 | 205.2 | 1.83× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 5,962.5 | 3,262.5 | 1.83× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 16,150.0 | 8,833.3 | 1.83× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 384.0 | 210.0 | 1.83× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 406.0 | 222.0 | 1.83× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 6,150.0 | 3,362.5 | 1.83× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 16,499.8 | 9,016.7 | 1.83× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 6,985.7 | 3,814.3 | 1.83× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 7,014.3 | 3,828.6 | 1.83× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 511.2 | 279.0 | 1.83× faster |
| integer operator.equal | 1,024 elements, int64 | 339.7 | 185.3 | 1.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| sqrt out **Below 2.0×** | 8 elements | 220.0 | 120.0 | 1.83× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 352.0 | 192.0 | 1.83× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| operator.right shift | 1,024 elements | 483.5 | 263.4 | 1.84× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 5,790.9 | 3,154.5 | 1.84× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 243,360.0 | 132,479.8 | 1.84× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 6,200.0 | 3,375.0 | 1.84× faster |
| arange: integer step float dtype | 10,000 elements | 3,146.5 | 1,712.5 | 1.84× faster |
| integer operator.invert | 1,024 elements, int64 | 371.5 | 202.1 | 1.84× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 386.0 | 210.0 | 1.84× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 6,275.0 | 3,412.5 | 1.84× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,736.4 | 3,118.2 | 1.84× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,357.1 | 1,281.0 | 1.84× faster |
| operator.left shift | 1,024 elements | 453.2 | 246.2 | 1.84× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,700.0 | 44,366.3 | 1.84× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 16,066.7 | 8,716.7 | 1.84× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 379.0 | 205.5 | 1.84× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 830.0 | 450.0 | 1.84× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 273,800.0 | 148,440.0 | 1.84× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 5,854.5 | 3,172.7 | 1.85× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 1,206,299.7 | 653,433.0 | 1.85× faster |
| integer abs | 1,024 elements, int64 | 384.0 | 208.0 | 1.85× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 6,025.0 | 3,262.5 | 1.85× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 555.5 | 300.8 | 1.85× faster |
| integer operator.greater equal | 1,024 elements, int64 | 343.3 | 185.8 | 1.85× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 83,133.3 | 44,966.7 | 1.85× faster |
| zeros | 3 elements | 94.6 | 51.2 | 1.85× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 380.0 | 205.5 | 1.85× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 1,704.5 | 921.8 | 1.85× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,191.7 | 2,266.7 | 1.85× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 28,433.3 | 15,366.7 | 1.85× faster |
| bitwise and | 1,024 elements | 402.2 | 217.4 | 1.85× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 250.0 | 135.0 | 1.85× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 17,100.0 | 9,233.3 | 1.85× faster |
| Arguments: ravel multi index modes | 512 elements | 2,020.0 | 1,090.0 | 1.85× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 381.0 | 205.5 | 1.85× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 3,938.1 | 2,123.8 | 1.85× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 6,050.0 | 3,262.5 | 1.85× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 519.0 | 279.8 | 1.86× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,936.4 | 6,972.7 | 1.86× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 380.5 | 205.0 | 1.86× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 380.5 | 205.0 | 1.86× faster |
| bitwise xor | 1,024 elements | 403.9 | 217.6 | 1.86× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 390.0 | 210.0 | 1.86× faster |
| integer not equal | 1,024 elements, int64 | 344.7 | 185.6 | 1.86× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 6,900.0 | 3,714.3 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 536.3 | 288.7 | 1.86× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,158.3 | 2,237.5 | 1.86× faster |
| arcsinh | 3 elements | 220.0 | 118.3 | 1.86× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 347.5 | 186.8 | 1.86× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 85,233.0 | 45,800.0 | 1.86× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 84,199.7 | 45,233.3 | 1.86× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 276,319.8 | 148,360.0 | 1.86× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,790.9 | 3,109.1 | 1.86× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 7,185.7 | 3,857.1 | 1.86× faster |
| integer operator.greater | 1,024 elements, int64 | 344.5 | 184.9 | 1.86× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,827.3 | 1,516.0 | 1.86× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 8,487.5 | 4,550.0 | 1.87× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 349.5 | 187.2 | 1.87× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 68,700.0 | 36,780.0 | 1.87× faster |
| integer operator.subtract | 1,024 elements, int64 | 399.4 | 213.8 | 1.87× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,731.0 | 1,461.5 | 1.87× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 6,942.9 | 3,714.3 | 1.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 386.0 | 206.5 | 1.87× faster |
| Arguments: full like shape | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| tan | 3 elements | 173.7 | 92.9 | 1.87× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 28,800.0 | 15,400.0 | 1.87× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 360.5 | 192.7 | 1.87× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 8,512.5 | 4,550.0 | 1.87× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 3,957.1 | 2,114.3 | 1.87× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 802,119.8 | 428,260.0 | 1.87× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 420.5 | 224.5 | 1.87× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 6,300.0 | 3,362.5 | 1.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 454.0 | 242.3 | 1.87× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 263.0 | 140.2 | 1.88× faster |
| integer operator.power | 3 elements, int64 | 207.7 | 110.7 | 1.88× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 201,120.0 | 107,139.8 | 1.88× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 7,000.0 | 3,728.6 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 541.4 | 288.3 | 1.88× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,195.8 | 2,233.3 | 1.88× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 10,148.2 | 5,400.0 | 1.88× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,057.1 | 2,157.1 | 1.88× faster |
| variable-count repeat | 512 elements, float64, contiguous | 7,900.0 | 4,200.0 | 1.88× faster |
| Array protocol: reversed | 1,024 int64 elements | 15,394.5 | 8,184.4 | 1.88× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 387.5 | 206.0 | 1.88× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 387.5 | 206.0 | 1.88× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 380.0 | 202.0 | 1.88× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 9,033.3 | 4,800.0 | 1.88× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 386.0 | 205.0 | 1.88× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 5,383.3 | 2,858.3 | 1.88× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 388.5 | 206.3 | 1.88× faster |
| integer operator.less equal | 1,024 elements, int64 | 343.5 | 182.3 | 1.88× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,047.6 | 2,147.6 | 1.88× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 16,400.0 | 8,700.0 | 1.89× faster |
| not equal | 1,024 elements | 350.0 | 185.6 | 1.89× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 257.5 | 136.5 | 1.89× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 26,284.0 | 13,932.5 | 1.89× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,616,559.8 | 856,679.8 | 1.89× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 376.5 | 199.5 | 1.89× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 7,171.4 | 3,800.0 | 1.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 383.3 | 203.0 | 1.89× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 379.5 | 201.0 | 1.89× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 1,656.1 | 875.4 | 1.89× faster |
| integer operator.less | 1,024 elements, int64 | 341.4 | 180.5 | 1.89× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 412.5 | 218.0 | 1.89× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 3,872.7 | 2,045.5 | 1.89× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,475.8 | 2,361.7 | 1.90× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 284,620.0 | 150,120.0 | 1.90× faster |
| integer operator.add | 1,024 elements, int64 | 404.1 | 213.1 | 1.90× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,009.5 | 2,114.3 | 1.90× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 380.5 | 200.5 | 1.90× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 372.0 | 196.0 | 1.90× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 486.5 | 256.2 | 1.90× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 393.0 | 207.0 | 1.90× faster |
| bitwise or | 1,024 elements | 404.0 | 212.5 | 1.90× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 810.0 | 426.0 | 1.90× faster |
| sinh | 3 elements | 226.7 | 119.2 | 1.90× faster |
| operator.xor | 1,024 elements | 403.4 | 212.1 | 1.90× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 3,904.8 | 2,052.4 | 1.90× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 382.5 | 201.0 | 1.90× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 216.5 | 113.8 | 1.90× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,000.0 | 4,200.0 | 1.90× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 383.0 | 201.0 | 1.91× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 383.0 | 201.0 | 1.91× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 379.3 | 199.0 | 1.91× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 393.0 | 206.0 | 1.91× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 383.5 | 201.0 | 1.91× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 23,880.0 | 12,500.0 | 1.91× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 821.5 | 430.0 | 1.91× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,208.8 | 1,156.1 | 1.91× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 417.5 | 218.5 | 1.91× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 302.0 | 158.0 | 1.91× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 410.0 | 214.5 | 1.91× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 353.2 | 184.7 | 1.91× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 394.0 | 206.0 | 1.91× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,201.8 | 1,150.9 | 1.91× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,863.6 | 2,018.2 | 1.91× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 390.0 | 203.5 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 353.2 | 184.2 | 1.92× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 343.3 | 179.0 | 1.92× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 3,890.9 | 2,027.3 | 1.92× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 394.5 | 205.5 | 1.92× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,061.9 | 2,114.3 | 1.92× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 82,466.7 | 42,866.7 | 1.92× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,214.3 | 2,190.5 | 1.92× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 84,166.7 | 43,733.3 | 1.92× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 199,060.0 | 103,320.0 | 1.93× faster |
| Arguments: empty like shape | 512 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 298.4 | 154.7 | 1.93× faster |
| Arguments: transpose axes | 512 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 440.0 | 227.5 | 1.93× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 551.6 | 285.2 | 1.93× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 390.5 | 201.5 | 1.94× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 354.3 | 182.8 | 1.94× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 325,819.8 | 167,980.0 | 1.94× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,166.7 | 2,147.6 | 1.94× faster |
| arange: float stop | 10,000 elements | 3,138.7 | 1,617.7 | 1.94× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 199,520.0 | 102,820.0 | 1.94× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,863.6 | 1,990.9 | 1.94× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 416.5 | 214.5 | 1.94× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,163.2 | 1,114.0 | 1.94× faster |
| cos | 3 elements | 176.5 | 90.9 | 1.94× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,287.1 | 1,691.4 | 1.94× faster |
| Arguments: fromiter count | 8 Python integers | 364.5 | 187.5 | 1.94× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 369.5 | 190.0 | 1.94× faster |
| arccos | 3 elements | 174.5 | 89.7 | 1.94× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 27,054.5 | 13,901.5 | 1.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 730.0 | 375.1 | 1.95× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 97,138.0 | 49,862.0 | 1.95× faster |
| Arguments: index tuple | 512 × 3, float64 | 760.0 | 390.0 | 1.95× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 8,966.7 | 4,600.0 | 1.95× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,175.4 | 1,115.8 | 1.95× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 350.0 | 179.5 | 1.95× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 200,260.0 | 102,600.0 | 1.95× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,277.2 | 1,166.7 | 1.95× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 9,873.0 | 5,058.0 | 1.95× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 366.0 | 187.5 | 1.95× faster |
| Contour: isfinite all | 4,096 elements | 939.6 | 481.3 | 1.95× faster |
| variable-count repeat | 512 elements, float64, reversed | 8,200.5 | 4,200.0 | 1.95× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 10,628.6 | 5,442.9 | 1.95× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,882.8 | 1,476.0 | 1.95× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 1,696.5 | 868.4 | 1.95× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 366.5 | 187.5 | 1.95× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,381.8 | 6,845.5 | 1.95× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 231.7 | 118.5 | 1.96× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 9,907.8 | 5,066.0 | 1.96× faster |
| size | 1,024 elements | 122.2 | 62.5 | 1.96× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 423.5 | 216.5 | 1.96× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 84,000.0 | 42,933.0 | 1.96× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,300.4 | 1,685.9 | 1.96× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 432.0 | 220.5 | 1.96× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 368.5 | 188.0 | 1.96× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 368.5 | 188.0 | 1.96× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,842,139.4 | 939,779.8 | 1.96× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 413.3 | 210.8 | 1.96× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,277.2 | 1,161.4 | 1.96× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 348.8 | 177.8 | 1.96× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 368.0 | 187.5 | 1.96× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 530.0 | 270.0 | 1.96× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 437.1 | 222.7 | 1.96× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 5,366.7 | 2,733.3 | 1.96× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 436.0 | 222.0 | 1.96× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 253.5 | 129.0 | 1.97× faster |
| isfinite | 1,024 elements | 328.7 | 167.2 | 1.97× faster |
| size | 3 elements | 115.0 | 58.5 | 1.97× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 400.5 | 203.5 | 1.97× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 172.8 | 87.7 | 1.97× faster |
| log10 | 3 elements | 221.0 | 112.3 | 1.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 385.0 | 195.5 | 1.97× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 304.7 | 154.7 | 1.97× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 304.7 | 154.7 | 1.97× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,243.9 | 1,138.6 | 1.97× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 370.5 | 188.0 | 1.97× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,753.2 | 889.3 | 1.97× faster |
| arange: descending float | 10,000 elements | 3,177.0 | 1,611.0 | 1.97× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 27,233.3 | 13,800.0 | 1.97× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 321.7 | 163.0 | 1.97× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 254.2 | 128.8 | 1.97× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 370.5 | 187.5 | 1.98× faster |
| variable-count repeat | 512 elements, int64, reversed | 8,300.0 | 4,200.0 | 1.98× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 225.5 | 114.0 | 1.98× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 372.0 | 188.0 | 1.98× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 372.0 | 188.0 | 1.98× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 372.0 | 188.0 | 1.98× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 372.0 | 188.0 | 1.98× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 374.0 | 189.0 | 1.98× faster |
| around.decimals | 1,024 elements | 1,712.0 | 864.7 | 1.98× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,257.9 | 1,140.4 | 1.98× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 10,757.1 | 5,428.6 | 1.98× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 250.8 | 126.5 | 1.98× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 60,729.5 | 30,630.0 | 1.98× faster |
| integer operator.not equal | 1,024 elements, int64 | 368.4 | 185.7 | 1.98× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,016.0 | 5,050.0 | 1.98× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 10,771.4 | 5,428.6 | 1.98× faster |
| sin | 3 elements | 174.6 | 87.9 | 1.99× faster |
| arange: bool | 1 elements | 193.7 | 97.5 | 1.99× faster |
| arange: fractional step | 10,000 elements | 3,198.0 | 1,607.5 | 1.99× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 27,333.3 | 13,733.3 | 1.99× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 759,733.3 | 381,433.0 | 1.99× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,776,599.2 | 1,894,699.6 | 1.99× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 374.0 | 187.5 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,319.1 | 661.3 | 1.99× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,073.5 | 1,540.0 | 2.00× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 376.5 | 188.5 | 2.00× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 10,814.3 | 5,414.3 | 2.00× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 425.8 | 213.1 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,315.2 | 657.8 | 2.00× faster |
| round.decimals | 1,024 elements | 1,705.0 | 852.8 | 2.00× faster |
| in-place true divide | 3 elements | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 306.2 | 153.1 | 2.00× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 27,533.3 | 13,766.7 | 2.00× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 400.0 | 200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,286.7 | 643.4 | 2.00× faster |
| arctan2 | 3 elements | 212.7 | 106.3 | 2.00× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,871.8 | 1,435.5 | 2.00× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 3,793.0 | 1,895.5 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 544.1 | 271.9 | 2.00× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,215.1 | 1,106.6 | 2.00× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 7, float64 | 129,636.1 | 64,756.0 | 2.00× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 3,725.0 | 1,860.5 | 2.00× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,454.3 | 1,225.3 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,282.4 | 639.5 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 555.5 | 277.0 | 2.01× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 350.5 | 174.8 | 2.01× faster |
| expm1 | 3 elements | 219.8 | 109.5 | 2.01× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 538.3 | 267.8 | 2.01× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 129,252.1 | 64,286.0 | 2.01× faster |
| Output reuse: minimum: paired column views, shared, separate | 512 rows, parent width 9, float64 | 380.5 | 189.0 | 2.01× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,410.0 | 700.0 | 2.01× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 137,740.1 | 68,308.0 | 2.02× faster |
| Output reuse: divide | 512 × 3, float64 | 564.8 | 280.0 | 2.02× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 453.5 | 224.8 | 2.02× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 11,672.7 | 5,781.8 | 2.02× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,519.8 | 1,247.5 | 2.02× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 225,540.0 | 111,640.0 | 2.02× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 28,033.3 | 13,866.7 | 2.02× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 84,033.3 | 41,566.7 | 2.02× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,019.3 | 998.2 | 2.02× faster |
| arange: float dtype | 10,000 elements | 3,155.0 | 1,558.2 | 2.02× faster |
| Arguments: empty like shape | 8 × 3, float64 | 192.5 | 95.0 | 2.03× faster |
| divide | 1,024 elements | 431.7 | 213.0 | 2.03× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,869.3 | 1,413.5 | 2.03× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,057.1 | 1,995.2 | 2.03× faster |
| concatenate | 1,024 elements | 601.0 | 295.5 | 2.03× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,421.3 | 1,189.5 | 2.04× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 11,057.1 | 5,428.6 | 2.04× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 11,071.4 | 5,428.6 | 2.04× faster |
| Arguments: unique equal nan | 512 elements | 5,375.0 | 2,635.0 | 2.04× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 422.5 | 207.0 | 2.04× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,828.8 | 1,385.8 | 2.04× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 731.0 | 358.0 | 2.04× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 380.0 | 186.0 | 2.04× faster |
| full like | 1,024 elements | 740.0 | 362.0 | 2.04× faster |
| Output reuse: power | 8 × 3, float64 | 461.5 | 225.8 | 2.04× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 105,396.0 | 51,540.0 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 363.5 | 177.8 | 2.05× faster |
| Output reuse: sqrt | 15 × 9, float64, column-major input and output | 233.3 | 114.0 | 2.05× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 4,850.0 | 2,366.7 | 2.05× faster |
| log1p | 3 elements | 224.5 | 109.5 | 2.05× faster |
| Output reuse: minimum: paired column views, mixed, separate | 512 rows, parent width 3, float64 | 387.5 | 189.0 | 2.05× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,708.0 | 1,319.5 | 2.05× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 124,366.3 | 60,533.3 | 2.05× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 414.0 | 201.5 | 2.05× faster |
| frombuffer | 1,024 elements | 136.2 | 66.2 | 2.06× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 4,800.0 | 2,333.3 | 2.06× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 12,027.3 | 5,845.5 | 2.06× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 31,775.5 | 15,437.0 | 2.06× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,686.0 | 818.8 | 2.06× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,893.8 | 1,405.0 | 2.06× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,166.2 | 566.2 | 2.06× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 28,433.3 | 13,800.0 | 2.06× faster |
| Output reuse: fmin: paired column views, independent, separate | 512 rows, parent width 9, float64 | 473.5 | 229.5 | 2.06× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,827.0 | 1,368.8 | 2.07× faster |
| exp | 3 elements | 217.0 | 105.0 | 2.07× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 739.5 | 357.5 | 2.07× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 448.0 | 216.4 | 2.07× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,789.3 | 1,346.7 | 2.07× faster |
| ndim | 1,024 elements | 107.8 | 52.0 | 2.07× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 28,833.3 | 13,900.0 | 2.07× faster |
| squeeze | 1 × 16 × 64 | 173.7 | 83.8 | 2.07× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 3,241.7 | 1,562.5 | 2.07× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 125,933.3 | 60,666.7 | 2.08× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 507.3 | 244.0 | 2.08× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 11,228.6 | 5,400.0 | 2.08× faster |
| logical or | 1,024 elements | 627.8 | 301.9 | 2.08× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 1,900.0 | 912.5 | 2.08× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 350.0 | 168.0 | 2.08× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 225,279.8 | 108,100.0 | 2.08× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 227,879.8 | 109,340.0 | 2.08× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 1,954.2 | 937.5 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 443.0 | 212.5 | 2.08× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,216.0 | 1,542.5 | 2.08× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 82,500.0 | 39,566.7 | 2.09× faster |
| Output reuse: vecdot | 8 × 3, float64 | 425.0 | 203.8 | 2.09× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 1,701.8 | 815.8 | 2.09× faster |
| Output reuse: isnan | 512 × 3, float64 | 342.8 | 164.0 | 2.09× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 3,866.7 | 1,850.0 | 2.09× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 3,266.7 | 1,562.5 | 2.09× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,600.0 | 2,200.0 | 2.09× faster |
| Arguments: bincount minlength | 8 elements | 221.7 | 106.0 | 2.09× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 3,295.8 | 1,575.0 | 2.09× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 14,730.5 | 7,036.5 | 2.09× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 215.5 | 102.7 | 2.10× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 5, float64 | 398.5 | 190.0 | 2.10× faster |
| arange: bool | 2 elements | 204.5 | 97.5 | 2.10× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,515.0 | 1,197.8 | 2.10× faster |
| in-place mod | 1,024 elements | 2,100.0 | 1,000.0 | 2.10× faster |
| Contour: same column | 1,000 × 2, float64 | 123.0 | 58.5 | 2.10× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 5, float64 | 403.0 | 191.5 | 2.10× faster |
| arange: float stop | 576 elements | 438.7 | 208.3 | 2.11× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 14,794.5 | 7,020.0 | 2.11× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 82,033.3 | 38,900.0 | 2.11× faster |
| arctan | 3 elements | 217.7 | 103.2 | 2.11× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 94,714.0 | 44,900.0 | 2.11× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,707.5 | 809.3 | 2.11× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 4, float64 | 405.5 | 192.0 | 2.11× faster |
| arcsin | 3 elements | 223.0 | 105.5 | 2.11× faster |
| isfinite | 3 elements | 216.2 | 102.2 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 534.4 | 252.3 | 2.12× faster |
| ndim | 3 elements | 98.5 | 46.5 | 2.12× faster |
| Array protocol: contains | 1,024 int64 elements | 871.1 | 411.1 | 2.12× faster |
| Contour: same column | 40 × 2, float64 | 124.0 | 58.5 | 2.12× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 123,133.3 | 58,066.7 | 2.12× faster |
| Arguments: index tuple | 8 × 3, float64 | 701.8 | 330.5 | 2.12× faster |
| Array method: flatten | 3 elements | 128.4 | 60.5 | 2.12× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,924.0 | 1,376.5 | 2.12× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 3,900.0 | 1,833.3 | 2.13× faster |
| minimum | 512 × 1, float64 | 382.0 | 179.5 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,333.6 | 1,093.7 | 2.13× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 1,787.5 | 837.5 | 2.13× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 125,833.3 | 58,933.3 | 2.14× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 147,684.0 | 69,166.0 | 2.14× faster |
| Output reuse: sign | 512 × 3, float64 | 779.0 | 364.8 | 2.14× faster |
| isscalar | 1,024 elements | 314.5 | 147.0 | 2.14× faster |
| Contour: flatnonzero sparse | 16,384 elements | 2,425.0 | 1,133.3 | 2.14× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 1,671.9 | 780.7 | 2.14× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 147,290.0 | 68,640.0 | 2.15× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,161.9 | 1,938.0 | 2.15× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 14,356.5 | 6,685.0 | 2.15× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,878.3 | 1,339.5 | 2.15× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,210.8 | 1,493.5 | 2.15× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,375.0 | 2,035.0 | 2.15× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 73,533.3 | 34,166.7 | 2.15× faster |
| Array method: totuples | 3 × 3 float64 | 224.5 | 104.2 | 2.15× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 454.5 | 211.0 | 2.15× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,716.0 | 1,260.5 | 2.15× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 225,120.0 | 104,460.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,713.3 | 1,721.9 | 2.16× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 4,300.2 | 1,993.7 | 2.16× faster |
| Output reuse: floor | 15 × 9, float64, column-major input and output | 212.5 | 98.5 | 2.16× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,451.0 | 2,060.0 | 2.16× faster |
| Output reuse: round | 512 × 3, float64 | 620.7 | 287.3 | 2.16× faster |
| frombuffer.writable | 1,024 elements | 150.7 | 69.7 | 2.16× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 450.5 | 208.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,730.9 | 1,722.3 | 2.17× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,185,679.2 | 1,931,179.8 | 2.17× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 95,246.9 | 43,939.8 | 2.17× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 1,636.4 | 754.5 | 2.17× faster |
| vector norm: ord=1, axis=0 | 512 elements | 894.0 | 412.0 | 2.17× faster |
| Contour: add row in-place | 32 × 3, float64 | 491.5 | 226.5 | 2.17× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 376.5 | 173.5 | 2.17× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 503.0 | 231.7 | 2.17× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 88,230.1 | 40,642.0 | 2.17× faster |
| frombuffer.writable | 3 elements | 145.5 | 67.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,456.3 | 670.3 | 2.17× faster |
| ravel multi index | 1,024 elements | 3,520.7 | 1,620.5 | 2.17× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 246,774.1 | 113,498.1 | 2.17× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 79,415.5 | 36,515.5 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 531.2 | 244.1 | 2.18× faster |
| Array method: copy | 3 elements | 127.3 | 58.5 | 2.18× faster |
| log | 3 elements | 219.5 | 100.7 | 2.18× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 378.0 | 173.5 | 2.18× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 95,951.4 | 44,031.8 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,100.0 | 2.18× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 377.5 | 173.0 | 2.18× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 339,160.0 | 155,400.0 | 2.18× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 376.5 | 172.5 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 731.6 | 335.2 | 2.18× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 248,826.1 | 113,954.1 | 2.18× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 84,600.0 | 38,733.3 | 2.18× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 480.0 | 219.8 | 2.18× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 379.0 | 173.5 | 2.18× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 378.0 | 173.0 | 2.18× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 5,375.0 | 2,458.3 | 2.19× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 419,133.3 | 191,666.7 | 2.19× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 126,752.1 | 57,948.0 | 2.19× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 2,657.1 | 1,214.3 | 2.19× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 379.0 | 173.0 | 2.19× faster |
| Contour: add row in-place | 31 × 3, float64 | 491.0 | 224.0 | 2.19× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 11,900.0 | 5,428.6 | 2.19× faster |
| log2 | 3 elements | 219.2 | 100.0 | 2.19× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 380.5 | 173.5 | 2.19× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 5,391.7 | 2,458.3 | 2.19× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 379.5 | 173.0 | 2.19× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 215.0 | 98.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,315.6 | 1,055.1 | 2.19× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,373.2 | 1,991.8 | 2.20× faster |
| Arguments: sort axis | 8 × 3, float64 | 573.2 | 261.0 | 2.20× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,028.6 | 1,833.3 | 2.20× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 95,682.4 | 43,543.1 | 2.20× faster |
| Arguments: bincount weights | 8 elements | 241.7 | 110.0 | 2.20× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,071.4 | 1,852.4 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,485.2 | 675.4 | 2.20× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 314.7 | 143.1 | 2.20× faster |
| Arguments: reshape copy | 512 × 3, float64 | 770.0 | 350.0 | 2.20× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 2,200.0 | 1,000.0 | 2.20× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 384.0 | 174.5 | 2.20× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 12,827.3 | 5,827.3 | 2.20× faster |
| Contour: readonly view | 36 × 2, float64 | 131.0 | 59.5 | 2.20× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,439.0 | 4,740.2 | 2.20× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,108,579.4 | 957,239.6 | 2.20× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 88,096.0 | 39,984.0 | 2.20× faster |
| Contour: readonly view | 12 × 2, float64 | 130.0 | 59.0 | 2.20× faster |
| sign | 1,024 elements | 586.9 | 266.2 | 2.20× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 1,905.1 | 863.7 | 2.21× faster |
| frombuffer | 3 elements | 135.7 | 61.5 | 2.21× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 383.0 | 173.5 | 2.21× faster |
| Output reuse: invert | 15 × 9, int64, column-major input and output | 260.5 | 118.0 | 2.21× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 92,791.9 | 41,995.6 | 2.21× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 126,424.1 | 57,214.0 | 2.21× faster |
| Output reuse: negative | 15 × 9, float64, column-major input and output | 254.3 | 115.0 | 2.21× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 10,569.5 | 4,779.3 | 2.21× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 381.5 | 172.5 | 2.21× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 381.5 | 172.5 | 2.21× faster |
| Contour: readonly view | 1,000 × 2, float64 | 130.5 | 59.0 | 2.21× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 95,860.4 | 43,290.3 | 2.21× faster |
| count nonzero | 3 elements | 154.5 | 69.8 | 2.22× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,640.0 | 740.0 | 2.22× faster |
| array | 3 elements | 166.9 | 75.2 | 2.22× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 5,350.0 | 2,412.0 | 2.22× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 5, float64 | 417.0 | 188.0 | 2.22× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 385.0 | 173.5 | 2.22× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 69,251.5 | 31,208.0 | 2.22× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 387.5 | 174.5 | 2.22× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 451.0 | 203.0 | 2.22× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 277.2 | 124.8 | 2.22× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,704.5 | 766.7 | 2.22× faster |
| Output reuse: minimum | 512 × 3, float64 | 671.0 | 301.5 | 2.23× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 386.5 | 173.5 | 2.23× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 384.5 | 172.5 | 2.23× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 254.2 | 114.0 | 2.23× faster |
| Contour: readonly view | 100 × 2, float64 | 130.5 | 58.5 | 2.23× faster |
| Output reuse: absolute | 15 × 9, float64, column-major input and output | 219.2 | 98.3 | 2.23× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,166.7 | 1,866.7 | 2.23× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 256.3 | 114.8 | 2.23× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 387.5 | 173.5 | 2.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,022.7 | 905.5 | 2.23× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 2,723.8 | 1,219.0 | 2.23× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,528.5 | 8,739.8 | 2.23× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 2,714.3 | 1,214.3 | 2.24× faster |
| isscalar | 3 elements | 355.5 | 159.0 | 2.24× faster |
| Output reuse: maximum | 512 × 3, float64 | 674.5 | 301.5 | 2.24× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,025.0 | 905.1 | 2.24× faster |
| Output reuse: concatenate | 8 × 3, float64 | 411.8 | 184.0 | 2.24× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,350.0 | 1,050.0 | 2.24× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 389.5 | 174.0 | 2.24× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 76,566.7 | 34,200.0 | 2.24× faster |
| Array method: readonly_view | 3 elements | 126.5 | 56.5 | 2.24× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 133,964.1 | 59,784.0 | 2.24× faster |
| radians | 3 elements | 168.6 | 75.2 | 2.24× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 22,862.5 | 10,200.0 | 2.24× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 248,162.1 | 110,688.1 | 2.24× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 389.0 | 173.5 | 2.24× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 5,466.0 | 2,436.0 | 2.24× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 389.0 | 173.0 | 2.25× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,752.9 | 42,118.1 | 2.25× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 248,790.1 | 110,576.1 | 2.25× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 390.5 | 173.5 | 2.25× faster |
| Output reuse: multiply | 15 × 9, float64, column-major input and output | 248.7 | 110.5 | 2.25× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,661.5 | 737.8 | 2.25× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 11,227.3 | 4,981.8 | 2.25× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 8, float64 | 425.0 | 188.5 | 2.25× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 2,781.0 | 1,233.3 | 2.25× faster |
| Output reuse: clip | 512 × 3, float64 | 1,373.3 | 609.0 | 2.25× faster |
| isnan | 1,024 elements | 341.7 | 151.5 | 2.26× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 462.5 | 205.0 | 2.26× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 395.0 | 175.0 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 423.4 | 187.5 | 2.26× faster |
| result type | 1,024 elements | 95.7 | 42.4 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 731.3 | 323.4 | 2.26× faster |
| Output reuse: fmax: paired column views, independent, separate | 512 rows, parent width 9, float64 | 505.5 | 223.5 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 1,896.5 | 838.3 | 2.26× faster |
| Output reuse: divide | 15 × 9, float64, column-major input and output | 264.7 | 117.0 | 2.26× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 230,920.0 | 102,040.0 | 2.26× faster |
| Arguments: full array fill | 8 × 3, float64 | 339.5 | 150.0 | 2.26× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 1,886.3 | 832.0 | 2.27× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,828.6 | 1,247.6 | 2.27× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 251.8 | 111.0 | 2.27× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 2,766.7 | 1,219.0 | 2.27× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,100.0 | 2.27× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 90,760.0 | 39,930.0 | 2.27× faster |
| remainder | 3 elements | 193.4 | 85.1 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,483.6 | 652.3 | 2.27× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 1,904.7 | 837.5 | 2.27× faster |
| count nonzero | 1,024 elements | 394.7 | 173.5 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 1,902.0 | 835.9 | 2.28× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,701.3 | 747.2 | 2.28× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 280.8 | 123.2 | 2.28× faster |
| result type | 3 elements | 102.3 | 44.9 | 2.28× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 8, float64 | 435.5 | 191.0 | 2.28× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 2,866.7 | 1,257.1 | 2.28× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 12,422.0 | 5,440.0 | 2.28× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 2,084.2 | 912.3 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 328.5 | 143.7 | 2.29× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 283.5 | 124.0 | 2.29× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 5,516.0 | 2,412.0 | 2.29× faster |
| Array protocol: pickle | 1,024 int64 elements | 2,569.4 | 1,120.3 | 2.29× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 86,613.0 | 37,750.0 | 2.29× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 696,279.8 | 303,439.8 | 2.29× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 226,960.0 | 98,880.0 | 2.30× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,169.5 | 1,816.5 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 430.5 | 187.5 | 2.30× faster |
| Array method: readonly_view | 1,024 elements | 129.7 | 56.5 | 2.30× faster |
| Arguments: sort descending | 512 × 3, float64 | 5,995.0 | 2,610.0 | 2.30× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,184.6 | 515.4 | 2.30× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,232.0 | 1,840.0 | 2.30× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 259,142.1 | 112,644.1 | 2.30× faster |
| floor divide | 3 elements | 194.5 | 84.5 | 2.30× faster |
| Output reuse: less | 512 × 3, float64 | 472.0 | 205.0 | 2.30× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 245.3 | 106.5 | 2.30× faster |
| Output reuse: greater | 512 × 3, float64 | 473.3 | 205.5 | 2.30× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,617.2 | 701.5 | 2.31× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,840.0 | 15,542.5 | 2.31× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 645.8 | 280.0 | 2.31× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 244.5 | 106.0 | 2.31× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 249,500.0 | 108,160.0 | 2.31× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 14,071.2 | 6,099.1 | 2.31× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 14,042.0 | 6,083.6 | 2.31× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 649.0 | 281.0 | 2.31× faster |
| Output reuse: greater equal | 512 × 3, float64 | 474.8 | 205.5 | 2.31× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 286.5 | 124.0 | 2.31× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 5,968.5 | 2,579.0 | 2.31× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,992,158.8 | 1,724,099.4 | 2.32× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 8, float64 | 442.5 | 191.0 | 2.32× faster |
| Arguments: transpose axes | 8 × 3, float64 | 230.0 | 99.3 | 2.32× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,000,119.6 | 862,979.8 | 2.32× faster |
| hypot | 3 elements | 190.9 | 82.3 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 329.7 | 142.2 | 2.32× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,385.7 | 1,890.5 | 2.32× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 74,600.0 | 32,133.3 | 2.32× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 14,134.1 | 6,086.7 | 2.32× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 2,721.9 | 1,171.8 | 2.32× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 14,088.2 | 6,062.6 | 2.32× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 5,409.1 | 2,327.3 | 2.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,300.5 | 1,850.0 | 2.32× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 5,390.9 | 2,318.2 | 2.33× faster |
| Output reuse: less equal | 512 × 3, float64 | 479.2 | 206.0 | 2.33× faster |
| mod | 3 elements | 200.8 | 86.3 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,213.3 | 950.8 | 2.33× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 7,824.5 | 3,359.5 | 2.33× faster |
| ones like | 1,024 elements | 842.5 | 361.5 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 558.2 | 239.5 | 2.33× faster |
| Output reuse: positive | 512 × 3, float64 | 633.0 | 271.5 | 2.33× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 487.5 | 209.0 | 2.33× faster |
| Output reuse: left shift | 512 × 3, int64 | 649.8 | 278.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 5,409.1 | 2,318.2 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 433.2 | 185.6 | 2.33× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,171.4 | 1,357.1 | 2.34× faster |
| Output reuse: right shift | 512 × 3, int64 | 652.3 | 279.0 | 2.34× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,730.0 | 740.0 | 2.34× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,161.9 | 1,352.4 | 2.34× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 95,436.6 | 40,815.3 | 2.34× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 5,738.0 | 2,453.5 | 2.34× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,812.5 | 775.0 | 2.34× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 175,469.9 | 75,024.0 | 2.34× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 248.0 | 106.0 | 2.34× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,114.1 | 903.5 | 2.34× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 85,333.3 | 36,466.7 | 2.34× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.2 | 279.5 | 2.34× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 260,950.1 | 111,412.1 | 2.34× faster |
| nonzero | 3 elements | 299.3 | 127.7 | 2.34× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 83,400.0 | 35,566.7 | 2.34× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 516.8 | 220.3 | 2.35× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 2,647.6 | 1,128.6 | 2.35× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,195.2 | 1,361.9 | 2.35× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,248.3 | 958.3 | 2.35× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 95,866.9 | 40,835.3 | 2.35× faster |
| Output reuse: equal | 512 × 3, float64 | 482.0 | 205.2 | 2.35× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 484.0 | 206.0 | 2.35× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,350.0 | 1,000.0 | 2.35× faster |
| arange: descending float | 576 elements | 470.0 | 200.0 | 2.35× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 559.4 | 237.9 | 2.35× faster |
| Contour: flatnonzero sparse | 10,000 elements | 1,740.0 | 740.0 | 2.35× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,181.0 | 1,352.4 | 2.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 1,700.0 | 2.35× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 292.0 | 124.0 | 2.35× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,190.5 | 1,352.4 | 2.36× faster |
| Arguments: array dtype | 512 × 3, int64 | 66,390.1 | 28,110.0 | 2.36× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 249.3 | 105.5 | 2.36× faster |
| deg2rad | 3 elements | 168.6 | 71.3 | 2.36× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,100.0 | 2.36× faster |
| Output reuse: subtract | 15 × 9, float64, column-major input and output | 253.0 | 107.0 | 2.36× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 488.0 | 206.3 | 2.37× faster |
| arange: fractional step | 576 elements | 473.3 | 200.0 | 2.37× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 9,900.0 | 4,183.3 | 2.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 2,632.0 | 1,112.1 | 2.37× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,936.0 | 818.0 | 2.37× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 9,866.7 | 4,166.7 | 2.37× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 9,866.7 | 4,166.7 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 541.4 | 228.5 | 2.37× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 66,279.0 | 27,966.5 | 2.37× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 2,866.7 | 1,209.5 | 2.37× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 5,472.7 | 2,309.1 | 2.37× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 6,167.0 | 2,601.0 | 2.37× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,764.7 | 744.3 | 2.37× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 9,883.3 | 4,166.7 | 2.37× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 9,883.3 | 4,166.7 | 2.37× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 9,883.3 | 4,166.7 | 2.37× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,807.4 | 39,963.6 | 2.37× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,772.3 | 747.0 | 2.37× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 262,134.1 | 110,418.1 | 2.37× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 2,827.3 | 1,190.9 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 9,900.0 | 4,166.7 | 2.38× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 9,900.0 | 4,166.7 | 2.38× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 5,509.1 | 2,318.2 | 2.38× faster |
| rad2deg | 3 elements | 168.6 | 70.9 | 2.38× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,195.2 | 1,342.9 | 2.38× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 5,472.7 | 2,300.0 | 2.38× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 5,472.7 | 2,300.0 | 2.38× faster |
| positive | 1,024 elements | 499.9 | 210.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,050.0 | 2.38× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 2,676.2 | 1,123.8 | 2.38× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 255.5 | 107.3 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 549.2 | 230.5 | 2.38× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,223.8 | 1,352.4 | 2.38× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 422,300.0 | 176,833.3 | 2.39× faster |
| integer floor divide | 3 elements, int64 | 197.5 | 82.7 | 2.39× faster |
| reshape | 1,024 elements | 354.7 | 148.5 | 2.39× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 569.5 | 238.3 | 2.39× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,953.5 | 816.5 | 2.39× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,626.5 | 1,515.7 | 2.39× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,215.5 | 2,596.5 | 2.39× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 1,484.6 | 620.0 | 2.39× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 5,509.1 | 2,300.0 | 2.40× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 11,781.8 | 4,918.2 | 2.40× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 434.4 | 181.2 | 2.40× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 5,460.0 | 2,278.0 | 2.40× faster |
| squared length | 128 values, packed bool | 140.3 | 58.5 | 2.40× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,880.4 | 39,567.8 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,073.8 | 864.8 | 2.40× faster |
| degrees | 3 elements | 171.0 | 71.3 | 2.40× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 88,727.4 | 36,998.1 | 2.40× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 261,900.1 | 109,188.1 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 300.8 | 125.4 | 2.40× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 88,888.1 | 37,035.6 | 2.40× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 419.0 | 174.5 | 2.40× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 95,949.1 | 39,957.8 | 2.40× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,489.2 | 620.0 | 2.40× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 96,018.5 | 39,942.0 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,004.3 | 833.6 | 2.40× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 78,352.0 | 32,580.0 | 2.40× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 95,894.2 | 39,848.0 | 2.41× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 21,937.5 | 9,112.5 | 2.41× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 6,483.0 | 2,691.0 | 2.41× faster |
| where(condition): 1d | 512 elements | 940.0 | 390.0 | 2.41× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,490.8 | 618.5 | 2.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 2,632.8 | 1,091.8 | 2.41× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,464.0 | 607.0 | 2.41× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,228.6 | 1,338.1 | 2.41× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,763.5 | 730.8 | 2.41× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 2,828.6 | 1,171.4 | 2.41× faster |
| integer remainder | 3 elements, int64 | 197.2 | 81.6 | 2.42× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 539.8 | 223.4 | 2.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| empty like | 3 elements | 168.0 | 69.5 | 2.42× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 2,728.6 | 1,128.6 | 2.42× faster |
| unique | 1,024 elements | 6,728.3 | 2,782.2 | 2.42× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 83,933.3 | 34,700.0 | 2.42× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 11,790.9 | 4,872.7 | 2.42× faster |
| 2D tile | 48 × 64, reps (2, 3) | 4,867.2 | 2,011.2 | 2.42× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,496.9 | 618.5 | 2.42× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,758.0 | 1,965.0 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 302.7 | 125.0 | 2.42× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 78,668.0 | 32,476.0 | 2.42× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,468.6 | 38,978.1 | 2.42× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,500.0 | 618.5 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 552.3 | 227.7 | 2.43× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,383.5 | 14,174.0 | 2.43× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 11,954.5 | 4,927.3 | 2.43× faster |
| integer mod | 3 elements, int64 | 197.8 | 81.5 | 2.43× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 9,466.7 | 3,900.0 | 2.43× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,180.0 | 1,310.0 | 2.43× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 95,909.6 | 39,503.1 | 2.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 2,742.9 | 1,128.6 | 2.43× faster |
| Output reuse: assign bool to bool | 576 elements | 270.5 | 111.2 | 2.43× faster |
| count nonzero | 128 values, packed bool | 140.0 | 57.5 | 2.43× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 1,506.2 | 618.5 | 2.44× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,614.5 | 1,483.3 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 572.3 | 234.8 | 2.44× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 2,752.4 | 1,128.6 | 2.44× faster |
| Output reuse: square | 8 × 3, float64 | 190.2 | 78.0 | 2.44× faster |
| logical not | 3 elements | 174.7 | 71.6 | 2.44× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 24,849,739.0 | 10,185,235.0 | 2.44× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 288.0 | 118.0 | 2.44× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,510.8 | 618.5 | 2.44× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 17,100.0 | 7,000.0 | 2.44× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,500.0 | 613.8 | 2.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,400.0 | 1,800.0 | 2.44× faster |
| Contour: fill rows | 40 × 2, float64 | 409.5 | 167.5 | 2.44× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,217.6 | 907.0 | 2.44× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 2,747.6 | 1,123.8 | 2.44× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 371.8 | 152.0 | 2.45× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 31,400.0 | 12,833.3 | 2.45× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 11,972.7 | 4,890.9 | 2.45× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 560.9 | 228.9 | 2.45× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,785.0 | 1,544.3 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,056.6 | 838.3 | 2.45× faster |
| atleast 1d | 3 elements | 139.3 | 56.7 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,054.3 | 835.9 | 2.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 771.1 | 313.7 | 2.46× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 61,966.7 | 25,200.0 | 2.46× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,166.7 | 1,287.5 | 2.46× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 6,664.5 | 2,709.5 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 523.8 | 212.9 | 2.46× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 284.3 | 115.5 | 2.46× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 88,447.6 | 35,879.6 | 2.47× faster |
| random.rand | 1,024 elements | 3,561.8 | 1,444.8 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 2,655.1 | 1,075.8 | 2.47× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,646.5 | 667.0 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,079.3 | 842.2 | 2.47× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 2,881.0 | 1,166.7 | 2.47× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 31,466.7 | 12,733.3 | 2.47× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,419.6 | 39,410.1 | 2.47× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,759.9 | 95,770.6 | 2.47× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 231,709.7 | 93,686.0 | 2.47× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 231,819.1 | 93,676.5 | 2.47× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 12,981.8 | 5,245.5 | 2.47× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 149,670.3 | 60,470.0 | 2.48× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,439.3 | 581.2 | 2.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 747.3 | 301.6 | 2.48× faster |
| where(condition): 2d | 512 × 2 | 3,470.0 | 1,400.0 | 2.48× faster |
| atleast 1d | 1,024 elements | 140.8 | 56.7 | 2.48× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 282.7 | 114.0 | 2.48× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 25,112.5 | 10,112.5 | 2.48× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 436.7 | 175.8 | 2.48× faster |
| sign | 3 elements | 174.9 | 70.4 | 2.49× faster |
| Arguments: full array fill | 512 × 3, float64 | 1,690.0 | 680.0 | 2.49× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,150.0 | 1,266.7 | 2.49× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,154.5 | 4,881.8 | 2.49× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,073.8 | 832.0 | 2.49× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,206,179.6 | 885,039.8 | 2.49× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 438.3 | 175.8 | 2.49× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 358,240.0 | 143,660.0 | 2.49× faster |
| Array protocol: pickle | 3 int64 elements | 2,246.3 | 900.7 | 2.49× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 255.0 | 102.3 | 2.49× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 62,800.0 | 25,166.7 | 2.50× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 149,627.5 | 59,934.8 | 2.50× faster |
| concatenate | 3 elements | 319.0 | 127.8 | 2.50× faster |
| Arguments: argsort axis | 8 × 3, float64 | 674.3 | 270.0 | 2.50× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 68,433.3 | 27,400.0 | 2.50× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,203,639.6 | 881,960.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,750.0 | 700.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,768.0 | 706.8 | 2.50× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,765.5 | 705.7 | 2.50× faster |
| Contour: isfinite all | 2,048 elements | 776.3 | 310.3 | 2.50× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 89,199.9 | 35,642.1 | 2.50× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 390.5 | 156.0 | 2.50× faster |
| clip | 1,024 elements | 1,255.1 | 501.4 | 2.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,160.2 | 862.5 | 2.50× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 343.8 | 137.3 | 2.50× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 501.0 | 200.0 | 2.50× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 1,829.5 | 730.0 | 2.51× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 440.0 | 175.5 | 2.51× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 17,133.3 | 6,833.3 | 2.51× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 298.5 | 119.0 | 2.51× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 439.0 | 175.0 | 2.51× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 8,533.3 | 3,400.0 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 568.0 | 226.2 | 2.51× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,707.8 | 2,671.0 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 556.3 | 221.5 | 2.51× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 294.5 | 117.3 | 2.51× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 160.9 | 64.1 | 2.51× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,495.3 | 2,982.3 | 2.51× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,554.5 | 618.2 | 2.51× faster |
| fabs | 3 elements | 208.7 | 83.0 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,096.9 | 833.6 | 2.52× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 68,833.3 | 27,333.3 | 2.52× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 273.3 | 108.5 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,017.2 | 800.8 | 2.52× faster |
| Output reuse: not equal | 512 × 3, float64 | 520.3 | 206.5 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 573.0 | 227.3 | 2.52× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 73,533.3 | 29,166.7 | 2.52× faster |
| fromiter | 3 elements | 324.0 | 128.5 | 2.52× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 9,500.0 | 3,766.7 | 2.52× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,500.0 | 4,954.5 | 2.52× faster |
| Output reuse: assign float to bool | 576 elements | 271.3 | 107.5 | 2.52× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 255.5 | 101.3 | 2.52× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 5,309.5 | 2,103.5 | 2.52× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 462.0 | 183.0 | 2.52× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 296.7 | 117.5 | 2.53× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 254.5 | 100.8 | 2.53× faster |
| square | 3 elements | 212.3 | 84.0 | 2.53× faster |
| shape | 1,024 elements | 131.5 | 52.0 | 2.53× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,908.5 | 1,939.5 | 2.53× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,380.0 | 940.0 | 2.53× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 363.0 | 143.3 | 2.53× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 237,960.6 | 93,869.1 | 2.54× faster |
| positive | 3 elements | 166.1 | 65.5 | 2.54× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,500.0 | 4,927.3 | 2.54× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 8,375.5 | 3,301.0 | 2.54× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 292.5 | 115.2 | 2.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 2,819.9 | 1,110.2 | 2.54× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,062.0 | 417.5 | 2.54× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,182.0 | 1,643.0 | 2.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,312.1 | 908.2 | 2.55× faster |
| empty like | 1,024 elements | 192.2 | 75.5 | 2.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 543.7 | 213.3 | 2.55× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,804.0 | 1,491.3 | 2.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 508.2 | 199.2 | 2.55× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 365.0 | 143.0 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,042.2 | 800.0 | 2.55× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,156,739.8 | 453,100.0 | 2.55× faster |
| Arguments: tile reps | 512 × 3, float64 | 7,200.0 | 2,820.0 | 2.55× faster |
| signbit | 3 elements | 209.5 | 82.0 | 2.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.5 | 900.0 | 2.56× faster |
| shape | 3 elements | 118.3 | 46.3 | 2.56× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 421.5 | 164.8 | 2.56× faster |
| sqrt | 3 elements | 166.7 | 65.2 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,055.1 | 803.1 | 2.56× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,730.5 | 676.3 | 2.56× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 164.1 | 64.1 | 2.56× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 164.1 | 64.1 | 2.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 541.4 | 211.3 | 2.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 560.5 | 218.7 | 2.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 184.5 | 72.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,738.3 | 1,068.4 | 2.56× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 86,170.1 | 33,618.0 | 2.56× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,640.1 | 2,590.0 | 2.56× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,123,219.8 | 437,640.0 | 2.57× faster |
| Output reuse: add | 15 × 9, float64, column-major input and output | 275.5 | 107.3 | 2.57× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 79,033.3 | 30,766.7 | 2.57× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,125,859.8 | 438,200.0 | 2.57× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 257.8 | 100.2 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 2,803.5 | 1,089.8 | 2.57× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 292.0 | 113.5 | 2.57× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,094.7 | 814.0 | 2.57× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,096.5 | 814.0 | 2.58× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 423,033.3 | 164,166.7 | 2.58× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,901.7 | 2,290.2 | 2.58× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 252.0 | 97.7 | 2.58× faster |
| Output reuse: radians | 8 × 3, float64 | 201.8 | 78.2 | 2.58× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 84,600.0 | 32,800.0 | 2.58× faster |
| Output reuse: degrees | 8 × 3, float64 | 202.5 | 78.5 | 2.58× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 31,300.0 | 12,133.3 | 2.58× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 343.7 | 133.2 | 2.58× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 2,883.3 | 1,116.7 | 2.58× faster |
| fmax | 3 elements | 242.8 | 94.0 | 2.58× faster |
| Output reuse: signbit | 8 × 3, float64 | 187.2 | 72.5 | 2.58× faster |
| integer positive | 3 elements, int64 | 172.7 | 66.8 | 2.58× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 2,875.0 | 1,112.5 | 2.58× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 2,690.0 | 1,040.0 | 2.59× faster |
| Output reuse: assign int to bool | 576 elements | 272.2 | 105.3 | 2.59× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 31,300.0 | 12,100.0 | 2.59× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,646.5 | 636.5 | 2.59× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 306.2 | 118.4 | 2.59× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,729.5 | 14,194.5 | 2.59× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 544.9 | 210.5 | 2.59× faster |
| Output reuse: rint | 8 × 3, float64 | 185.7 | 71.8 | 2.59× faster |
| negative | 3 elements | 173.3 | 67.0 | 2.59× faster |
| integer minimum | 3 elements, int64 | 193.4 | 74.6 | 2.59× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 77,800.0 | 30,000.0 | 2.59× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 535,099.8 | 206,200.0 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 559.8 | 215.6 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 537.5 | 207.0 | 2.60× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,143.0 | 1,594.0 | 2.60× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,667.0 | 641.3 | 2.60× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 279.5 | 107.5 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 416.4 | 160.2 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,217.2 | 852.7 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 552.7 | 212.5 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,220.7 | 853.5 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 419.9 | 161.3 | 2.60× faster |
| integer abs | 3 elements, int64 | 165.5 | 63.5 | 2.60× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 91,979,845.3 | 35,305,704.5 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 540.6 | 207.4 | 2.61× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,232.8 | 1,624.0 | 2.61× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 2,900.0 | 1,112.5 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,093.8 | 803.1 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,091.0 | 801.6 | 2.61× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 2,891.7 | 1,108.3 | 2.61× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,518.2 | 581.8 | 2.61× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 13,464.5 | 5,157.5 | 2.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,417.2 | 925.8 | 2.61× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 23,837.5 | 9,125.0 | 2.61× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 2,895.8 | 1,108.3 | 2.61× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 408.6 | 156.3 | 2.61× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,700.0 | 650.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 70,100.0 | 26,800.0 | 2.62× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 2,920.8 | 1,116.7 | 2.62× faster |
| trunc | 3 elements | 210.0 | 80.3 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,417.2 | 923.4 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,096.5 | 800.8 | 2.62× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 9,159.5 | 3,497.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,114.1 | 807.0 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 552.7 | 210.9 | 2.62× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,388.5 | 1,673.5 | 2.62× faster |
| arange | 3 elements | 196.7 | 75.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.63× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,937.5 | 737.5 | 2.63× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,106.3 | 801.6 | 2.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 556.6 | 211.7 | 2.63× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,099.6 | 798.4 | 2.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,496.9 | 1,709.4 | 2.63× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 37,422.5 | 14,224.5 | 2.63× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,219.1 | 842.6 | 2.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 553.5 | 210.2 | 2.63× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,737.3 | 659.0 | 2.64× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 465.5 | 176.5 | 2.64× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 8,533.3 | 3,233.3 | 2.64× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,307.5 | 1,631.5 | 2.64× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,416.0 | 536.3 | 2.64× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 160.9 | 60.9 | 2.64× faster |
| arange: integer step | 576 elements | 475.5 | 180.0 | 2.64× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,232.0 | 844.9 | 2.64× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,086.0 | 789.5 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,116.8 | 800.8 | 2.64× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 4,583.3 | 1,733.3 | 2.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 415.2 | 157.0 | 2.64× faster |
| Output reuse: logical not | 8 × 3, float64 | 193.7 | 73.3 | 2.65× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 2,933.3 | 1,108.3 | 2.65× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,196,479.8 | 451,839.8 | 2.65× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 12,663.6 | 4,781.8 | 2.65× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 2,925.0 | 1,104.2 | 2.65× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 421,300.0 | 159,000.0 | 2.65× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 165.6 | 62.5 | 2.65× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,070.2 | 780.7 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,240.6 | 844.9 | 2.65× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 412.5 | 155.5 | 2.65× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 290.0 | 109.3 | 2.65× faster |
| copy | 1,024 elements | 406.2 | 153.0 | 2.66× faster |
| isnan | 3 elements | 213.7 | 80.5 | 2.66× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 72,966.7 | 27,466.7 | 2.66× faster |
| Output reuse: floor | 8 × 3, float64 | 190.0 | 71.5 | 2.66× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 309.0 | 116.3 | 2.66× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 425.8 | 160.2 | 2.66× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,073.0 | 403.5 | 2.66× faster |
| Output reuse: isinf | 8 × 3, float64 | 193.5 | 72.8 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,130.1 | 800.8 | 2.66× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,150.0 | 2,686.0 | 2.66× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 416.4 | 156.3 | 2.66× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,555.9 | 1,709.4 | 2.67× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,215.0 | 1,581.3 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 412.5 | 154.7 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| Output reuse: ceil | 8 × 3, float64 | 190.7 | 71.5 | 2.67× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,801.5 | 674.8 | 2.67× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 4,583.3 | 1,716.7 | 2.67× faster |
| column stack | 1,024 elements | 1,396.8 | 523.0 | 2.67× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 270,345.2 | 101,222.7 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 421.5 | 157.8 | 2.67× faster |
| floor | 3 elements | 173.2 | 64.8 | 2.67× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 26,633.3 | 9,966.7 | 2.67× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,078.5 | 403.5 | 2.67× faster |
| ceil | 3 elements | 173.7 | 65.0 | 2.67× faster |
| Output reuse: isnan | 8 × 3, float64 | 195.2 | 73.0 | 2.67× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 17,033.3 | 6,366.7 | 2.68× faster |
| Output reuse: isfinite | 8 × 3, float64 | 194.0 | 72.5 | 2.68× faster |
| operator.floordiv | 3 elements | 204.6 | 76.5 | 2.68× faster |
| Output reuse: trunc | 8 × 3, float64 | 192.0 | 71.8 | 2.68× faster |
| Output reuse: divmod | 512 × 3, float64 | 11,238.0 | 4,198.5 | 2.68× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 414.1 | 154.7 | 2.68× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 26,600.0 | 9,933.3 | 2.68× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 2,101.8 | 784.2 | 2.68× faster |
| diagonal | 1 × 3 | 323.0 | 120.5 | 2.68× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 61,833.3 | 23,066.7 | 2.68× faster |
| divide | 3 elements | 186.5 | 69.6 | 2.68× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 273,446.7 | 101,982.7 | 2.68× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 270,870.9 | 100,985.2 | 2.68× faster |
| integer absolute | 3 elements, int64 | 168.6 | 62.8 | 2.68× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,053.8 | 765.3 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 364.8 | 135.9 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 364.8 | 135.9 | 2.68× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 8,500.0 | 3,166.7 | 2.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 522.3 | 194.5 | 2.68× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 18,973.0 | 7,064.7 | 2.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,151.6 | 800.8 | 2.69× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 271,443.2 | 101,021.0 | 2.69× faster |
| arange: float dtype | 576 elements | 472.3 | 175.7 | 2.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 426.2 | 158.6 | 2.69× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 4,975.0 | 1,850.0 | 2.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 554.7 | 206.3 | 2.69× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 16,500.0 | 6,133.3 | 2.69× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 26,633.3 | 9,900.0 | 2.69× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 26,633.3 | 9,900.0 | 2.69× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 26,633.3 | 9,900.0 | 2.69× faster |
| logical or | 3 elements | 186.6 | 69.4 | 2.69× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 550.3 | 204.5 | 2.69× faster |
| Output reuse: sign | 8 × 3, float64 | 198.5 | 73.7 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,262.9 | 840.6 | 2.69× faster |
| true divide | 3 elements | 187.8 | 69.7 | 2.69× faster |
| maximum | 3 elements | 189.1 | 70.2 | 2.69× faster |
| right shift | 3 elements | 185.5 | 68.9 | 2.69× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 421.1 | 156.3 | 2.69× faster |
| multiply | 3 elements | 188.3 | 69.9 | 2.70× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 19,097.0 | 7,084.2 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 505.5 | 187.5 | 2.70× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 423.4 | 157.0 | 2.70× faster |
| absolute | 3 elements | 168.0 | 62.3 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 556.2 | 206.3 | 2.70× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 422,933.3 | 156,766.7 | 2.70× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 26,633.3 | 9,866.7 | 2.70× faster |
| integer maximum | 3 elements, int64 | 191.2 | 70.8 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,117.5 | 784.2 | 2.70× faster |
| transpose | 16 × 64 | 229.0 | 84.8 | 2.70× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 679.2 | 251.3 | 2.70× faster |
| bitwise invert | 3 elements | 169.2 | 62.6 | 2.70× faster |
| divmod | 1,024 elements | 7,572.7 | 2,800.0 | 2.70× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 427.0 | 157.8 | 2.71× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 27,166.7 | 10,033.3 | 2.71× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 307.5 | 113.5 | 2.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 429.7 | 158.6 | 2.71× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 1,690.5 | 623.8 | 2.71× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 412.9 | 152.3 | 2.71× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,732.0 | 7,277.0 | 2.71× faster |
| logical and | 1,024 elements | 728.7 | 268.7 | 2.71× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 693.0 | 255.5 | 2.71× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 116,823.9 | 43,062.3 | 2.71× faster |
| Arguments: full like array fill | 512 × 3, float64 | 1,750.0 | 645.0 | 2.71× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 417.6 | 153.9 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 530.1 | 195.3 | 2.71× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,463.0 | 539.0 | 2.71× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 22,800.0 | 8,400.0 | 2.71× faster |
| bitwise xor | 3 elements | 187.1 | 68.9 | 2.72× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 117,438.4 | 43,236.8 | 2.72× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 423,666.7 | 155,966.7 | 2.72× faster |
| Array protocol: repr | 1,024 int64 elements | 13,092.5 | 4,819.0 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 416.0 | 153.1 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 562.9 | 207.0 | 2.72× faster |
| bitwise not | 3 elements | 169.8 | 62.4 | 2.72× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 26,666.7 | 9,800.0 | 2.72× faster |
| unravel index | 3 elements | 479.8 | 176.2 | 2.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,338.5 | 1,593.0 | 2.72× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,491.2 | 547.4 | 2.72× faster |
| invert | 3 elements | 170.7 | 62.6 | 2.72× faster |
| subtract | 3 elements | 190.9 | 70.0 | 2.73× faster |
| minimum | 3 elements | 193.3 | 70.8 | 2.73× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,423.0 | 521.0 | 2.73× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 26,700.0 | 9,766.7 | 2.73× faster |
| isinf | 3 elements | 216.0 | 79.0 | 2.73× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 696.0 | 254.5 | 2.73× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 425.4 | 155.5 | 2.74× faster |
| frombuffer.offset | 1,024 elements | 262.0 | 95.8 | 2.74× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,415.0 | 517.0 | 2.74× faster |
| integer negative | 3 elements, int64 | 172.7 | 63.1 | 2.74× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,771.8 | 647.0 | 2.74× faster |
| bitwise and | 3 elements | 185.7 | 67.8 | 2.74× faster |
| add | 3 elements | 189.8 | 69.3 | 2.74× faster |
| integer subtract | 3 elements, int64 | 190.8 | 69.6 | 2.74× faster |
| logical and | 3 elements | 194.0 | 70.8 | 2.74× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,977.0 | 7,287.5 | 2.74× faster |
| left shift | 3 elements | 188.8 | 68.8 | 2.74× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 75,300.0 | 27,400.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,399.6 | 873.1 | 2.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 8,533.3 | 3,100.0 | 2.75× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 425,066.7 | 154,366.7 | 2.75× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 961.8 | 349.2 | 2.75× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 8,633.3 | 3,133.3 | 2.76× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 168.0 | 60.9 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 416.0 | 150.8 | 2.76× faster |
| Output reuse: invert | 8 × 3, int64 | 189.8 | 68.7 | 2.76× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,261.5 | 456.9 | 2.76× faster |
| abs | 3 elements | 173.7 | 62.9 | 2.76× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 549.2 | 198.8 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,416.0 | 874.6 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,416.0 | 874.2 | 2.76× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 263.2 | 95.2 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 555.1 | 200.8 | 2.76× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 13,145.5 | 4,754.5 | 2.76× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 61,666.7 | 22,300.0 | 2.77× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 8,666.7 | 3,133.3 | 2.77× faster |
| frombuffer.offset | 3 elements | 249.8 | 90.3 | 2.77× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,084.5 | 752.8 | 2.77× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| Arguments: eye dtype | 512 × 3, int64 | 720.0 | 260.0 | 2.77× faster |
| fmin | 3 elements | 266.8 | 96.3 | 2.77× faster |
| copysign | 1,024 elements | 693.0 | 250.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,050.0 | 1,100.0 | 2.77× faster |
| integer add | 3 elements, int64 | 190.6 | 68.7 | 2.77× faster |
| integer operator.remainder | 3 elements, int64 | 214.1 | 77.2 | 2.77× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 16,466.7 | 5,933.3 | 2.78× faster |
| Output reuse: abs | 8 × 3, float64 | 193.0 | 69.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,000.0 | 360.0 | 2.78× faster |
| diagonal | 32 × 32 | 331.3 | 119.2 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,542.6 | 914.5 | 2.78× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,270.8 | 456.9 | 2.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,238.3 | 804.7 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 543.4 | 195.3 | 2.78× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,409.4 | 866.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,222.3 | 798.4 | 2.78× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 417.6 | 150.0 | 2.78× faster |
| Output reuse: positive | 8 × 3, float64 | 200.5 | 72.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 4,950.0 | 1,775.0 | 2.79× faster |
| reshape | 3 elements | 381.5 | 136.7 | 2.79× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,058.3 | 379.2 | 2.79× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 9,500.0 | 3,400.0 | 2.79× faster |
| logical xor | 1,024 elements | 711.4 | 254.6 | 2.79× faster |
| 3D vector absolute value | pre-existing rows | 170.6 | 61.0 | 2.80× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 421,200.0 | 150,666.7 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 422.7 | 151.2 | 2.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,168.0 | 775.4 | 2.80× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 305.5 | 109.2 | 2.80× faster |
| Output reuse: negative | 8 × 3, float64 | 193.0 | 69.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 420.7 | 150.4 | 2.80× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,129.8 | 760.5 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 418.0 | 149.2 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 418.0 | 149.2 | 2.80× faster |
| Output reuse: fabs | 8 × 3, float64 | 204.5 | 73.0 | 2.80× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 266,107.7 | 94,826.1 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,191.8 | 780.9 | 2.81× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 426.6 | 152.0 | 2.81× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 415.6 | 148.0 | 2.81× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,477.0 | 526.0 | 2.81× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 2,809.1 | 1,000.0 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 547.7 | 194.9 | 2.81× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 426.2 | 151.6 | 2.81× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 1,758.3 | 625.0 | 2.81× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 1,770.8 | 629.2 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,350.0 | 2.81× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,447.4 | 514.0 | 2.82× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 22,812.5 | 8,100.0 | 2.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 553.5 | 196.5 | 2.82× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,344.0 | 1,541.5 | 2.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 266,455.4 | 94,502.3 | 2.82× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 550.8 | 195.3 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 169.3 | 60.0 | 2.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 423.4 | 150.0 | 2.82× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 1,741.7 | 616.7 | 2.82× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 1,741.7 | 616.7 | 2.82× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 427.3 | 151.2 | 2.83× faster |
| arange: integer step | 10,000 elements | 2,839.2 | 1,003.2 | 2.83× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 9,533.3 | 3,366.7 | 2.83× faster |
| Arguments: prod dtype | 512 × 3, float64 | 3,795.0 | 1,340.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| Arguments: diag offset | 512 × 3, float64 | 510.0 | 180.0 | 2.83× faster |
| transpose | 1 × 3 | 210.5 | 74.2 | 2.84× faster |
| round | 1,024 elements | 598.2 | 210.9 | 2.84× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 4,695.0 | 1,655.0 | 2.84× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,705.5 | 3,771.8 | 2.84× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,075.0 | 1,083.3 | 2.84× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 425.8 | 150.0 | 2.84× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,012.3 | 708.8 | 2.84× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 1,764.6 | 620.8 | 2.84× faster |
| bitwise or | 3 elements | 190.8 | 67.1 | 2.84× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 17,066.7 | 6,000.0 | 2.84× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,270.5 | 1,501.3 | 2.84× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 740.0 | 260.0 | 2.85× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 17,286.3 | 6,071.3 | 2.85× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 425.0 | 149.2 | 2.85× faster |
| atleast 2d | 1,024 elements | 277.0 | 97.3 | 2.85× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 1,762.5 | 618.8 | 2.85× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,454.5 | 1,563.6 | 2.85× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 39,724.3 | 13,935.5 | 2.85× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 118,716.4 | 41,643.8 | 2.85× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,066.7 | 1,075.0 | 2.85× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 428.1 | 150.0 | 2.85× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 1,760.4 | 616.7 | 2.85× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,224.6 | 778.9 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 421.9 | 147.7 | 2.86× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,133.3 | 1,095.8 | 2.86× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 23,066.7 | 8,066.7 | 2.86× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 23,066.7 | 8,066.7 | 2.86× faster |
| rint | 3 elements | 229.0 | 80.0 | 2.86× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,568.0 | 896.9 | 2.86× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 23,100.0 | 8,066.7 | 2.86× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 23,100.0 | 8,066.7 | 2.86× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 23,100.0 | 8,066.7 | 2.86× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 23,100.0 | 8,066.7 | 2.86× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,555.0 | 543.0 | 2.86× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 419.5 | 146.5 | 2.86× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,490.0 | 520.0 | 2.87× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 23,033.3 | 8,033.3 | 2.87× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 13,463.6 | 4,690.9 | 2.87× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 23,100.0 | 8,033.3 | 2.88× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,093.5 | 728.0 | 2.88× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,545.8 | 537.5 | 2.88× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 476.7 | 165.8 | 2.88× faster |
| around | 1,024 elements | 668.3 | 232.2 | 2.88× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 1,103.5 | 383.5 | 2.88× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,347.0 | 468.0 | 2.88× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,058.3 | 1,062.5 | 2.88× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,591.7 | 900.0 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 1,816.4 | 630.5 | 2.88× faster |
| integer operator.positive | 3 elements, int64 | 189.2 | 65.6 | 2.88× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 17,446.6 | 6,052.2 | 2.88× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 120,206.2 | 41,692.1 | 2.88× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 360.5 | 125.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 545.3 | 189.1 | 2.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 422.7 | 146.5 | 2.89× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,575.0 | 545.8 | 2.89× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,633.3 | 912.5 | 2.89× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 4,666.7 | 1,616.7 | 2.89× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,012.3 | 696.5 | 2.89× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 638,779.8 | 220,900.0 | 2.89× faster |
| operator.divmod | 3 elements | 456.6 | 157.7 | 2.89× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 13,694.5 | 4,728.5 | 2.90× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 4,683.3 | 1,616.7 | 2.90× faster |
| divmod | 3 elements | 462.0 | 159.4 | 2.90× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 1,787.5 | 616.7 | 2.90× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 427.0 | 147.3 | 2.90× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,329.2 | 458.5 | 2.90× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 512.5 | 176.8 | 2.90× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,453.0 | 501.0 | 2.90× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 674.0 | 232.3 | 2.90× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,600.5 | 551.2 | 2.90× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,634.5 | 1,596.0 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 426.6 | 146.9 | 2.90× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,050.0 | 1,050.0 | 2.90× faster |
| integer multiply | 3 elements, int64 | 201.7 | 69.4 | 2.90× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,423.8 | 834.0 | 2.91× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 427.0 | 146.9 | 2.91× faster |
| integer equal | 3 elements, int64 | 183.0 | 62.9 | 2.91× faster |
| Contour: add row in-place | 47 × 2, float64 | 526.5 | 181.0 | 2.91× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,100.0 | 1,409.0 | 2.91× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,220.3 | 763.0 | 2.91× faster |
| Contour: add row in-place | 48 × 2, float64 | 534.0 | 183.5 | 2.91× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 461.7 | 158.6 | 2.91× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 555.5 | 190.6 | 2.91× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 553.5 | 189.8 | 2.92× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 556.2 | 190.6 | 2.92× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,338.8 | 1,486.8 | 2.92× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 463.3 | 158.6 | 2.92× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,438.5 | 492.3 | 2.92× faster |
| squared distance | 1,024 elements | 1,028.5 | 351.9 | 2.92× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 643.7 | 220.2 | 2.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 4,950.0 | 1,691.7 | 2.93× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,142.1 | 731.6 | 2.93× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,062.5 | 1,045.8 | 2.93× faster |
| atleast 2d | 3 elements | 278.5 | 95.0 | 2.93× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,066.7 | 1,045.8 | 2.93× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 8,663.5 | 2,954.0 | 2.93× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 18,075.0 | 6,162.5 | 2.93× faster |
| squeeze | 1 × 3 | 187.0 | 63.8 | 2.93× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 457.8 | 155.9 | 2.94× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 488.3 | 166.0 | 2.94× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 1,666.7 | 566.7 | 2.94× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 462.1 | 157.0 | 2.94× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,440.0 | 489.2 | 2.94× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,336.4 | 4,190.9 | 2.94× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 1,790.6 | 608.2 | 2.94× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,255.5 | 1,444.8 | 2.95× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,350.8 | 458.5 | 2.95× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,034.2 | 1,369.0 | 2.95× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,363.2 | 801.8 | 2.95× faster |
| integer divmod | 3 elements, int64 | 437.1 | 148.3 | 2.95× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 127,933.6 | 43,400.5 | 2.95× faster |
| greater equal | 3 elements | 197.7 | 67.0 | 2.95× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,352.3 | 458.5 | 2.95× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 23,500.0 | 7,966.7 | 2.95× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 23,500.0 | 7,966.7 | 2.95× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 3,414.3 | 1,157.1 | 2.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,750.0 | 3,300.0 | 2.95× faster |
| Arguments: take clip | 8 × 3, float64 | 465.5 | 157.5 | 2.96× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 4,583.3 | 1,550.0 | 2.96× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 294.2 | 99.5 | 2.96× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,371.9 | 801.8 | 2.96× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 3,423.8 | 1,157.1 | 2.96× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 128,395.1 | 43,390.5 | 2.96× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 294.5 | 99.5 | 2.96× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,801.8 | 3,646.5 | 2.96× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 3,414.3 | 1,152.4 | 2.96× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 3,414.3 | 1,152.4 | 2.96× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,087.5 | 1,041.7 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,512.9 | 847.7 | 2.96× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 23,733.3 | 8,000.0 | 2.97× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 558.6 | 188.3 | 2.97× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,200.0 | 3,100.0 | 2.97× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 9,200.0 | 3,100.0 | 2.97× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 9,200.0 | 3,100.0 | 2.97× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 418.8 | 141.0 | 2.97× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 457.0 | 153.9 | 2.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,800.0 | 3,300.0 | 2.97× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 24,366.7 | 8,200.0 | 2.97× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 459.8 | 154.7 | 2.97× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,527.3 | 849.2 | 2.98× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 9,185.7 | 3,085.7 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 423.4 | 142.2 | 2.98× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 4,616.7 | 1,550.0 | 2.98× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 554.7 | 185.9 | 2.98× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,183.3 | 1,066.7 | 2.98× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,200.0 | 736.8 | 2.99× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,499.0 | 502.0 | 2.99× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,525.8 | 845.7 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 361.7 | 121.1 | 2.99× faster |
| where | 3 elements | 387.6 | 129.6 | 2.99× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 4,958.3 | 1,658.3 | 2.99× faster |
| equal | 3 elements | 188.8 | 63.1 | 2.99× faster |
| Contour: add row in-place | 40 × 2, float64 | 520.5 | 174.0 | 2.99× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 420.7 | 140.6 | 2.99× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 190.0 | 63.5 | 2.99× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 423.4 | 141.4 | 2.99× faster |
| arange | 1,024 elements | 493.5 | 164.8 | 2.99× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 409.7 | 136.8 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 492.2 | 164.1 | 3.00× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 23,700.0 | 7,900.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,550.8 | 850.0 | 3.00× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 772.8 | 257.5 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 465.6 | 155.1 | 3.00× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 68,666.7 | 22,866.7 | 3.00× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,316,619.8 | 438,100.0 | 3.01× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 68,766.7 | 22,866.7 | 3.01× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,544.5 | 845.7 | 3.01× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,538.7 | 843.0 | 3.01× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 257,647.2 | 85,514.2 | 3.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,264.0 | 1,414.7 | 3.01× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 421.5 | 139.8 | 3.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,100.0 | 3,350.0 | 3.01× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,361.4 | 782.5 | 3.02× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 69,133.3 | 22,900.0 | 3.02× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 257,429.7 | 85,270.5 | 3.02× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 368.0 | 121.9 | 3.02× faster |
| bincount | 3 elements | 232.5 | 77.0 | 3.02× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 416.4 | 137.9 | 3.02× faster |
| less | 3 elements | 194.3 | 64.3 | 3.02× faster |
| not equal | 3 elements | 193.7 | 64.1 | 3.02× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 482.8 | 159.8 | 3.02× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,108.5 | 1,359.5 | 3.02× faster |
| Arguments: reshape copy | 8 × 3, float64 | 502.8 | 166.3 | 3.02× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 213,819.8 | 70,640.0 | 3.03× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 423.4 | 139.8 | 3.03× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 418.8 | 138.3 | 3.03× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 7,123.8 | 2,352.4 | 3.03× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,326.2 | 768.0 | 3.03× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 3,995.2 | 1,319.0 | 3.03× faster |
| Arguments: repeat counts | 8 × 3, float64 | 416.5 | 137.5 | 3.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,150.0 | 1,700.0 | 3.03× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 527.2 | 174.0 | 3.03× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,185.5 | 1,381.3 | 3.03× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 422.7 | 139.5 | 3.03× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,400.0 | 3,100.0 | 3.03× faster |
| copysign | 3 elements | 268.8 | 88.5 | 3.04× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 417.6 | 137.5 | 3.04× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 258,839.2 | 85,225.7 | 3.04× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 1,715.8 | 564.9 | 3.04× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,041.0 | 1,328.5 | 3.04× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 3,965.5 | 1,303.2 | 3.04× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,473.5 | 2,453.5 | 3.05× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 4,354.8 | 1,429.5 | 3.05× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,268.8 | 744.0 | 3.05× faster |
| Arguments: fromiter count | 512 Python integers | 6,100.0 | 2,000.0 | 3.05× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,769.0 | 1,563.5 | 3.05× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 258,269.2 | 84,642.7 | 3.05× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 424.6 | 139.1 | 3.05× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,270.2 | 1,398.0 | 3.05× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 254,140.0 | 83,180.0 | 3.06× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,294.7 | 750.9 | 3.06× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 53,100.0 | 17,366.7 | 3.06× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 786.8 | 257.3 | 3.06× faster |
| Arguments: searchsorted right | 512 elements | 520.0 | 170.0 | 3.06× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 53,333.3 | 17,433.3 | 3.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,100.0 | 3,300.0 | 3.06× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 468.7 | 153.1 | 3.06× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 469.1 | 153.1 | 3.06× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 852.5 | 278.0 | 3.07× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,200.0 | 3,000.0 | 3.07× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 424.2 | 138.3 | 3.07× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,900.0 | 2,900.0 | 3.07× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,900.0 | 2,900.0 | 3.07× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 10,614.3 | 3,457.1 | 3.07× faster |
| bool | scalar 3 | 172.0 | 56.0 | 3.07× faster |
| integer less equal | 3 elements, int64 | 196.7 | 64.0 | 3.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,788.7 | 906.6 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 255,020.0 | 82,800.0 | 3.08× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 53,300.0 | 17,300.0 | 3.08× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 600.8 | 194.9 | 3.08× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,277.2 | 738.6 | 3.08× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 1,721.1 | 557.9 | 3.08× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 53,166.7 | 17,233.3 | 3.09× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,414.0 | 782.5 | 3.09× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 83,000.0 | 26,900.0 | 3.09× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 9,614.3 | 3,114.3 | 3.09× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 1,827.1 | 591.7 | 3.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,801.2 | 906.6 | 3.09× faster |
| random.uniform | 1,024 elements | 4,555.7 | 1,474.2 | 3.09× faster |
| greater | 3 elements | 193.3 | 62.5 | 3.09× faster |
| Output reuse: copysign | 512 × 3, float64 | 864.5 | 279.5 | 3.09× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,305.0 | 1,390.7 | 3.10× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,076.0 | 1,316.5 | 3.10× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,814.5 | 908.6 | 3.10× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 482.8 | 155.9 | 3.10× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 10,800.0 | 3,485.7 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 424.0 | 136.7 | 3.10× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,005.7 | 1,291.5 | 3.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 299.5 | 96.5 | 3.10× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 27,133.3 | 8,733.3 | 3.11× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,038.5 | 1,299.5 | 3.11× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 9,950.0 | 3,200.0 | 3.11× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 469.5 | 150.8 | 3.11× faster |
| less equal | 3 elements | 198.4 | 63.7 | 3.11× faster |
| integer greater | 3 elements, int64 | 198.1 | 63.6 | 3.12× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 435.5 | 139.8 | 3.12× faster |
| integer operator.negative | 3 elements, int64 | 182.6 | 58.6 | 3.12× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 496.9 | 159.4 | 3.12× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,277.0 | 1,371.7 | 3.12× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,834.0 | 908.6 | 3.12× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 10,828.6 | 3,471.4 | 3.12× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 10,657.1 | 3,414.3 | 3.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 270,330.2 | 86,534.7 | 3.12× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,000.5 | 3,200.0 | 3.13× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 10,671.4 | 3,414.3 | 3.13× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,830.1 | 905.5 | 3.13× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 600.8 | 192.2 | 3.13× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,322.5 | 1,382.8 | 3.13× faster |
| Arguments: take wrap | 8 × 3, float64 | 476.8 | 152.5 | 3.13× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 217,459.8 | 69,540.0 | 3.13× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,282.3 | 1,369.3 | 3.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 469.1 | 150.0 | 3.13× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 606.2 | 193.8 | 3.13× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 481.6 | 153.9 | 3.13× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 270,207.7 | 86,313.5 | 3.13× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 472.3 | 150.8 | 3.13× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 379,760.0 | 121,240.0 | 3.13× faster |
| Contour: add row in-place | 36 × 2, float64 | 512.5 | 163.5 | 3.13× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 270,451.5 | 86,265.2 | 3.14× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 12,980.1 | 4,140.0 | 3.14× faster |
| integer greater equal | 3 elements, int64 | 199.2 | 63.5 | 3.14× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 250,774.1 | 79,907.6 | 3.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 468.4 | 149.2 | 3.14× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 270,106.2 | 86,030.7 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 700.0 | 3.14× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 214,960.0 | 68,380.0 | 3.14× faster |
| sort | 3 elements, non-monotonic | 452.8 | 144.0 | 3.14× faster |
| Output reuse: hypot | 8 × 3, float64 | 397.3 | 126.2 | 3.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,853.9 | 906.3 | 3.15× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 268.5 | 85.2 | 3.15× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 270,071.2 | 85,737.2 | 3.15× faster |
| diff | 1,024 elements | 1,137.3 | 361.0 | 3.15× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 472.7 | 150.0 | 3.15× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 27,100.0 | 8,600.0 | 3.15× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 84,166.7 | 26,700.0 | 3.15× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 270,299.5 | 85,741.2 | 3.15× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 27,133.3 | 8,600.0 | 3.16× faster |
| interp.periodic | 1,024 elements | 27,208.5 | 8,620.5 | 3.16× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 27,266.7 | 8,633.3 | 3.16× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,321.5 | 1,368.0 | 3.16× faster |
| 3D vector component-wise division | pre-existing rows | 202.2 | 64.0 | 3.16× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 490.2 | 155.1 | 3.16× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 265,640.0 | 84,000.0 | 3.16× faster |
| fmin.different | 3 elements | 257.7 | 81.5 | 3.16× faster |
| Array method: all | 1,024 elements | 596.1 | 188.4 | 3.16× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,305.0 | 1,360.2 | 3.16× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 271,075.4 | 85,639.2 | 3.17× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 82,833.3 | 26,166.7 | 3.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 270,774.2 | 85,469.2 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 468.0 | 147.7 | 3.17× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 513.5 | 162.0 | 3.17× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,881.5 | 1,224.2 | 3.17× faster |
| Array method: min | 1,024 elements | 364.3 | 114.9 | 3.17× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 272,158.7 | 85,792.0 | 3.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,200.5 | 2,900.0 | 3.17× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 271,089.8 | 85,439.2 | 3.17× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 270,461.6 | 85,238.2 | 3.17× faster |
| 2D vector component-wise division | pre-existing rows | 202.1 | 63.7 | 3.17× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 303,540.0 | 95,620.0 | 3.17× faster |
| integer operator.bitwise and | 3 elements, int64 | 202.2 | 63.7 | 3.17× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 3,612.5 | 1,137.5 | 3.18× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 250,525.8 | 78,859.1 | 3.18× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 10,857.1 | 3,414.3 | 3.18× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 559.0 | 175.8 | 3.18× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,243.9 | 705.3 | 3.18× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,050.0 | 1,271.7 | 3.18× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,697,959.4 | 533,019.8 | 3.19× faster |
| 3D vector unary plus | pre-existing rows | 186.0 | 58.4 | 3.19× faster |
| integer operator.absolute | 3 elements, int64 | 188.9 | 59.3 | 3.19× faster |
| cumprod | 1,024 elements | 3,528.2 | 1,106.9 | 3.19× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 1,785.0 | 560.0 | 3.19× faster |
| bool | scalar 1,024 | 153.0 | 48.0 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 490.6 | 153.9 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 497.3 | 155.9 | 3.19× faster |
| Array method: max | 1,024 elements | 364.5 | 114.2 | 3.19× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 27,233.3 | 8,533.3 | 3.19× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,144.5 | 1,298.5 | 3.19× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 55,666.7 | 17,433.3 | 3.19× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 55,666.7 | 17,433.3 | 3.19× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 251,603.8 | 78,768.1 | 3.19× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,308.0 | 1,347.7 | 3.20× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,693,379.4 | 529,599.8 | 3.20× faster |
| integer operator.invert | 3 elements, int64 | 188.9 | 59.1 | 3.20× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 55,566.7 | 17,366.7 | 3.20× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 632.4 | 197.7 | 3.20× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,533.3 | 479.2 | 3.20× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,013.0 | 1,254.0 | 3.20× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 271,900.2 | 84,920.0 | 3.20× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 606.6 | 189.5 | 3.20× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 5,700.1 | 1,780.0 | 3.20× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 42,457.3 | 13,246.0 | 3.21× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 483.6 | 150.8 | 3.21× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 564.5 | 175.8 | 3.21× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 267,400.0 | 83,240.0 | 3.21× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 55,500.0 | 17,266.7 | 3.21× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 474.6 | 147.7 | 3.21× faster |
| operator.xor | 3 elements | 206.3 | 64.2 | 3.21× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 22,187.5 | 6,900.0 | 3.22× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,342.3 | 1,350.0 | 3.22× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 387,959.8 | 120,600.0 | 3.22× faster |
| operator.right shift | 3 elements | 207.1 | 64.4 | 3.22× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 251,053.1 | 78,035.9 | 3.22× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,872.5 | 1,514.0 | 3.22× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,914.0 | 1,526.5 | 3.22× faster |
| operator.left shift | 3 elements | 206.5 | 64.1 | 3.22× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 3,625.0 | 1,125.0 | 3.22× faster |
| Output reuse: take | 8 × 3, float64 | 759.8 | 235.7 | 3.22× faster |
| 3D vector subtraction | pre-existing rows | 205.2 | 63.6 | 3.23× faster |
| vector norm: ord=3, axis=0 | 8 elements | 1,775.1 | 550.0 | 3.23× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 216,820.0 | 67,120.0 | 3.23× faster |
| Array method: prod | 3 elements | 370.0 | 114.5 | 3.23× faster |
| integer operator.subtract | 3 elements, int64 | 208.2 | 64.4 | 3.23× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,320.8 | 408.3 | 3.23× faster |
| 2D vector unary plus | pre-existing rows | 186.5 | 57.6 | 3.23× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 519.5 | 160.5 | 3.24× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 268,240.0 | 82,880.0 | 3.24× faster |
| integer less | 3 elements, int64 | 197.2 | 60.9 | 3.24× faster |
| Array method: sum | 1,024 elements | 417.1 | 128.8 | 3.24× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 27,766.7 | 8,566.7 | 3.24× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,426.6 | 748.0 | 3.24× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 5,018.2 | 1,545.5 | 3.25× faster |
| 2D vector subtraction | pre-existing rows | 205.2 | 63.2 | 3.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 634.8 | 195.3 | 3.25× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,017.7 | 1,236.0 | 3.25× faster |
| 3D vector negation | pre-existing rows | 189.5 | 58.3 | 3.25× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,486.2 | 456.9 | 3.25× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 843,579.8 | 259,300.0 | 3.25× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 17,975.0 | 5,525.0 | 3.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,064.9 | 634.4 | 3.25× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 73,266.7 | 22,500.0 | 3.26× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 496.5 | 152.3 | 3.26× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,976.5 | 1,218.8 | 3.26× faster |
| unique: return index | 512 elements | 7,185.0 | 2,200.0 | 3.27× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 218,266.7 | 66,766.7 | 3.27× faster |
| fliplr | 1,024 elements | 220.0 | 67.2 | 3.27× faster |
| 3D vector component-wise multiplication | pre-existing rows | 205.5 | 62.8 | 3.27× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,329.0 | 406.0 | 3.27× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 28,266.7 | 8,633.3 | 3.27× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 465.6 | 142.2 | 3.27× faster |
| 2D vector negation | pre-existing rows | 188.0 | 57.4 | 3.28× faster |
| integer operator.bitwise or | 3 elements, int64 | 211.6 | 64.5 | 3.28× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 84,300.0 | 25,700.0 | 3.28× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 516.4 | 157.4 | 3.28× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 510.2 | 155.5 | 3.28× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 219,666.7 | 66,933.3 | 3.28× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,323.0 | 403.0 | 3.28× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 17,399.9 | 5,300.0 | 3.28× faster |
| 2D vector component-wise multiplication | pre-existing rows | 203.3 | 61.9 | 3.28× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 643.0 | 195.7 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 623.8 | 189.8 | 3.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 528.9 | 160.9 | 3.29× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 50,400.0 | 15,333.3 | 3.29× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 6,904.8 | 2,100.0 | 3.29× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 874,299.6 | 265,620.0 | 3.29× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 1,791.7 | 543.7 | 3.30× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 217,933.3 | 66,100.0 | 3.30× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 731.3 | 221.7 | 3.30× faster |
| 2D vector addition | pre-existing rows | 204.3 | 62.0 | 3.30× faster |
| Arguments: full like array fill | 8 × 3, float64 | 401.8 | 121.7 | 3.30× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 85,833.3 | 26,000.0 | 3.30× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 531.6 | 160.9 | 3.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 495.7 | 150.0 | 3.30× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,530.8 | 463.1 | 3.31× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 6,942.8 | 2,100.0 | 3.31× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 514.1 | 155.5 | 3.31× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 76,633.3 | 23,166.7 | 3.31× faster |
| logical xor | 3 elements | 216.9 | 65.6 | 3.31× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 11,400.0 | 3,442.9 | 3.31× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 527.7 | 159.4 | 3.31× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 628.9 | 189.8 | 3.31× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 486.7 | 146.9 | 3.31× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 535.9 | 161.7 | 3.31× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 500.4 | 150.8 | 3.32× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,096.8 | 932.5 | 3.32× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 463.3 | 139.5 | 3.32× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,057.1 | 2,123.8 | 3.32× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 6,966.7 | 2,095.2 | 3.32× faster |
| flip | 3 elements | 247.8 | 74.5 | 3.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 522.3 | 157.0 | 3.33× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 13,250.0 | 3,983.3 | 3.33× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 236,920.0 | 71,220.0 | 3.33× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,176.2 | 2,157.1 | 3.33× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 532.8 | 160.2 | 3.33× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 17,300.0 | 5,200.0 | 3.33× faster |
| integer operator.add | 3 elements, int64 | 213.7 | 64.2 | 3.33× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 17,437.5 | 5,237.5 | 3.33× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 6,976.2 | 2,095.2 | 3.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 496.9 | 149.2 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,153.7 | 944.7 | 3.34× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 84,366.7 | 25,266.7 | 3.34× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,331.6 | 698.2 | 3.34× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 464.8 | 139.1 | 3.34× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,892.8 | 1,164.5 | 3.34× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,028.7 | 1,203.8 | 3.35× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 7,157.1 | 2,138.1 | 3.35× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 770.0 | 230.0 | 3.35× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 253,740.7 | 75,768.5 | 3.35× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 528.5 | 157.8 | 3.35× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,019.0 | 1,200.0 | 3.35× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 13,400.0 | 4,000.0 | 3.35× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 17,437.5 | 5,200.0 | 3.35× faster |
| array equal | 1,024 elements | 951.0 | 283.5 | 3.35× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 3,947.6 | 1,176.2 | 3.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,350.0 | 700.0 | 3.36× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,313.0 | 391.0 | 3.36× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 17,462.5 | 5,200.0 | 3.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 497.3 | 148.0 | 3.36× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 13,383.3 | 3,983.3 | 3.36× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 50,533.3 | 15,033.3 | 3.36× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 51,000.0 | 15,166.7 | 3.36× faster |
| vecdot | 1,024 elements | 767.3 | 228.0 | 3.37× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 17,587.5 | 5,225.0 | 3.37× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 3,895.2 | 1,157.1 | 3.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 523.4 | 155.5 | 3.37× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 2,724.6 | 809.2 | 3.37× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 4,966.7 | 1,475.0 | 3.37× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 472.3 | 140.2 | 3.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 532.8 | 158.2 | 3.37× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 13,416.7 | 3,983.3 | 3.37× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 4,941.7 | 1,466.7 | 3.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 499.6 | 148.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 717.5 | 212.5 | 3.38× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 13,450.0 | 3,983.3 | 3.38× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,491.7 | 441.7 | 3.38× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,042.7 | 1,197.0 | 3.38× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 468.4 | 138.7 | 3.38× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,041.7 | 308.3 | 3.38× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,016.2 | 1,188.5 | 3.38× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 257,760.5 | 76,251.0 | 3.38× faster |
| Array protocol: iter | 3 int64 elements | 272.0 | 80.5 | 3.38× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 13,416.7 | 3,966.7 | 3.38× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,721.1 | 508.8 | 3.38× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,283.3 | 379.2 | 3.38× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 51,133.3 | 15,100.0 | 3.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 257,894.2 | 76,122.2 | 3.39× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 720.0 | 212.5 | 3.39× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 257,361.5 | 75,949.5 | 3.39× faster |
| fliplr | 3 elements | 221.3 | 65.2 | 3.39× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 27,828.5 | 8,205.5 | 3.39× faster |
| fromiter | 1,024 elements | 17,296.8 | 5,098.8 | 3.39× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 13,790.9 | 4,063.6 | 3.39× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,036.2 | 1,189.3 | 3.39× faster |
| random.rand | 3 elements | 353.0 | 104.0 | 3.39× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 4,950.0 | 1,458.3 | 3.39× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 473.4 | 139.5 | 3.39× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 27,833.5 | 8,197.5 | 3.40× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,998.2 | 588.5 | 3.40× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,089.3 | 1,204.2 | 3.40× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,382.0 | 1,290.0 | 3.40× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 904.6 | 266.2 | 3.40× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 17,887.5 | 5,262.5 | 3.40× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 238,600.0 | 70,180.0 | 3.40× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,707.0 | 501.8 | 3.40× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,373.5 | 1,285.5 | 3.40× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 84,733.0 | 24,900.0 | 3.40× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 3,938.1 | 1,157.1 | 3.40× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 13,616.7 | 4,000.0 | 3.40× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 51,533.3 | 15,133.3 | 3.41× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 520.3 | 152.7 | 3.41× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 23,337.5 | 6,850.0 | 3.41× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 40,098.8 | 11,760.0 | 3.41× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,076.2 | 1,195.2 | 3.41× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,992.5 | 1,170.5 | 3.41× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 4,975.0 | 1,458.3 | 3.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 634.4 | 185.9 | 3.41× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,985.8 | 1,167.8 | 3.41× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 218,733.3 | 64,066.7 | 3.41× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 13,600.0 | 3,983.3 | 3.41× faster |
| integer not equal | 3 elements, int64 | 214.5 | 62.8 | 3.42× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,557,939.0 | 1,040,419.6 | 3.42× faster |
| integer operator.multiply | 3 elements, int64 | 220.8 | 64.4 | 3.43× faster |
| 3D vector addition | pre-existing rows | 205.7 | 60.0 | 3.43× faster |
| flip | 1,024 elements | 253.0 | 73.8 | 3.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 525.4 | 153.1 | 3.43× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 51,033.3 | 14,866.7 | 3.43× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 84,366.7 | 24,566.7 | 3.43× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,344.0 | 391.0 | 3.44× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,063.6 | 3,509.1 | 3.44× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,525,999.6 | 443,720.0 | 3.44× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,086.0 | 4,380.0 | 3.44× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 258,174.5 | 74,920.2 | 3.45× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 479.3 | 139.1 | 3.45× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 3,976.2 | 1,152.4 | 3.45× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 84,433.0 | 24,466.7 | 3.45× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 256,029.6 | 74,190.9 | 3.45× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,239.0 | 6,733.0 | 3.45× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 11,172.7 | 3,236.4 | 3.45× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,205.3 | 349.1 | 3.45× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,040.0 | 880.2 | 3.45× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 255,341.2 | 73,861.7 | 3.46× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,223.7 | 353.6 | 3.46× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,004.8 | 1,157.1 | 3.46× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 503.8 | 145.5 | 3.46× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 468.0 | 135.2 | 3.46× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 53,000.0 | 15,300.0 | 3.46× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 59,272.5 | 17,103.0 | 3.47× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 54,066.7 | 15,600.0 | 3.47× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,801,379.4 | 519,439.8 | 3.47× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 51,733.3 | 14,900.0 | 3.47× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,493.7 | 718.0 | 3.47× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,447.6 | 2,142.9 | 3.48× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 53,200.0 | 15,300.0 | 3.48× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 53,433.3 | 15,366.7 | 3.48× faster |
| round.decimals | 3 elements | 1,240.8 | 356.7 | 3.48× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 23,875.0 | 6,862.5 | 3.48× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 256,214.1 | 73,638.7 | 3.48× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 77,033.3 | 22,133.3 | 3.48× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 506.2 | 145.3 | 3.48× faster |
| logical not | 1,024 elements | 555.1 | 159.2 | 3.49× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 525.0 | 150.4 | 3.49× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 1,804.2 | 516.7 | 3.49× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 53,433.3 | 15,300.0 | 3.49× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 53,666.7 | 15,366.7 | 3.49× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,227.8 | 351.5 | 3.49× faster |
| hstack | 1,024 elements | 1,015.5 | 290.7 | 3.49× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,061.2 | 1,162.2 | 3.49× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 764.9 | 218.6 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| Output reuse: any | 512 × 3, float64 | 4,027.5 | 1,150.5 | 3.50× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,521,539.6 | 434,280.0 | 3.50× faster |
| broadcast arrays | 3 elements | 672.0 | 191.8 | 3.50× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 52,833.3 | 15,066.7 | 3.51× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,372.7 | 3,527.3 | 3.51× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 30,770.0 | 8,770.5 | 3.51× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 52,433.3 | 14,933.3 | 3.51× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 491.4 | 139.8 | 3.51× faster |
| rollaxis | 16 × 64 | 359.5 | 102.2 | 3.52× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,156.3 | 897.5 | 3.52× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 52,400.0 | 14,900.0 | 3.52× faster |
| ix | 1,024 elements | 1,091.7 | 310.1 | 3.52× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,233.3 | 918.3 | 3.52× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 53,666.7 | 15,233.3 | 3.52× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,675.4 | 475.4 | 3.52× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,548.7 | 1,007.0 | 3.52× faster |
| Arguments: randint dtype | 512 Boolean elements | 2,520.0 | 715.0 | 3.52× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 534.4 | 151.6 | 3.53× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,222.0 | 346.0 | 3.53× faster |
| integer operator.equal | 3 elements, int64 | 209.2 | 59.2 | 3.53× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 257,403.5 | 72,806.5 | 3.54× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 257,297.0 | 72,760.5 | 3.54× faster |
| nonzero | 1,024 elements | 1,895.5 | 536.0 | 3.54× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,347.6 | 1,228.6 | 3.54× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 53,799.7 | 15,200.0 | 3.54× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,500.0 | 3,528.6 | 3.54× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 22,587.5 | 6,375.0 | 3.54× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 2,829.2 | 798.5 | 3.54× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,110.2 | 595.3 | 3.55× faster |
| array equiv | 1,024 elements | 1,043.2 | 293.7 | 3.55× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,080.5 | 867.0 | 3.55× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 496.9 | 139.8 | 3.55× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 27,600.0 | 7,766.7 | 3.55× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 494.5 | 139.1 | 3.56× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 251,880.0 | 70,820.0 | 3.56× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 11,190.0 | 3,140.0 | 3.56× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 27,800.0 | 7,800.0 | 3.56× faster |
| diag | 32 elements | 809.5 | 227.0 | 3.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 501.6 | 140.6 | 3.57× faster |
| integer operator.not equal | 3 elements, int64 | 210.6 | 59.0 | 3.57× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,706.5 | 1,319.0 | 3.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 498.0 | 139.5 | 3.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 2,830.8 | 792.3 | 3.57× faster |
| Contour: assign row | 40 × 2, float64 | 159.0 | 44.5 | 3.57× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,572.7 | 3,518.2 | 3.57× faster |
| around.decimals | 3 elements | 1,310.2 | 366.5 | 3.58× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,656.1 | 463.2 | 3.58× faster |
| Output reuse: all | 512 × 3, float64 | 4,204.5 | 1,174.0 | 3.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,150.0 | 600.0 | 3.58× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 28,000.0 | 7,800.0 | 3.59× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,653.8 | 738.5 | 3.59× faster |
| Output reuse: argmax | 8 × 3, float64 | 433.3 | 120.5 | 3.60× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,641.5 | 733.8 | 3.60× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 720.0 | 200.0 | 3.60× faster |
| Arguments: index memoryview | 512 × 3, float64 | 3,640.0 | 1,010.0 | 3.60× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 12,400.0 | 3,433.3 | 3.61× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 3,612.5 | 1,000.0 | 3.61× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 3,612.5 | 1,000.0 | 3.61× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 715.5 | 198.0 | 3.61× faster |
| vstack | 1,024 elements | 1,289.3 | 356.5 | 3.62× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 28,100.0 | 7,766.7 | 3.62× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,060.2 | 845.5 | 3.62× faster |
| integer operator.less | 3 elements, int64 | 213.5 | 58.9 | 3.62× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 2,341.0 | 645.0 | 3.63× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,190.3 | 878.5 | 3.63× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 53,266.7 | 14,666.7 | 3.63× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,454.0 | 400.0 | 3.63× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 2,667.7 | 733.8 | 3.64× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,116.5 | 856.5 | 3.64× faster |
| trace | 1 × 3 | 592.3 | 162.8 | 3.64× faster |
| Contour: flatnonzero sparse | 2,048 elements | 825.8 | 226.8 | 3.64× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 194,602.0 | 53,433.5 | 3.64× faster |
| integer operator.less equal | 3 elements, int64 | 214.7 | 58.9 | 3.65× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,526.2 | 418.5 | 3.65× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 12,400.0 | 3,400.0 | 3.65× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,337.0 | 4,479.5 | 3.65× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 194,478.2 | 53,314.5 | 3.65× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 1,816.7 | 497.9 | 3.65× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 906.0 | 248.0 | 3.65× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 13,479.5 | 3,687.8 | 3.66× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,031.5 | 829.0 | 3.66× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 549.2 | 150.0 | 3.66× faster |
| Arguments: diag offset | 8 × 3, float64 | 463.3 | 126.5 | 3.66× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 775,679.8 | 211,800.0 | 3.66× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 17,400.0 | 4,750.0 | 3.66× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 549.6 | 150.0 | 3.66× faster |
| integer operator.greater | 3 elements, int64 | 215.5 | 58.8 | 3.67× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,178.8 | 867.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 902.0 | 246.0 | 3.67× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 425.7 | 116.0 | 3.67× faster |
| integer operator.greater equal | 3 elements, int64 | 216.6 | 59.0 | 3.67× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 17,350.0 | 4,725.0 | 3.67× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 2,650.8 | 721.5 | 3.67× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 255,520.0 | 69,540.0 | 3.67× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 585.3 | 159.3 | 3.68× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 258,911.0 | 70,415.2 | 3.68× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,039.5 | 826.0 | 3.68× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 920.0 | 250.0 | 3.68× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,681.5 | 727.8 | 3.68× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 111,400.0 | 30,233.3 | 3.68× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 2,550.0 | 691.7 | 3.69× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 885.0 | 240.0 | 3.69× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 23,512.5 | 6,375.0 | 3.69× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,067.0 | 831.5 | 3.69× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 17,437.5 | 4,725.0 | 3.69× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 22,365.0 | 6,060.0 | 3.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 22,330.1 | 6,050.0 | 3.69× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.8 | 189.8 | 3.69× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 13,669.3 | 3,701.3 | 3.69× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 777,739.8 | 210,480.0 | 3.70× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,108.3 | 570.2 | 3.70× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 838.5 | 226.7 | 3.70× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,336.5 | 3,332.0 | 3.70× faster |
| Output reuse: argmin | 8 × 3, float64 | 453.7 | 122.5 | 3.70× faster |
| Output reuse: prod | 512 × 3, float64 | 3,543.0 | 956.5 | 3.70× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 25,987.5 | 7,015.5 | 3.70× faster |
| Output reuse: logical xor | 512 × 3, float64 | 989.2 | 267.0 | 3.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 1,859.8 | 501.6 | 3.71× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 111,033.3 | 29,933.3 | 3.71× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,280.0 | 345.0 | 3.71× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 26,106.0 | 7,032.0 | 3.71× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,089.0 | 562.5 | 3.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,870.3 | 503.5 | 3.71× faster |
| rollaxis | 1 × 3 | 365.0 | 98.3 | 3.71× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,462.5 | 6,575.0 | 3.72× faster |
| Output reuse: logical not | 512 × 3, float64 | 761.0 | 204.5 | 3.72× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 1,859.0 | 499.2 | 3.72× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 707.0 | 189.8 | 3.72× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 6,971.4 | 1,871.4 | 3.73× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 21,700.0 | 5,825.0 | 3.73× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 278,095.8 | 74,626.0 | 3.73× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 111,300.0 | 29,866.7 | 3.73× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 111,066.7 | 29,800.0 | 3.73× faster |
| copy | 3 elements | 246.0 | 66.0 | 3.73× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 704.5 | 189.0 | 3.73× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,488.0 | 399.0 | 3.73× faster |
| broadcast arrays | 1,024 elements | 704.0 | 188.5 | 3.73× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,162.0 | 846.2 | 3.74× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,379.0 | 369.0 | 3.74× faster |
| ix | 3 elements | 1,077.9 | 288.4 | 3.74× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 2,823.1 | 755.4 | 3.74× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 356.3 | 95.3 | 3.74× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,221.6 | 326.8 | 3.74× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 262,557.7 | 70,224.5 | 3.74× faster |
| distance | 1,024 elements | 1,378.3 | 368.6 | 3.74× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,852.0 | 495.3 | 3.74× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 2,763.1 | 738.5 | 3.74× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 2,735.4 | 730.8 | 3.74× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 1,779.7 | 475.2 | 3.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 1,862.1 | 496.9 | 3.75× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,354.0 | 4,094.5 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 351.6 | 93.7 | 3.75× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 2,776.9 | 740.0 | 3.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,868.8 | 497.7 | 3.76× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 21,875.0 | 5,825.0 | 3.76× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,128.0 | 832.0 | 3.76× faster |
| Contour: column slice add | 40 × 2, float64 | 496.5 | 132.0 | 3.76× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,228.1 | 326.3 | 3.76× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,116.2 | 296.6 | 3.76× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 918.5 | 244.0 | 3.76× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 338,719.8 | 89,980.0 | 3.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 50,466.7 | 13,400.0 | 3.77× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 353.1 | 93.7 | 3.77× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 477.0 | 126.6 | 3.77× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 471.1 | 125.0 | 3.77× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 2,755.4 | 730.8 | 3.77× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 475.8 | 126.2 | 3.77× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 74,666.7 | 19,800.0 | 3.77× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 21,850.0 | 5,787.5 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,215.5 | 321.6 | 3.78× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,380.0 | 365.0 | 3.78× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,962.5 | 6,337.5 | 3.78× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 2,752.3 | 727.7 | 3.78× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 477.3 | 126.2 | 3.78× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,200.0 | 1,110.0 | 3.78× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 75,300.0 | 19,900.0 | 3.78× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,072.7 | 812.0 | 3.78× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,221.6 | 322.7 | 3.79× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 308,281.5 | 81,421.3 | 3.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 1,889.8 | 498.8 | 3.79× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 194,118.5 | 51,226.2 | 3.79× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 471.1 | 124.2 | 3.79× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 904.5 | 238.5 | 3.79× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,067.3 | 808.8 | 3.79× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 51,200.0 | 13,500.0 | 3.79× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,037.0 | 273.2 | 3.80× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,346.0 | 4,041.0 | 3.80× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 13,236.4 | 3,481.8 | 3.80× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 920.0 | 242.0 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 532.0 | 139.8 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 475.8 | 125.0 | 3.81× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 478.9 | 125.8 | 3.81× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,386.0 | 364.0 | 3.81× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 18,137.5 | 4,762.5 | 3.81× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 2,780.0 | 729.2 | 3.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,600.0 | 3.81× faster |
| trace | 32 × 32 | 612.0 | 160.5 | 3.81× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 357.8 | 93.7 | 3.82× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 194,676.5 | 51,005.7 | 3.82× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 17,987.5 | 4,712.5 | 3.82× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,212.4 | 317.5 | 3.82× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,394.0 | 365.0 | 3.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 1,871.9 | 489.8 | 3.82× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 936.5 | 245.0 | 3.82× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 534.8 | 139.8 | 3.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 1,942.2 | 507.8 | 3.82× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,733.0 | 976.0 | 3.82× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 18,187.5 | 4,750.0 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 2,558.3 | 666.7 | 3.84× faster |
| intp | scalar 1,024 | 179.5 | 46.8 | 3.84× faster |
| Arguments: full dtype | 8 × 3, int64 | 457.0 | 119.0 | 3.84× faster |
| Arguments: interp boundaries | 8 elements | 730.3 | 190.0 | 3.84× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 6,995.2 | 1,819.0 | 3.85× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 50,368.8 | 13,092.8 | 3.85× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,386.0 | 360.0 | 3.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 478.5 | 124.2 | 3.85× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 767.0 | 199.0 | 3.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 478.9 | 124.2 | 3.86× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,795.5 | 984.3 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| squared length | 1,024 elements | 665.5 | 172.5 | 3.86× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 361.7 | 93.7 | 3.86× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 361.7 | 93.7 | 3.86× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 76,366.7 | 19,766.7 | 3.86× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 5,535.5 | 1,432.8 | 3.86× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 505.9 | 130.9 | 3.87× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,152.0 | 814.7 | 3.87× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,004.8 | 1,809.5 | 3.87× faster |
| dot | 1,024 elements | 637.0 | 164.5 | 3.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 472.3 | 121.9 | 3.88× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,115.8 | 545.3 | 3.88× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,385.5 | 614.5 | 3.88× faster |
| 2D vector cross product | pre-existing rows | 236.0 | 60.8 | 3.88× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,787.0 | 975.0 | 3.88× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 399,629.6 | 102,843.3 | 3.89× faster |
| Output reuse: remainder | 8 × 3, float64 | 461.8 | 118.8 | 3.89× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 553.2 | 142.3 | 3.89× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,386.0 | 356.0 | 3.89× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 2,905.8 | 746.0 | 3.90× faster |
| Output reuse: floor divide | 8 × 3, float64 | 460.8 | 118.0 | 3.90× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,209.8 | 822.0 | 3.90× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,041.7 | 266.7 | 3.91× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 376,152.5 | 96,279.0 | 3.91× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,680.0 | 430.0 | 3.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,056.0 | 782.0 | 3.91× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 52,366.7 | 13,400.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.0 | 1,100.0 | 3.91× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 2,955.4 | 755.4 | 3.91× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 193,049.7 | 49,342.0 | 3.91× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,030.8 | 518.5 | 3.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 2,745.5 | 700.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,195.2 | 1,833.3 | 3.92× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 1,666.7 | 423.8 | 3.93× faster |
| intp | scalar 3 | 179.0 | 45.5 | 3.93× faster |
| diag | 3 elements | 633.5 | 161.0 | 3.93× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 567.3 | 144.0 | 3.94× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 973.8 | 246.9 | 3.94× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 2,901.5 | 735.4 | 3.95× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,547.0 | 392.0 | 3.95× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 18,650.0 | 4,725.0 | 3.95× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 906.2 | 229.2 | 3.95× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,985.0 | 5,053.0 | 3.96× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,527.7 | 386.2 | 3.96× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,049.5 | 770.7 | 3.96× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,790.5 | 4,997.5 | 3.96× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 415.0 | 104.8 | 3.96× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 415.2 | 104.7 | 3.96× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,245.0 | 314.0 | 3.96× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 415.6 | 104.8 | 3.97× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 193,336.5 | 48,707.5 | 3.97× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 193,478.2 | 48,741.0 | 3.97× faster |
| Output reuse: fmin | 8 × 3, float64 | 331.5 | 83.5 | 3.97× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,225.0 | 5,850.0 | 3.97× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 193,881.5 | 48,826.0 | 3.97× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 22,850.0 | 5,750.0 | 3.97× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,650.0 | 1,170.0 | 3.97× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 119,466.7 | 30,033.3 | 3.98× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,015.0 | 1,763.5 | 3.98× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 417.9 | 105.0 | 3.98× faster |
| Contour: multiply row | 31 × 3, float64 | 557.0 | 140.0 | 3.98× faster |
| 2D vector addition | indexed row, tuple as left operand | 418.2 | 105.1 | 3.98× faster |
| flatnonzero | 3 elements | 557.3 | 140.0 | 3.98× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 9,580.0 | 2,405.0 | 3.98× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 1,863.5 | 467.7 | 3.98× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 12,502.0 | 3,137.2 | 3.99× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 1,967.8 | 493.2 | 3.99× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 1,840.6 | 461.3 | 3.99× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 120,033.3 | 30,066.7 | 3.99× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 12,428.4 | 3,110.2 | 4.00× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 120,433.3 | 30,133.3 | 4.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 1,861.3 | 465.6 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| Output reuse: fmax | 8 × 3, float64 | 332.0 | 83.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 23,512.5 | 5,875.0 | 4.00× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 121,347.2 | 30,316.0 | 4.00× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 31,100.0 | 7,766.7 | 4.00× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 119,600.0 | 29,866.7 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 419.7 | 104.8 | 4.01× faster |
| Array method: min | 3 elements | 282.3 | 70.5 | 4.01× faster |
| int64 | scalar 3 | 179.3 | 44.7 | 4.01× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,247.0 | 810.5 | 4.01× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,271.4 | 1,814.3 | 4.01× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 429.0 | 107.0 | 4.01× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,200.0 | 1,795.2 | 4.01× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 606.6 | 151.2 | 4.01× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 1,812.9 | 451.6 | 4.01× faster |
| Arguments: diff order axis | 8 × 3, float64 | 1,759.3 | 437.7 | 4.02× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,437.0 | 357.0 | 4.03× faster |
| repeat | 1,024 elements | 1,518.0 | 377.0 | 4.03× faster |
| Arguments: stack axis | 512 × 3, float64 | 2,900.0 | 720.0 | 4.03× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 241,026.0 | 59,801.5 | 4.03× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 1,801.6 | 446.9 | 4.03× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,061.5 | 511.2 | 4.03× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 431.2 | 106.9 | 4.03× faster |
| Output reuse: divide | 8 × 3, float64 | 324.7 | 80.5 | 4.03× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 31,466.7 | 7,800.0 | 4.03× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 1,776.6 | 440.2 | 4.04× faster |
| unique: return counts | 512 elements | 5,570.0 | 1,380.0 | 4.04× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 54,233.3 | 13,433.3 | 4.04× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 433.3 | 107.3 | 4.04× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 31,500.0 | 7,800.0 | 4.04× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 240,098.5 | 59,448.7 | 4.04× faster |
| Output reuse: minimum | 8 × 3, float64 | 333.5 | 82.5 | 4.04× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 121,253.2 | 29,992.7 | 4.04× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,869.0 | 956.7 | 4.04× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 1,829.7 | 452.3 | 4.04× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 54,633.3 | 13,500.0 | 4.05× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,532.3 | 378.5 | 4.05× faster |
| Output reuse: copysign | 8 × 3, float64 | 327.0 | 80.7 | 4.05× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 433.1 | 106.8 | 4.05× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,570,579.6 | 387,399.8 | 4.05× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,146,619.6 | 529,119.8 | 4.06× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,078.5 | 758.7 | 4.06× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,270.2 | 806.0 | 4.06× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 239,956.3 | 59,138.4 | 4.06× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 1,585.5 | 390.6 | 4.06× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,506.0 | 371.0 | 4.06× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 583.6 | 143.8 | 4.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 1,827.3 | 450.0 | 4.06× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,210.3 | 297.9 | 4.06× faster |
| Array method: max | 3 elements | 281.5 | 69.2 | 4.07× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 32,000.0 | 7,866.7 | 4.07× faster |
| zeros like: dtype=int | 8 elements | 570.0 | 140.0 | 4.07× faster |
| zeros like: dtype=float | 8 elements | 570.0 | 140.0 | 4.07× faster |
| zeros like: dtype=bool | 8 elements | 570.0 | 140.0 | 4.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 1,778.1 | 436.7 | 4.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 1,768.8 | 434.4 | 4.07× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,670.0 | 410.0 | 4.07× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,463.0 | 359.0 | 4.08× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,206.2 | 295.9 | 4.08× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,100.0 | 45,613.5 | 4.08× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 24,740.0 | 6,060.0 | 4.08× faster |
| Arguments: isclose atol | 512 × 3, float64 | 8,415.1 | 2,060.0 | 4.08× faster |
| Output reuse: maximum | 8 × 3, float64 | 333.0 | 81.5 | 4.09× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 185,765.7 | 45,458.7 | 4.09× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 8,420.0 | 2,060.0 | 4.09× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 437.6 | 107.1 | 4.09× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 51,149.7 | 12,506.0 | 4.09× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,237.5 | 1,525.0 | 4.09× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,789.5 | 437.1 | 4.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,500.0 | 3,050.0 | 4.10× faster |
| 3D vector addition | indexed row, tuple as left operand | 439.2 | 107.2 | 4.10× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,489.0 | 363.0 | 4.10× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 240,535.5 | 58,625.5 | 4.10× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,092.5 | 510.0 | 4.10× faster |
| 2D vector addition | indexed row, tuple as right operand | 429.3 | 104.6 | 4.10× faster |
| Array method: sum | 3 elements | 281.4 | 68.5 | 4.11× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,034.0 | 738.5 | 4.11× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,789.8 | 435.2 | 4.11× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,026.2 | 735.8 | 4.11× faster |
| 3D vector addition | indexed row, tuple as right operand | 440.6 | 107.1 | 4.11× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,400.0 | 340.0 | 4.12× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,030.0 | 250.0 | 4.12× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 1,821.9 | 442.2 | 4.12× faster |
| logical and: int64 / float scalar first | 10,000 elements | 5,462.5 | 1,325.8 | 4.12× faster |
| Arguments: eye dtype | 8 × 3, int64 | 559.5 | 135.7 | 4.12× faster |
| flatnonzero | 1,024 elements | 2,207.2 | 535.5 | 4.12× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,077.0 | 261.3 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.13× faster |
| Contour: multiply row | 47 × 2, float64 | 591.0 | 143.0 | 4.13× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 2,745.5 | 663.6 | 4.14× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,115.0 | 752.2 | 4.14× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,071.0 | 741.5 | 4.14× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,213.4 | 292.8 | 4.14× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,600.0 | 386.0 | 4.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,789.5 | 431.6 | 4.15× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,460.0 | 352.0 | 4.15× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,207.0 | 291.0 | 4.15× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 14,214.0 | 3,426.0 | 4.15× faster |
| Output reuse: subtract | 8 × 3, float64 | 332.0 | 80.0 | 4.15× faster |
| Contour: multiply row | 36 × 2, float64 | 564.5 | 136.0 | 4.15× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,194.7 | 287.7 | 4.15× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,524.0 | 367.0 | 4.15× faster |
| normalize | 1,024 elements | 1,491.3 | 359.0 | 4.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 1,794.5 | 432.0 | 4.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,400.0 | 1,300.0 | 4.15× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 14,249.5 | 3,429.5 | 4.15× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,354.5 | 2,972.7 | 4.16× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,009.0 | 723.5 | 4.16× faster |
| Contour: multiply row | 48 × 2, float64 | 593.0 | 142.5 | 4.16× faster |
| cumsum | 1,024 elements | 3,562.0 | 855.8 | 4.16× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 1,799.2 | 432.0 | 4.16× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,500.0 | 3,000.0 | 4.17× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,000.0 | 2,400.0 | 4.17× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,000.0 | 2,400.0 | 4.17× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,375.2 | 810.0 | 4.17× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,471.0 | 353.0 | 4.17× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 14,674.7 | 3,519.8 | 4.17× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,210.0 | 290.0 | 4.17× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 960.0 | 230.0 | 4.17× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 2,575.0 | 616.7 | 4.18× faster |
| diff | 3 elements | 951.5 | 227.8 | 4.18× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,179,159.6 | 521,600.0 | 4.18× faster |
| stack | 1,024 elements | 1,306.9 | 312.7 | 4.18× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,965.8 | 470.2 | 4.18× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 199,700.0 | 47,760.0 | 4.18× faster |
| Output reuse: add | 8 × 3, float64 | 333.5 | 79.7 | 4.18× faster |
| Output reuse: multiply | 8 × 3, float64 | 332.5 | 79.5 | 4.18× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 1,829.3 | 436.7 | 4.19× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 6,473.0 | 1,545.0 | 4.19× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 564.2 | 134.5 | 4.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,800.0 | 3,050.0 | 4.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 1,853.1 | 441.0 | 4.20× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 2,558.3 | 608.3 | 4.21× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,100.0 | 2,400.0 | 4.21× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,241.2 | 294.8 | 4.21× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 113,160.0 | 26,880.0 | 4.21× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,219.6 | 289.7 | 4.21× faster |
| Contour: multiply row | 40 × 2, float64 | 585.5 | 139.0 | 4.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 5,900.0 | 1,400.0 | 4.21× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,474.0 | 1,535.0 | 4.22× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 5,627.0 | 1,332.8 | 4.22× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 254,600.0 | 60,300.0 | 4.22× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 950.0 | 225.0 | 4.22× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 192,804.1 | 45,617.7 | 4.23× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,433.5 | 339.0 | 4.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,750.0 | 650.0 | 4.23× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,735.0 | 410.0 | 4.23× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 194,635.0 | 45,993.0 | 4.23× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,121.0 | 737.2 | 4.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 1,830.5 | 432.0 | 4.24× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 193,431.7 | 45,653.2 | 4.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,780.0 | 420.0 | 4.24× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 6,985.5 | 1,648.0 | 4.24× faster |
| Arguments: ones like shape | 8 × 3, float64 | 572.5 | 135.0 | 4.24× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 600.0 | 141.4 | 4.24× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,097.0 | 1,436.5 | 4.24× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 175,670.0 | 41,381.8 | 4.25× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,926.0 | 689.0 | 4.25× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 10,580.0 | 2,490.0 | 4.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,842.6 | 433.6 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 402,830.3 | 94,759.3 | 4.25× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,022.8 | 711.0 | 4.25× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 251,966.7 | 59,233.3 | 4.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,000.0 | 2,350.0 | 4.26× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 589.5 | 138.5 | 4.26× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,558.0 | 366.0 | 4.26× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 192,894.9 | 45,282.2 | 4.26× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 194,336.7 | 45,558.7 | 4.27× faster |
| Contour: multiply row | 32 × 3, float64 | 601.5 | 141.0 | 4.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,800.0 | 3,000.0 | 4.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 750.0 | 4.27× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 194,010.5 | 45,464.0 | 4.27× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 5,727.0 | 1,340.2 | 4.27× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 174,597.8 | 40,834.0 | 4.28× faster |
| Contour: bound column add | 40 × 2, float64 | 316.5 | 74.0 | 4.28× faster |
| vector norm: ord=1, axis=0 | 8 elements | 770.0 | 180.0 | 4.28× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,221.6 | 285.6 | 4.28× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,113.7 | 727.8 | 4.28× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 6,653.5 | 1,555.0 | 4.28× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,936.4 | 3,018.2 | 4.29× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 3,537.5 | 825.0 | 4.29× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,092.8 | 721.3 | 4.29× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,537.5 | 358.3 | 4.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,300.0 | 2,400.0 | 4.29× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,533.0 | 357.0 | 4.29× faster |
| interp.unordered | 3 elements | 499.2 | 116.2 | 4.29× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 5,730.0 | 1,333.5 | 4.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 194,557.0 | 45,277.0 | 4.30× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 7,881.0 | 1,833.3 | 4.30× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,930.5 | 914.0 | 4.30× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 1,871.1 | 434.8 | 4.30× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 195,171.5 | 45,347.2 | 4.30× faster |
| integer divide | 1,024 elements, int64 | 1,025.1 | 238.1 | 4.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,748.8 | 405.5 | 4.31× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,129.7 | 725.5 | 4.31× faster |
| Arguments: ones dtype | 8 × 3, int64 | 449.8 | 104.2 | 4.31× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 2,863.6 | 663.6 | 4.32× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 929.0 | 215.2 | 4.32× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 120,708.0 | 27,962.8 | 4.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,144.9 | 496.9 | 4.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,747.3 | 404.7 | 4.32× faster |
| argsort | 3 elements, non-monotonic | 620.0 | 143.5 | 4.32× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 3,890.0 | 900.0 | 4.32× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 197,880.0 | 45,780.0 | 4.32× faster |
| Arguments: index range | 512 × 3, float64 | 14,665.0 | 3,390.0 | 4.33× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 185,902.5 | 42,966.2 | 4.33× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 185,856.7 | 42,949.2 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 585.2 | 135.2 | 4.33× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 260,200.0 | 60,100.0 | 4.33× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,128.9 | 2,801.2 | 4.33× faster |
| vecdot | 3 elements | 436.3 | 100.8 | 4.33× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,094,539.6 | 252,600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,089,059.6 | 251,100.0 | 4.34× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,910.5 | 670.8 | 4.34× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,764.1 | 406.2 | 4.34× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 587.1 | 135.2 | 4.34× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 261,533.3 | 60,133.3 | 4.35× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,983.2 | 685.5 | 4.35× faster |
| integer true divide | 1,024 elements, int64 | 1,040.3 | 239.0 | 4.35× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,480.0 | 340.0 | 4.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,100.0 | 1,400.0 | 4.36× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,035.4 | 237.5 | 4.36× faster |
| logical and: int64 / float scalar | 10,000 elements | 5,686.0 | 1,302.5 | 4.37× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,217.6 | 965.6 | 4.37× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 9,350.0 | 2,140.0 | 4.37× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,535.7 | 809.0 | 4.37× faster |
| inner | 1,024 elements | 781.5 | 178.7 | 4.37× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,500.0 | 2,400.0 | 4.37× faster |
| sum method: out | 8 × 4 × 3, float64 | 875.0 | 200.0 | 4.38× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,450.9 | 331.6 | 4.38× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 121,147.5 | 27,677.3 | 4.38× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 5,750.0 | 1,313.5 | 4.38× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,007.2 | 686.7 | 4.38× faster |
| logical and: int64 / int scalar | 10,000 elements | 5,682.8 | 1,297.3 | 4.38× faster |
| Arguments: allclose atol | 512 × 3, float64 | 9,375.0 | 2,140.0 | 4.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,300.0 | 2,350.0 | 4.38× faster |
| logical and: int64 / int scalar first | 10,000 elements | 5,685.3 | 1,297.0 | 4.38× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,070.0 | 700.0 | 4.39× faster |
| array | 1,024 elements | 15,682.0 | 3,574.2 | 4.39× faster |
| matmul | 1,024 elements | 724.7 | 165.1 | 4.39× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 120,382.3 | 27,422.0 | 4.39× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 23,975.0 | 5,450.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 923.4 | 209.8 | 4.40× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,030.5 | 688.0 | 4.40× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 3,525.0 | 800.0 | 4.41× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,033.5 | 234.1 | 4.41× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 184,807.7 | 41,844.5 | 4.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,545.8 | 350.0 | 4.42× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,590.0 | 360.0 | 4.42× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 472.1 | 106.9 | 4.42× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 1,704.8 | 385.7 | 4.42× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 22,139.0 | 5,007.3 | 4.42× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 120,708.5 | 27,280.3 | 4.42× faster |
| Arguments: full like dtype | 8 × 3, int64 | 551.0 | 124.5 | 4.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,136.8 | 2,742.2 | 4.43× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 120,954.5 | 27,325.5 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| zeros like: dtype=bool | 512 elements | 620.0 | 140.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,138.7 | 482.8 | 4.43× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 120,879.8 | 27,266.3 | 4.43× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 758.5 | 171.0 | 4.44× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,144.0 | 1,609.0 | 4.44× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,027.1 | 231.2 | 4.44× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,018.5 | 679.5 | 4.44× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,888.2 | 650.0 | 4.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,120.3 | 2,727.0 | 4.44× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,744.9 | 392.2 | 4.45× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,187.9 | 491.4 | 4.45× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 39,900.0 | 8,960.0 | 4.45× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,750.0 | 393.0 | 4.45× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,479.5 | 8,187.5 | 4.46× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 777.5 | 174.5 | 4.46× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 1,967.5 | 441.5 | 4.46× faster |
| Arguments: searchsorted right | 8 elements | 452.5 | 101.5 | 4.46× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,991.7 | 671.0 | 4.46× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,006.5 | 450.0 | 4.46× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 756.0 | 169.5 | 4.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,491.0 | 2,800.0 | 4.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,179.0 | 712.5 | 4.46× faster |
| 2D vector subtraction | existing row, tuple as right operand | 349.5 | 78.3 | 4.47× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,741.0 | 389.8 | 4.47× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 589.8 | 132.0 | 4.47× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,385.0 | 310.0 | 4.47× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 893.8 | 200.0 | 4.47× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,791.8 | 400.8 | 4.47× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 11,990.7 | 2,680.5 | 4.47× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,571.0 | 351.0 | 4.48× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,341.5 | 8,117.0 | 4.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,300.0 | 2,300.0 | 4.48× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 22,228.0 | 4,962.7 | 4.48× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 185,354.5 | 41,358.0 | 4.48× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 11,975.8 | 2,671.9 | 4.48× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 210,320.0 | 46,920.0 | 4.48× faster |
| Arguments: prod dtype | 8 × 3, float64 | 999.8 | 223.0 | 4.48× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,117.0 | 694.8 | 4.49× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,375.0 | 1,420.5 | 4.49× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 776.5 | 173.0 | 4.49× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,952.7 | 656.8 | 4.50× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 6,119.8 | 1,360.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| zeros like: dtype=int | 512 elements | 720.0 | 160.0 | 4.50× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,511.5 | 1,224.0 | 4.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,753.1 | 389.1 | 4.51× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 21,099.5 | 4,681.5 | 4.51× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 755.0 | 167.5 | 4.51× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,563.2 | 1,010.5 | 4.52× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,400.0 | 310.0 | 4.52× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,013.7 | 667.3 | 4.52× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 185,287.1 | 41,008.7 | 4.52× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 4,563.2 | 1,008.8 | 4.52× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 474.0 | 104.7 | 4.53× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 11,973.1 | 2,644.5 | 4.53× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,935.0 | 648.3 | 4.53× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,073.5 | 678.5 | 4.53× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,755.5 | 387.5 | 4.53× faster |
| outer | 1,024 elements | 5,855.8 | 1,291.3 | 4.53× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 767.0 | 169.1 | 4.54× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 1,751.2 | 385.9 | 4.54× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,265.2 | 499.2 | 4.54× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,788.3 | 393.8 | 4.54× faster |
| interp | 3 elements | 479.5 | 105.5 | 4.55× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,359.0 | 519.0 | 4.55× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 895.4 | 196.9 | 4.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,131.6 | 468.7 | 4.55× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 778.4 | 171.1 | 4.55× faster |
| Arguments: index range | 8 × 3, float64 | 937.0 | 206.0 | 4.55× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,036.8 | 447.7 | 4.55× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,270.0 | 498.5 | 4.55× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,525.5 | 335.0 | 4.55× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 1,907.5 | 418.7 | 4.56× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 185,901.9 | 40,799.5 | 4.56× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 776.0 | 170.0 | 4.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,484.4 | 2,730.5 | 4.57× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 2,250.0 | 491.7 | 4.58× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 24,925.0 | 5,437.5 | 4.58× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,051.5 | 665.5 | 4.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 1,999.6 | 434.4 | 4.60× faster |
| Output reuse: not equal | 8 × 3, float64 | 332.7 | 72.2 | 4.61× faster |
| int64 | scalar 1,024 | 210.8 | 45.7 | 4.61× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,570.0 | 340.0 | 4.62× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 10,233.8 | 2,215.5 | 4.62× faster |
| take | 3 elements | 510.8 | 110.5 | 4.62× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 767,899.8 | 166,080.0 | 4.62× faster |
| argsort | 16 × 64, bool, strided axis 0 | 11,369.0 | 2,457.8 | 4.63× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 86,503.5 | 18,670.8 | 4.63× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 358.9 | 77.4 | 4.64× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 12,241.4 | 2,637.5 | 4.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 12,189.1 | 2,623.1 | 4.65× faster |
| argmax | 1,024 elements | 738.3 | 158.8 | 4.65× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,634.4 | 566.4 | 4.65× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,910.5 | 625.7 | 4.65× faster |
| deg2rad | 1,024 elements | 995.4 | 214.0 | 4.65× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 342.6 | 73.6 | 4.65× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 201,999.8 | 43,400.0 | 4.65× faster |
| radians | 1,024 elements | 994.8 | 213.5 | 4.66× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,111.7 | 453.1 | 4.66× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,951.2 | 2,778.9 | 4.66× faster |
| degrees | 1,024 elements | 997.5 | 214.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,680.0 | 360.0 | 4.67× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,068.7 | 657.0 | 4.67× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 711.5 | 152.2 | 4.67× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 83,320.0 | 17,820.0 | 4.68× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,528.1 | 968.4 | 4.68× faster |
| array equal | 3 elements | 715.5 | 153.0 | 4.68× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 185,560.5 | 39,655.7 | 4.68× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,414.0 | 942.1 | 4.69× faster |
| rad2deg | 1,024 elements | 1,001.5 | 213.7 | 4.69× faster |
| 2D vector subtraction | existing row, tuple as left operand | 347.4 | 74.1 | 4.69× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,626.2 | 560.0 | 4.69× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,657.9 | 993.0 | 4.69× faster |
| Output reuse: less | 8 × 3, float64 | 334.5 | 71.2 | 4.69× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 20,984.5 | 4,468.1 | 4.70× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 2,818.2 | 600.0 | 4.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,245.0 | 265.0 | 4.70× faster |
| ptp | 1,024 elements | 1,443.5 | 306.8 | 4.71× faster |
| repeat | 3 elements | 474.5 | 100.8 | 4.71× faster |
| 2D vector addition | existing row, tuple as left operand | 347.7 | 73.8 | 4.71× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 28,660.0 | 6,080.0 | 4.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| Output reuse: greater equal | 8 × 3, float64 | 334.8 | 71.0 | 4.71× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,143.0 | 454.5 | 4.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,113.3 | 448.0 | 4.72× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,016.2 | 39,424.7 | 4.72× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,064.2 | 648.7 | 4.72× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 343.2 | 72.6 | 4.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,630.0 | 345.0 | 4.72× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 184,911.7 | 39,092.5 | 4.73× faster |
| Arguments: index memoryview | 8 × 3, float64 | 514.0 | 108.5 | 4.74× faster |
| Output reuse: greater | 8 × 3, float64 | 338.8 | 71.5 | 4.74× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 184,679.2 | 38,974.0 | 4.74× faster |
| 2D vector addition | existing row, tuple as right operand | 349.0 | 73.7 | 4.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,055.1 | 433.6 | 4.74× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,503.3 | 528.0 | 4.74× faster |
| Output reuse: less equal | 8 × 3, float64 | 338.0 | 71.2 | 4.74× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 185,714.0 | 39,126.0 | 4.75× faster |
| column stack | 3 elements | 891.2 | 187.8 | 4.75× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 175,857.0 | 37,039.7 | 4.75× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 24,100.0 | 5,075.0 | 4.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 351.7 | 74.1 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,070.7 | 435.9 | 4.75× faster |
| Output reuse: equal | 8 × 3, float64 | 338.5 | 71.2 | 4.75× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,632.3 | 553.8 | 4.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,057.8 | 432.8 | 4.75× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,621.5 | 550.8 | 4.76× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 26,075.0 | 5,475.0 | 4.76× faster |
| 3D vector subtraction | existing row, tuple as left operand | 362.4 | 76.0 | 4.77× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 176,879.5 | 37,073.5 | 4.77× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,016.2 | 631.5 | 4.78× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,384.8 | 499.2 | 4.78× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 183,886.6 | 38,490.7 | 4.78× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,290.0 | 270.0 | 4.78× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 185,910.2 | 38,907.2 | 4.78× faster |
| 3D vector addition | existing row, tuple as left operand | 363.6 | 76.1 | 4.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,065.6 | 432.0 | 4.78× faster |
| Arguments: flip axis | 512 × 3, float64 | 765.0 | 160.0 | 4.78× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 357.1 | 74.6 | 4.79× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 184,027.1 | 38,441.0 | 4.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,087.1 | 435.9 | 4.79× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,633.8 | 549.2 | 4.80× faster |
| zeros like: dtype=float | 512 elements | 720.0 | 150.0 | 4.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,068.0 | 430.5 | 4.80× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 185,283.5 | 38,505.2 | 4.81× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 211,059.8 | 43,860.0 | 4.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 186,067.7 | 38,658.2 | 4.81× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,266.0 | 263.0 | 4.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,115.6 | 439.5 | 4.81× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 185,011.2 | 38,422.0 | 4.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,097.7 | 435.2 | 4.82× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 24,287.5 | 5,037.5 | 4.82× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,400.0 | 912.3 | 4.82× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,126.5 | 1,269.5 | 4.83× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 2,233.3 | 462.5 | 4.83× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 368.3 | 76.3 | 4.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,528.9 | 316.4 | 4.83× faster |
| 3D vector addition | existing row, tuple as right operand | 362.1 | 74.9 | 4.83× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 186,339.4 | 38,451.5 | 4.85× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,517.5 | 4,229.5 | 4.85× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 24,750.0 | 5,100.0 | 4.85× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 363.8 | 75.0 | 4.85× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,291.0 | 266.0 | 4.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,130.0 | 850.0 | 4.86× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 178,626.2 | 36,696.7 | 4.87× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,257.0 | 258.0 | 4.87× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 27,703.2 | 5,682.8 | 4.87× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 461.3 | 94.5 | 4.88× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,632.5 | 4,021.0 | 4.88× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,130.0 | 845.0 | 4.89× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,055.8 | 624.5 | 4.89× faster |
| vector norm: ord=2, axis=0 | 8 elements | 930.0 | 190.0 | 4.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,800.0 | 2,000.0 | 4.90× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,173.0 | 239.0 | 4.91× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,038.2 | 618.2 | 4.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 180,556.2 | 36,661.2 | 4.92× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,563.2 | 926.3 | 4.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 357.6 | 72.5 | 4.94× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,399.5 | 283.5 | 4.94× faster |
| Arguments: full like shape | 8 × 3, float64 | 674.3 | 136.5 | 4.94× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,167.0 | 236.0 | 4.94× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 400.7 | 81.0 | 4.95× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,971.8 | 600.3 | 4.95× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,496.7 | 302.0 | 4.96× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 27,269.5 | 5,491.5 | 4.97× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,573.7 | 919.3 | 4.98× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,286.0 | 258.0 | 4.98× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,129.0 | 226.3 | 4.99× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,964.0 | 593.7 | 4.99× faster |
| eye | 32 × 32 | 943.5 | 189.0 | 4.99× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,250,399.8 | 250,380.0 | 4.99× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 198,559.8 | 39,700.0 | 5.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 365.6 | 73.1 | 5.00× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,989.3 | 597.2 | 5.01× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 401.8 | 80.2 | 5.01× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 400.7 | 80.0 | 5.01× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 113,004.8 | 22,549.0 | 5.01× faster |
| Output reuse: right shift | 8 × 3, int64 | 401.3 | 80.0 | 5.02× faster |
| operator.matmul | 1,024 elements | 777.5 | 155.0 | 5.02× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 414,840.0 | 82,700.0 | 5.02× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 12,240.7 | 2,439.1 | 5.02× faster |
| Output reuse: radians | 512 × 3, float64 | 1,393.2 | 277.5 | 5.02× faster |
| Output reuse: round | 8 × 3, float64 | 437.0 | 87.0 | 5.02× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,972.0 | 392.5 | 5.02× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 4,753.5 | 946.1 | 5.02× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,051.3 | 408.0 | 5.03× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 112,239.4 | 22,309.5 | 5.03× faster |
| interp.unordered | 1,024 elements | 33,054.0 | 6,569.3 | 5.03× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 2,806.2 | 556.9 | 5.04× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,220.3 | 242.0 | 5.04× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,424.6 | 877.2 | 5.04× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,956.8 | 387.8 | 5.05× faster |
| array equiv | 3 elements | 840.7 | 166.5 | 5.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,100.0 | 2,000.0 | 5.05× faster |
| Arguments: identity dtype | 8 × 8, int64 | 829.7 | 164.3 | 5.05× faster |
| Arguments: sort axis | 512 × 3, float64 | 21,925.0 | 4,340.0 | 5.05× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 2,638.5 | 521.5 | 5.06× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,108.0 | 219.0 | 5.06× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,860.0 | 367.3 | 5.06× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| Arguments: argsort descending | 8 × 3, float64 | 841.5 | 165.5 | 5.08× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 51,700.0 | 10,166.7 | 5.09× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 178,832.2 | 35,147.5 | 5.09× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 2,638.5 | 518.5 | 5.09× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 179,391.7 | 35,191.7 | 5.10× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 52,000.0 | 10,200.0 | 5.10× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,199.2 | 1,019.8 | 5.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,491.3 | 684.5 | 5.10× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 224,880.0 | 44,060.0 | 5.10× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,050.9 | 989.5 | 5.10× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 174,374.0 | 34,115.7 | 5.11× faster |
| indices | 32 × 32 | 1,987.8 | 388.8 | 5.11× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 175,453.5 | 34,302.5 | 5.11× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 188,160.0 | 36,760.0 | 5.12× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,484.2 | 289.5 | 5.13× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 2,706.2 | 527.7 | 5.13× faster |
| Output reuse: left shift | 8 × 3, int64 | 410.8 | 80.0 | 5.13× faster |
| searchsorted | 3 elements | 470.0 | 91.3 | 5.15× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,607.5 | 699.5 | 5.16× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 2,710.8 | 524.6 | 5.17× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 2,887.7 | 558.5 | 5.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 12,504.7 | 2,413.7 | 5.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,048.5 | 588.0 | 5.18× faster |
| Array method: any | 3 elements | 605.5 | 116.7 | 5.19× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 4,533.3 | 873.7 | 5.19× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,947.5 | 374.7 | 5.20× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 174,265.1 | 33,532.0 | 5.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 750.0 | 5.20× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 1,965.0 | 377.5 | 5.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,002.8 | 576.8 | 5.21× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 2,740.0 | 526.2 | 5.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,900.0 | 1,900.0 | 5.21× faster |
| mod | 1,024 elements | 7,276.8 | 1,395.7 | 5.21× faster |
| remainder | 1,024 elements | 7,276.3 | 1,393.9 | 5.22× faster |
| vstack | 3 elements | 955.0 | 182.7 | 5.23× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 174,452.6 | 33,373.5 | 5.23× faster |
| linspace: dtype=int64 | 512 samples | 3,190.0 | 610.0 | 5.23× faster |
| full | 3 elements | 419.7 | 80.3 | 5.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,200.0 | 1,950.0 | 5.23× faster |
| floor divide | 1,024 elements | 7,279.9 | 1,390.9 | 5.23× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,251.0 | 239.0 | 5.23× faster |
| coplanar: integer points | 10,000 elements | 62,449.8 | 11,905.5 | 5.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,400.0 | 1,600.0 | 5.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,400.0 | 1,600.0 | 5.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,600.0 | 2,400.0 | 5.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,600.0 | 2,400.0 | 5.25× faster |
| meshgrid | two 32-element vectors | 6,227.5 | 1,185.7 | 5.25× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 12,219.6 | 2,326.2 | 5.25× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 12,227.0 | 2,321.9 | 5.27× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,027.7 | 195.0 | 5.27× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 2,760.0 | 523.1 | 5.28× faster |
| inner | 3 elements | 417.0 | 79.0 | 5.28× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,135.2 | 404.3 | 5.28× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,242.0 | 235.0 | 5.29× faster |
| all | 1,024 elements | 955.5 | 180.8 | 5.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,918.8 | 363.0 | 5.29× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 25,225.0 | 4,762.5 | 5.30× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,090.8 | 771.5 | 5.30× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,698.2 | 886.0 | 5.30× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,418,619.4 | 455,800.0 | 5.31× faster |
| eye | 2 × 2 | 644.8 | 121.5 | 5.31× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,033.3 | 947.4 | 5.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,104.3 | 584.3 | 5.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 1,582.4 | 297.7 | 5.32× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,560.0 | 1,421.5 | 5.32× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 112,717.8 | 21,165.3 | 5.33× faster |
| Arguments: interp period | 512 elements | 9,215.0 | 1,730.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 900.0 | 5.33× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 174,377.2 | 32,689.0 | 5.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 12,495.0 | 2,337.1 | 5.35× faster |
| Arguments: unique options | 512 elements | 13,075.0 | 2,445.0 | 5.35× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 45,769.7 | 8,557.2 | 5.35× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 201,119.8 | 37,600.0 | 5.35× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,579.0 | 668.0 | 5.36× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 175,340.0 | 32,720.0 | 5.36× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,250.5 | 419.5 | 5.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,900.0 | 2,400.0 | 5.38× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 110,704.8 | 20,590.0 | 5.38× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,413,679.2 | 448,620.0 | 5.38× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 187,879.8 | 34,920.0 | 5.38× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 175,339.2 | 32,578.2 | 5.38× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 113,319.0 | 21,031.2 | 5.39× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 14,687.0 | 2,724.0 | 5.39× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 1,948.2 | 361.0 | 5.40× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 175,839.8 | 32,580.0 | 5.40× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 224,440.0 | 41,580.0 | 5.40× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,482.5 | 829.8 | 5.40× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,915.2 | 354.5 | 5.40× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,556.1 | 842.1 | 5.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,000.0 | 2,400.0 | 5.42× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 113,181.0 | 20,893.8 | 5.42× faster |
| argwhere | 1,024 elements | 2,626.5 | 484.6 | 5.42× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 2,982.8 | 550.0 | 5.42× faster |
| integer operator.matmul | 3 elements, int64 | 365.4 | 67.2 | 5.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,700.0 | 1,600.0 | 5.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,700.0 | 1,600.0 | 5.44× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 29,621.7 | 5,443.5 | 5.44× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 10,705.7 | 1,965.0 | 5.45× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 173,156.2 | 31,717.0 | 5.46× faster |
| unique: return index, return counts, return inverse | 512 elements | 13,490.0 | 2,470.0 | 5.46× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 24,482.3 | 4,482.5 | 5.46× faster |
| moveaxis | 16 × 64 | 1,278.5 | 234.0 | 5.46× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 175,185.7 | 32,044.0 | 5.47× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 173,593.4 | 31,731.7 | 5.47× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 12,214.1 | 2,231.6 | 5.47× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 551.5 | 100.8 | 5.47× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,687.5 | 20,380.3 | 5.48× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 12,491.4 | 2,278.5 | 5.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,279.2 | 598.0 | 5.48× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,152.0 | 210.0 | 5.49× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 110,464.3 | 20,116.2 | 5.49× faster |
| moveaxis | 1 × 3 | 1,263.0 | 230.0 | 5.49× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 175,400.7 | 31,931.2 | 5.49× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 174,173.0 | 31,698.2 | 5.49× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,473.7 | 814.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,586.0 | 833.3 | 5.50× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 4,790.0 | 870.0 | 5.51× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 173,597.1 | 31,525.7 | 5.51× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,131.6 | 205.5 | 5.51× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 4,745.6 | 861.4 | 5.51× faster |
| Output reuse: floor divide | 512 × 3, float64 | 10,934.8 | 1,980.0 | 5.52× faster |
| tile | 1,024 elements | 1,556.5 | 281.5 | 5.53× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,305.0 | 236.0 | 5.53× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 17,212.5 | 3,112.5 | 5.53× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 12,433.3 | 2,246.0 | 5.54× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 174,996.6 | 31,589.2 | 5.54× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 113,078.8 | 20,401.3 | 5.54× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,303.0 | 235.0 | 5.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 17,337.5 | 3,125.0 | 5.55× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 175,059.6 | 31,553.5 | 5.55× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,000.0 | 900.0 | 5.56× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,498.0 | 629.5 | 5.56× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,445.6 | 800.0 | 5.56× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 1,556.5 | 280.0 | 5.56× faster |
| Arguments: argsort axis | 512 × 3, float64 | 25,055.0 | 4,490.0 | 5.58× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,340.0 | 240.0 | 5.58× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,663.2 | 835.1 | 5.58× faster |
| Output reuse: remainder | 512 × 3, float64 | 10,986.0 | 1,958.8 | 5.61× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 204,319.8 | 36,380.0 | 5.62× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,194.5 | 212.0 | 5.63× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 428,799.8 | 75,959.8 | 5.65× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,522.8 | 800.0 | 5.65× faster |
| ptp | 3 elements | 1,260.7 | 223.0 | 5.65× faster |
| identity | 32 × 32 | 1,174.8 | 207.7 | 5.65× faster |
| full like | 3 elements | 530.5 | 93.7 | 5.66× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,208.0 | 566.7 | 5.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 17,562.5 | 3,100.0 | 5.67× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,100.0 | 900.0 | 5.67× faster |
| mean: empty rows | 576 elements | 3,259.0 | 574.7 | 5.67× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,463.2 | 785.9 | 5.68× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 6,761.9 | 1,190.5 | 5.68× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,762.5 | 662.0 | 5.68× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 169,712.7 | 29,859.2 | 5.68× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 6,771.4 | 1,190.5 | 5.69× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 6,771.4 | 1,190.5 | 5.69× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 170,136.2 | 29,895.0 | 5.69× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 833,467.9 | 146,256.0 | 5.70× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,370.0 | 240.0 | 5.71× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 201,280.0 | 35,260.0 | 5.71× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 6,800.0 | 1,190.5 | 5.71× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,520.7 | 266.0 | 5.72× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,131.8 | 197.8 | 5.72× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,124.6 | 196.5 | 5.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,256.3 | 568.8 | 5.73× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,708.8 | 821.1 | 5.74× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 17,775.0 | 3,087.5 | 5.76× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 7,238.1 | 1,257.1 | 5.76× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,222,419.8 | 212,140.0 | 5.76× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,247.5 | 736.5 | 5.77× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,194.0 | 725.5 | 5.78× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 111,165.5 | 19,229.2 | 5.78× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 40,619.5 | 7,019.5 | 5.79× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 18,250.0 | 3,150.0 | 5.79× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,728.5 | 643.5 | 5.79× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 110,991.7 | 19,135.7 | 5.80× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,959.7 | 682.5 | 5.80× faster |
| cross | 1,024 × 3 | 12,373.0 | 2,130.8 | 5.81× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 50,766.7 | 8,733.3 | 5.81× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,343.0 | 231.0 | 5.81× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 17,887.5 | 3,075.0 | 5.82× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,656.1 | 798.2 | 5.83× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,207,979.6 | 206,899.8 | 5.84× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 267,277.8 | 45,752.5 | 5.84× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 6,904.8 | 1,181.0 | 5.85× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 6,852.4 | 1,171.4 | 5.85× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,140.7 | 195.0 | 5.85× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,047.0 | 691.0 | 5.86× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 40,596.5 | 6,913.5 | 5.87× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 50,900.0 | 8,666.7 | 5.87× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 18,512.5 | 3,150.0 | 5.88× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 170,522.2 | 28,945.2 | 5.89× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 51,933.3 | 8,800.0 | 5.90× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,764.0 | 637.5 | 5.90× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 50,800.0 | 8,600.0 | 5.91× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,365.5 | 231.0 | 5.91× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 170,627.0 | 28,835.7 | 5.92× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 5,870.0 | 990.0 | 5.93× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 50,966.7 | 8,566.7 | 5.95× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 155,506.3 | 26,097.0 | 5.96× faster |
| zeros like | 1,024 elements | 682.8 | 114.4 | 5.97× faster |
| unique: return index | 8 elements | 2,270.0 | 380.0 | 5.97× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,315.0 | 220.0 | 5.98× faster |
| Output reuse: clip | 8 × 3, float64 | 1,037.8 | 173.3 | 5.99× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,440.0 | 240.0 | 6.00× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,664.9 | 777.2 | 6.00× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,325.0 | 4,712.5 | 6.01× faster |
| Arguments: std correction | 512 × 3, float64 | 12,450.0 | 2,070.0 | 6.01× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 1,896.1 | 315.2 | 6.01× faster |
| Arguments: std ddof | 512 × 3, float64 | 12,540.0 | 2,080.0 | 6.03× faster |
| linalg.norm | 1,024 elements | 898.8 | 148.8 | 6.04× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| Arguments: std dtype | 512 × 3, float64 | 12,465.0 | 2,060.0 | 6.05× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 203,900.0 | 33,560.0 | 6.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,900.0 | 1,300.0 | 6.08× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 7,119.0 | 1,171.4 | 6.08× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 5,622.5 | 924.5 | 6.08× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 17,214.0 | 2,827.8 | 6.09× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 18,899.9 | 3,100.0 | 6.10× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,181.0 | 1,176.2 | 6.11× faster |
| isclose | 1,024 elements | 8,510.5 | 1,392.8 | 6.11× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 52,866.7 | 8,633.3 | 6.12× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 7,350.0 | 1,200.0 | 6.12× faster |
| integer divide | 3 elements, int64 | 426.6 | 69.6 | 6.13× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,303.0 | 212.0 | 6.15× faster |
| around | 3 elements | 515.3 | 83.8 | 6.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,000.0 | 1,300.0 | 6.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,000.0 | 1,300.0 | 6.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,000.0 | 1,300.0 | 6.15× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,523.8 | 1,219.0 | 6.17× faster |
| Output reuse: std | 512 × 3, float64 | 12,881.0 | 2,084.3 | 6.18× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,721.0 | 601.5 | 6.19× faster |
| Output reuse: stack | 8 × 3, float64 | 1,130.7 | 182.2 | 6.20× faster |
| broadcast to | 1,024 elements | 1,149.5 | 185.3 | 6.21× faster |
| expand dims | 1,024 elements | 763.2 | 122.7 | 6.22× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,600.0 | 900.0 | 6.22× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,937.5 | 4,650.0 | 6.22× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 928.9 | 149.2 | 6.23× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 369.2 | 59.3 | 6.23× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 17,075.0 | 2,737.5 | 6.24× faster |
| integer true divide | 3 elements, int64 | 440.0 | 70.5 | 6.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 7,180.0 | 1,150.0 | 6.24× faster |
| matmul | 3 elements | 358.7 | 57.5 | 6.24× faster |
| allclose | 1,024 elements | 9,521.7 | 1,524.5 | 6.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 7,190.0 | 1,150.0 | 6.25× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 1,883.7 | 300.5 | 6.27× faster |
| Array method: any | 1,024 elements | 723.2 | 115.2 | 6.28× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 17,075.0 | 2,712.5 | 6.29× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 7,438.1 | 1,181.0 | 6.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,200.0 | 1,300.0 | 6.31× faster |
| random.randint | 1,024 elements | 7,520.0 | 1,192.0 | 6.31× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 17,112.5 | 2,712.5 | 6.31× faster |
| Output reuse: stack | 512 × 3, float64 | 4,157.0 | 658.7 | 6.31× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,495.2 | 1,185.7 | 6.32× faster |
| isneginf | 1,024 elements | 1,004.7 | 158.8 | 6.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,595.5 | 568.0 | 6.33× faster |
| argmin | 1,024 elements | 744.3 | 117.5 | 6.33× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 198,100.0 | 31,260.0 | 6.34× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 370.8 | 58.5 | 6.34× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 5,371.5 | 847.5 | 6.34× faster |
| hstack | 3 elements | 687.8 | 108.4 | 6.34× faster |
| ones | 3 elements | 422.6 | 66.5 | 6.35× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 17,075.0 | 2,687.5 | 6.35× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 21,652.0 | 3,401.5 | 6.37× faster |
| Output reuse: sum | 512 × 3, float64 | 3,987.5 | 626.3 | 6.37× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 1,984.3 | 311.0 | 6.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,300.0 | 1,300.0 | 6.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,300.0 | 1,300.0 | 6.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,300.0 | 1,300.0 | 6.38× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 21,661.0 | 3,390.5 | 6.39× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 198,520.0 | 31,060.0 | 6.39× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 25,350.0 | 3,960.0 | 6.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 1,890.2 | 294.5 | 6.42× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 1,551.6 | 241.4 | 6.43× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,250.0 | 350.0 | 6.43× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 5,539.0 | 860.0 | 6.44× faster |
| broadcast shapes | 1,024 elements | 720.3 | 111.7 | 6.45× faster |
| identity | 2 × 2 | 879.7 | 136.2 | 6.46× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 50,100.0 | 7,733.3 | 6.48× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,400.0 | 1,450.0 | 6.48× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,652.6 | 717.5 | 6.48× faster |
| outer | 3 elements | 885.5 | 136.5 | 6.49× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 50,200.0 | 7,733.3 | 6.49× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,100.0 | 1,400.0 | 6.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,100.0 | 1,400.0 | 6.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,100.0 | 1,400.0 | 6.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,200.0 | 800.0 | 6.50× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,064.5 | 163.5 | 6.51× faster |
| Array method: mean | 1,024 elements | 1,275.0 | 195.7 | 6.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 50,400.0 | 7,733.3 | 6.52× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,451.2 | 222.0 | 6.54× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 23,025.0 | 3,510.0 | 6.56× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,980.0 | 606.5 | 6.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 50,100.0 | 7,633.3 | 6.56× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,528.8 | 232.8 | 6.57× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,055.0 | 465.0 | 6.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,200.0 | 1,400.0 | 6.57× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 4,140.0 | 630.0 | 6.57× faster |
| linspace: dtype=bool | 512 samples | 2,830.0 | 430.0 | 6.58× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,028.9 | 156.3 | 6.58× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 26,205.0 | 3,970.0 | 6.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 1,580.5 | 238.7 | 6.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 800.0 | 6.63× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,416.8 | 2,323.7 | 6.63× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,010.0 | 1,810.0 | 6.64× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,250.0 | 1,840.0 | 6.66× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,117.0 | 617.5 | 6.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,105.8 | 765.8 | 6.67× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 976.3 | 146.2 | 6.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,350.0 | 1,400.0 | 6.68× faster |
| Arguments: var correction | 512 × 3, float64 | 12,095.0 | 1,810.0 | 6.68× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,534.2 | 229.5 | 6.69× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 972.8 | 145.5 | 6.69× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 106,875.5 | 15,947.5 | 6.70× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,602.5 | 686.5 | 6.70× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,622.8 | 689.5 | 6.70× faster |
| broadcast to | 3 elements | 1,197.5 | 178.5 | 6.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,400.0 | 1,400.0 | 6.71× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,545.0 | 230.0 | 6.72× faster |
| round | 3 elements | 447.1 | 66.3 | 6.74× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,559.0 | 231.3 | 6.74× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 107,132.5 | 15,847.5 | 6.76× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,022.3 | 151.2 | 6.76× faster |
| Output reuse: nansum | 512 × 3, float64 | 5,989.0 | 883.0 | 6.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,500.0 | 1,400.0 | 6.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 750.0 | 6.80× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 5,742.5 | 843.0 | 6.81× faster |
| Output reuse: var | 512 × 3, float64 | 14,589.0 | 2,137.5 | 6.83× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,230.0 | 180.0 | 6.83× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 24,065.0 | 3,520.0 | 6.84× faster |
| sum | 1,024 elements | 821.7 | 119.9 | 6.85× faster |
| ones like | 3 elements | 617.2 | 90.0 | 6.86× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 4,653.7 | 678.2 | 6.86× faster |
| Arguments: flip axis | 8 × 3, float64 | 718.0 | 104.5 | 6.87× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,500.0 | 800.0 | 6.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 800.0 | 6.88× faster |
| Arguments: split axis | 512 × 3, float64 | 2,830.0 | 410.0 | 6.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 750.0 | 6.93× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,260.5 | 614.0 | 6.94× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 24,785.1 | 3,560.0 | 6.96× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,373.8 | 484.5 | 6.96× faster |
| integer operator.true divide | 3 elements, int64 | 458.6 | 65.8 | 6.97× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,594.5 | 658.0 | 6.98× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 105,236.7 | 15,069.0 | 6.98× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,141.5 | 593.0 | 6.98× faster |
| clip | 3 elements | 980.9 | 140.0 | 7.01× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 233,620.0 | 33,280.0 | 7.02× faster |
| cumsum | 3 elements | 702.8 | 100.0 | 7.03× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,494.0 | 212.5 | 7.03× faster |
| broadcast shapes | 3 elements | 698.5 | 99.3 | 7.04× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 805.0 | 114.2 | 7.05× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,827.5 | 401.3 | 7.05× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 3,750.0 | 530.0 | 7.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 923.8 | 130.5 | 7.08× faster |
| Arguments: array split axis | 512 × 3, float64 | 2,620.0 | 370.0 | 7.08× faster |
| meshgrid | two 3-element vectors | 5,545.5 | 782.7 | 7.08× faster |
| argmin | 3 elements | 533.2 | 75.3 | 7.09× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 942.2 | 132.8 | 7.09× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,490.0 | 350.0 | 7.11× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 105,689.2 | 14,844.0 | 7.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,700.0 | 800.0 | 7.12× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 929.7 | 130.5 | 7.13× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,000.0 | 420.0 | 7.14× faster |
| amin | 1,024 elements | 745.1 | 104.3 | 7.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,400.0 | 750.0 | 7.20× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,269.7 | 453.3 | 7.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,800.0 | 800.0 | 7.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,800.0 | 800.0 | 7.25× faster |
| amax | 1,024 elements | 751.8 | 103.7 | 7.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 930.5 | 128.1 | 7.26× faster |
| logical and: int64 / float scalar | 576 elements | 948.8 | 130.5 | 7.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 947.7 | 130.1 | 7.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 700.0 | 7.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,100.0 | 700.0 | 7.29× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,551.3 | 487.3 | 7.29× faster |
| dot | 3 elements | 269.6 | 37.0 | 7.29× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,396.8 | 191.5 | 7.29× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,081.8 | 148.3 | 7.30× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,056.5 | 144.8 | 7.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,850.5 | 800.0 | 7.31× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 3,414.3 | 466.7 | 7.32× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,517.5 | 206.8 | 7.34× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 8,968.5 | 1,221.0 | 7.35× faster |
| sort | 16 × 64, bool, strided axis 0 | 10,816.3 | 1,472.3 | 7.35× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,252.5 | 441.5 | 7.37× faster |
| 2D vector dot product | pre-existing rows | 266.2 | 36.1 | 7.37× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,061.8 | 144.0 | 7.37× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 818.5 | 111.0 | 7.37× faster |
| Output reuse: all | 8 × 3, float64 | 880.5 | 119.2 | 7.38× faster |
| logical and: int64 / float scalar first | 576 elements | 957.5 | 129.5 | 7.39× faster |
| 3D vector dot product | pre-existing rows | 266.7 | 36.0 | 7.40× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 3,419.0 | 461.9 | 7.40× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 26,385.0 | 3,560.0 | 7.41× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,732.2 | 503.2 | 7.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 26,435.0 | 3,550.0 | 7.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,000.0 | 800.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,000.0 | 800.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,000.0 | 800.0 | 7.50× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,312.5 | 441.2 | 7.51× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,994.5 | 532.0 | 7.51× faster |
| operator.matmul | 3 elements | 424.8 | 56.5 | 7.52× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,327.3 | 441.0 | 7.54× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,418.7 | 187.8 | 7.56× faster |
| linspace: dtype=int64 | 8 samples | 2,570.0 | 340.0 | 7.56× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,336.8 | 176.8 | 7.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,300.0 | 700.0 | 7.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 700.0 | 7.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,341.7 | 440.5 | 7.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,700.0 | 750.0 | 7.60× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,030.5 | 135.5 | 7.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,100.0 | 800.0 | 7.62× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,220.0 | 160.0 | 7.62× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 1,900.8 | 249.0 | 7.63× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 233,160.0 | 30,540.0 | 7.63× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,008.0 | 132.0 | 7.64× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 27,160.1 | 3,550.0 | 7.65× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,247.0 | 554.0 | 7.67× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 104,598.5 | 13,616.8 | 7.68× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 101,479.3 | 13,190.5 | 7.69× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 105,225.5 | 13,664.0 | 7.70× faster |
| argmax | 3 elements | 521.8 | 67.8 | 7.70× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 106,027.8 | 13,762.7 | 7.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 700.0 | 7.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,400.0 | 700.0 | 7.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 700.0 | 7.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 700.0 | 7.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 700.0 | 7.71× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,408.2 | 441.0 | 7.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,800.0 | 750.0 | 7.73× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 105,179.5 | 13,584.0 | 7.74× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 62,471.5 | 8,063.5 | 7.75× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,343.5 | 431.2 | 7.75× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,638.5 | 340.0 | 7.76× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,616.8 | 465.5 | 7.77× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,790.0 | 230.0 | 7.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,450.0 | 700.0 | 7.79× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,493.7 | 447.7 | 7.80× faster |
| Array method: all | 3 elements | 514.2 | 65.8 | 7.81× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 30,552.0 | 3,905.0 | 7.82× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,286.5 | 164.0 | 7.84× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 233,199.8 | 29,720.0 | 7.85× faster |
| fabs | 1,024 elements | 1,841.0 | 234.0 | 7.87× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,536.8 | 195.0 | 7.88× faster |
| logical and: int64 / int scalar | 576 elements | 1,028.0 | 130.3 | 7.89× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 22,970.0 | 2,910.0 | 7.89× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 23,090.0 | 2,925.0 | 7.89× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 108,492.8 | 13,739.5 | 7.90× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,624.6 | 332.3 | 7.90× faster |
| Output reuse: any | 8 × 3, float64 | 908.0 | 114.7 | 7.91× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 234,739.8 | 29,660.0 | 7.91× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,581,999.2 | 450,239.8 | 7.96× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 23,315.0 | 2,930.0 | 7.96× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 1,910.0 | 240.0 | 7.96× faster |
| logical and: int64 / int scalar first | 576 elements | 1,029.0 | 129.2 | 7.96× faster |
| expand dims | 3 elements | 799.8 | 100.2 | 7.98× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,538.5 | 192.8 | 7.98× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,235.0 | 2,905.0 | 8.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,600.0 | 700.0 | 8.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,600.0 | 700.0 | 8.00× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,255.8 | 280.8 | 8.03× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,817,539.6 | 225,859.8 | 8.05× faster |
| squared length | 3 elements | 307.0 | 38.1 | 8.06× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,650.0 | 700.0 | 8.07× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,478.7 | 429.3 | 8.10× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 220.0 | 8.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 700.0 | 8.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,700.0 | 700.0 | 8.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,700.0 | 700.0 | 8.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,700.0 | 700.0 | 8.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,700.0 | 700.0 | 8.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,700.0 | 700.0 | 8.14× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,643.2 | 447.0 | 8.15× faster |
| 2D vector squared length | pre-existing rows | 302.3 | 37.0 | 8.16× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,216.2 | 148.5 | 8.19× faster |
| determinant | 3 × 3 | 1,023.8 | 124.6 | 8.22× faster |
| 3D vector squared length | pre-existing rows | 307.0 | 37.3 | 8.22× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,691.7 | 447.0 | 8.26× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,355.8 | 164.0 | 8.27× faster |
| diagflat | 32 elements | 2,343.8 | 283.5 | 8.27× faster |
| Output reuse: cumsum | 512 × 3, float64 | 3,753.5 | 454.0 | 8.27× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,800.0 | 700.0 | 8.29× faster |
| Output reuse: cumprod | 512 × 3, float64 | 3,765.0 | 454.0 | 8.29× faster |
| Output reuse: sum | 8 × 3, float64 | 883.5 | 105.7 | 8.35× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 23,580.1 | 2,820.0 | 8.36× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,712.0 | 442.0 | 8.40× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 23,690.0 | 2,820.0 | 8.40× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,213.0 | 144.0 | 8.42× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 5,140.0 | 610.0 | 8.43× faster |
| isposinf | 1,024 elements | 1,284.5 | 152.0 | 8.45× faster |
| Output reuse: prod | 8 × 3, float64 | 884.5 | 104.5 | 8.46× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,391.0 | 636.5 | 8.47× faster |
| linspace: dtype=bool | 8 samples | 2,380.0 | 280.0 | 8.50× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,454.2 | 641.2 | 8.51× faster |
| random.uniform | 3 elements | 1,071.2 | 125.5 | 8.54× faster |
| mean method: out | 512 × 4 × 3, float64 | 23,715.1 | 2,775.0 | 8.55× faster |
| mean function: out | 512 × 4 × 3, float64 | 23,765.0 | 2,780.0 | 8.55× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,218.5 | 142.5 | 8.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 700.0 | 8.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,000.0 | 700.0 | 8.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,000.0 | 700.0 | 8.57× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,408.3 | 164.0 | 8.59× faster |
| linspace: endpoint=False | 512 samples | 2,240.0 | 260.0 | 8.62× faster |
| array split | 1,024 elements | 3,149.0 | 364.5 | 8.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,050.0 | 700.0 | 8.64× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,916.5 | 453.0 | 8.65× faster |
| Arguments: size axis | 512 × 3, float64 | 1,040.0 | 120.0 | 8.67× faster |
| prod | 3 elements | 741.2 | 85.0 | 8.72× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,361.5 | 612.5 | 8.75× faster |
| zeros like | 3 elements | 494.8 | 56.4 | 8.77× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,949.8 | 447.0 | 8.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 10,520.1 | 1,190.0 | 8.84× faster |
| isneginf | 3 elements | 709.5 | 80.2 | 8.84× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,366.3 | 154.5 | 8.84× faster |
| split | 1,024 elements | 3,337.3 | 372.0 | 8.97× faster |
| cumprod | 3 elements | 619.6 | 69.0 | 8.98× faster |
| linspace: retstep=True | 512 samples | 2,430.0 | 270.0 | 9.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,160.1 | 240.0 | 9.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 1,810.0 | 200.0 | 9.05× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,900.5 | 650.7 | 9.07× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 9,200.0 | 1,014.3 | 9.07× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,245.0 | 136.7 | 9.10× faster |
| Output reuse: cumprod | 8 × 3, float64 | 842.5 | 92.5 | 9.11× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,050.0 | 225.0 | 9.11× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,060.0 | 225.0 | 9.16× faster |
| Output reuse: isneginf | 8 × 3, float64 | 674.2 | 73.5 | 9.17× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,175.0 | 2,940.0 | 9.24× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,435.5 | 587.5 | 9.25× faster |
| Array method: mean | 3 elements | 1,094.0 | 118.0 | 9.27× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 36,216.0 | 3,901.5 | 9.28× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 70,253.5 | 7,567.0 | 9.28× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,035.8 | 111.5 | 9.29× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,858.8 | 630.5 | 9.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,150.0 | 2,920.0 | 9.30× faster |
| Arguments: split axis | 8 × 3, float64 | 2,872.8 | 308.5 | 9.31× faster |
| indices | 2 × 2 | 1,419.5 | 152.0 | 9.34× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,545.0 | 272.0 | 9.36× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,371.5 | 146.0 | 9.39× faster |
| Arguments: tile reps | 8 × 3, float64 | 1,544.0 | 164.0 | 9.41× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 1,723.0 | 183.0 | 9.42× faster |
| Arguments: interp period | 8 elements | 4,485.3 | 476.3 | 9.42× faster |
| Output reuse: logical xor | 8 × 3, float64 | 761.0 | 80.8 | 9.42× faster |
| Output reuse: logical and | 8 × 3, float64 | 775.5 | 82.3 | 9.43× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 22,485.0 | 2,380.0 | 9.45× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,147,879.6 | 226,660.0 | 9.48× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,280.0 | 240.0 | 9.50× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,392.5 | 146.5 | 9.51× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,246,159.2 | 446,320.0 | 9.51× faster |
| Output reuse: cumsum | 8 × 3, float64 | 859.3 | 89.5 | 9.60× faster |
| sum function: out | 512 × 4 × 3, float64 | 22,385.0 | 2,320.0 | 9.65× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,285.0 | 132.5 | 9.70× faster |
| Output reuse: amax | 8 × 3, float64 | 968.3 | 99.8 | 9.71× faster |
| Output reuse: amin | 8 × 3, float64 | 997.7 | 102.5 | 9.73× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,453.0 | 148.8 | 9.77× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,452.0 | 148.5 | 9.78× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 23,466.7 | 2,400.0 | 9.78× faster |
| Arguments: array split axis | 8 × 3, float64 | 2,612.3 | 265.2 | 9.85× faster |
| linspace: dtype=float64 | 512 samples | 2,585.0 | 260.0 | 9.94× faster |
| linspace: endpoint=False | 8 samples | 1,890.0 | 190.0 | 9.95× faster |
| Output reuse: logical or | 8 × 3, float64 | 777.0 | 77.5 | 10.03× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 23,766.7 | 2,366.7 | 10.04× faster |
| stack | 3 elements | 1,086.6 | 108.1 | 10.05× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 10,228.6 | 1,014.3 | 10.08× faster |
| diagflat | 3 elements | 2,060.2 | 204.3 | 10.09× faster |
| linspace | 1,024 elements | 2,502.5 | 246.0 | 10.17× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 78,457.0 | 7,711.2 | 10.17× faster |
| array split | 3 elements | 2,682.8 | 260.7 | 10.29× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 100,122.7 | 9,644.5 | 10.38× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 100,886.7 | 9,667.3 | 10.44× faster |
| amin | 3 elements | 654.3 | 62.6 | 10.45× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,530.0 | 240.0 | 10.54× faster |
| roll | 1,024 elements | 3,095.0 | 293.0 | 10.56× faster |
| squared distance | 3 elements | 494.9 | 46.5 | 10.63× faster |
| linspace: retstep=True | 8 samples | 2,040.0 | 190.0 | 10.74× faster |
| mean | 1,024 elements | 1,429.5 | 132.7 | 10.77× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 68,933.3 | 6,400.0 | 10.77× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,792.2 | 17,237.7 | 10.89× faster |
| split | 3 elements | 2,848.0 | 261.3 | 10.90× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,666.9 | 17,116.7 | 10.91× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,574.8 | 1,333.3 | 10.93× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 189,891.4 | 17,361.7 | 10.94× faster |
| amax | 3 elements | 663.5 | 60.5 | 10.96× faster |
| isposinf | 3 elements | 905.0 | 82.5 | 10.97× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,581.0 | 144.0 | 10.98× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,672.8 | 515.3 | 11.01× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,095.0 | 190.0 | 11.03× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,915.5 | 445.2 | 11.04× faster |
| interp.periodic | 3 elements | 4,841.0 | 438.0 | 11.05× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,079.0 | 459.2 | 11.06× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 70,100.0 | 6,333.3 | 11.07× faster |
| argwhere | 3 elements | 1,046.0 | 94.2 | 11.11× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,955.5 | 443.7 | 11.17× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 13,850.0 | 1,240.0 | 11.17× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 3,775.2 | 337.3 | 11.19× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,826.5 | 1,234.3 | 11.20× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 189,529.9 | 16,782.0 | 11.29× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,025.3 | 90.7 | 11.30× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 194,395.3 | 17,191.3 | 11.31× faster |
| sum | 3 elements | 672.3 | 59.3 | 11.34× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,672.7 | 147.1 | 11.37× faster |
| distance | 3 elements | 807.3 | 71.0 | 11.38× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 5,262.0 | 461.0 | 11.41× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 195,185.3 | 17,062.0 | 11.44× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,830.1 | 2,340.0 | 11.47× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 14,260.0 | 1,240.0 | 11.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,465.0 | 2,385.0 | 11.52× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,478.5 | 473.2 | 11.58× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 335,804.4 | 28,974.2 | 11.59× faster |
| any | 3 elements | 888.0 | 76.5 | 11.61× faster |
| linspace: dtype=float64 | 8 samples | 2,210.0 | 190.0 | 11.63× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 5,355.5 | 459.0 | 11.67× faster |
| nanmin | 1,024 elements, finite/NaN | 1,613.8 | 138.3 | 11.67× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,630.3 | 652.5 | 11.69× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,629.5 | 651.5 | 11.71× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,806.5 | 154.2 | 11.71× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 340,189.6 | 29,021.4 | 11.72× faster |
| tile | 3 elements | 1,269.5 | 108.2 | 11.73× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 336,606.7 | 28,697.0 | 11.73× faster |
| Output reuse: isposinf | 8 × 3, float64 | 860.5 | 73.0 | 11.79× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 3,605.3 | 304.8 | 11.83× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 339,819.6 | 28,611.7 | 11.88× faster |
| 2D vector squared distance | pre-existing rows | 501.2 | 42.2 | 11.89× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 206,351.9 | 17,320.7 | 11.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,643.7 | 137.8 | 11.93× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 207,004.9 | 17,323.0 | 11.95× faster |
| Arguments: unique equal nan | 8 elements | 3,633.5 | 303.3 | 11.98× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 7,675.0 | 640.0 | 11.99× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 206,383.9 | 17,100.0 | 12.07× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 204,901.1 | 16,944.7 | 12.09× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 6,050.0 | 500.0 | 12.10× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 7,655.0 | 630.0 | 12.15× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 5,708.5 | 469.0 | 12.17× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,299.5 | 106.7 | 12.17× faster |
| 3D vector distance | pre-existing rows | 798.3 | 64.9 | 12.29× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 6,761.9 | 547.6 | 12.35× faster |
| 3D vector length (norm) | pre-existing rows | 537.9 | 43.6 | 12.35× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 6,776.2 | 547.6 | 12.37× faster |
| linalg.norm | 3 elements | 547.6 | 44.2 | 12.38× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,522.0 | 438.5 | 12.59× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 216,904.6 | 17,097.3 | 12.69× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 223,443.4 | 17,558.7 | 12.73× faster |
| 2D vector length (norm) | pre-existing rows | 542.0 | 42.6 | 12.73× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 223,068.2 | 17,488.0 | 12.76× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 5,832.5 | 457.0 | 12.76× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 368,429.0 | 28,752.5 | 12.81× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 20,034.0 | 1,563.3 | 12.82× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 204,619.8 | 15,960.0 | 12.82× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 204,840.0 | 15,940.0 | 12.85× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 221,905.9 | 17,259.7 | 12.86× faster |
| unique: axis=0, return counts | 512 × 2 | 104,730.1 | 8,145.0 | 12.86× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 217,529.1 | 16,914.8 | 12.86× faster |
| 2D vector distance | pre-existing rows | 800.0 | 61.7 | 12.96× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 223,928.1 | 17,258.7 | 12.97× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 369,039.5 | 28,380.0 | 13.00× faster |
| sum | 16,384 values, packed bool | 6,659.8 | 511.7 | 13.01× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 233,600.0 | 17,920.0 | 13.04× faster |
| 3D vector squared distance | pre-existing rows | 600.4 | 45.8 | 13.10× faster |
| any | 1,024 elements | 1,031.3 | 78.2 | 13.18× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,118.3 | 84.3 | 13.27× faster |
| roll | 3 elements | 2,759.7 | 204.5 | 13.50× faster |
| unique: return counts | 8 elements | 3,780.0 | 280.0 | 13.50× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 2,570.0 | 190.0 | 13.53× faster |
| unique: axis=0, return index | 512 × 2 | 109,880.2 | 8,090.0 | 13.58× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,216.5 | 236.3 | 13.61× faster |
| unique: return index, return counts, return inverse | 8 elements | 6,620.0 | 485.0 | 13.65× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 235,676.4 | 17,169.5 | 13.73× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 236,091.6 | 17,157.3 | 13.76× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 116,185.2 | 8,380.0 | 13.86× faster |
| all | 3 elements | 826.4 | 59.6 | 13.87× faster |
| isclose | 16 × 16, strided int64, broadcast column | 9,561.2 | 663.0 | 14.42× faster |
| normalize | 3 elements | 898.3 | 61.0 | 14.73× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 96,978.8 | 6,564.5 | 14.77× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 236,760.0 | 15,860.0 | 14.93× faster |
| Arguments: unique options | 8 elements | 6,427.0 | 429.8 | 14.96× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 18,319.8 | 1,220.0 | 15.02× faster |
| nanmin | 3 elements, finite/NaN | 1,488.2 | 98.8 | 15.07× faster |
| Arguments: size axis | 8 × 3, float64 | 1,045.5 | 69.3 | 15.10× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 47,350.7 | 3,096.5 | 15.29× faster |
| 3D vector normalization | pre-existing rows | 916.3 | 59.6 | 15.38× faster |
| Output reuse: amin | 512 × 3, float64 | 7,084.0 | 456.0 | 15.54× faster |
| Output reuse: amax | 512 × 3, float64 | 7,123.3 | 455.0 | 15.66× faster |
| 2D vector normalization | pre-existing rows | 915.1 | 58.4 | 15.67× faster |
| nanmax | 3 elements, finite/NaN | 1,558.3 | 98.3 | 15.86× faster |
| Output reuse: std | 8 × 3, float64 | 4,861.7 | 306.5 | 15.86× faster |
| mean | 3 elements | 1,249.3 | 78.7 | 15.86× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 51,760.0 | 3,240.0 | 15.98× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,132.5 | 133.0 | 16.03× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 146,860.1 | 9,100.0 | 16.14× faster |
| allclose | 16 × 16, strided float64, broadcast column | 10,497.5 | 648.0 | 16.20× faster |
| sum | 128 values, packed bool | 987.8 | 59.8 | 16.53× faster |
| Output reuse: mean | 8 × 3, float64 | 1,801.0 | 108.5 | 16.60× faster |
| linspace: subnormal scalar endpoints | 8 samples | 2,510.0 | 150.0 | 16.73× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,263.3 | 135.0 | 16.76× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 17,062.5 | 1,012.5 | 16.85× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 17,087.5 | 1,012.5 | 16.88× faster |
| isclose | 16 × 16, strided float64, broadcast column | 9,164.0 | 536.3 | 17.09× faster |
| var | 1,024 elements | 4,912.0 | 287.2 | 17.10× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,133.0 | 236.2 | 17.49× faster |
| Output reuse: var | 8 × 3, float64 | 4,531.5 | 257.0 | 17.63× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 314,738.2 | 17,467.5 | 18.02× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 314,175.2 | 17,433.5 | 18.02× faster |
| linalg.det | 3 × 3 | 2,200.0 | 122.0 | 18.03× faster |
| std | 1,024 elements | 5,206.3 | 287.5 | 18.11× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 318,949.2 | 17,499.2 | 18.23× faster |
| Arguments: var correction | 8 × 3, float64 | 4,163.5 | 228.0 | 18.26× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 319,363.9 | 17,418.0 | 18.34× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,389.8 | 236.5 | 18.56× faster |
| linspace: array endpoints, axis=1 | 512 samples | 9,670.0 | 520.0 | 18.60× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,804.0 | 96.7 | 18.65× faster |
| linspace | 3 elements | 1,892.5 | 101.2 | 18.70× faster |
| nansum | 1,024 elements, finite/NaN | 3,667.3 | 195.5 | 18.76× faster |
| linspace: array endpoints, axis=1 | 8 samples | 5,630.0 | 300.0 | 18.77× faster |
| random.randint | 3 elements | 1,997.5 | 105.8 | 18.89× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,096.0 | 215.5 | 19.01× faster |
| Arguments: std correction | 8 × 3, float64 | 4,385.3 | 228.7 | 19.17× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 50,100.0 | 2,600.0 | 19.27× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 50,100.0 | 2,600.0 | 19.27× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,585.0 | 130.2 | 19.85× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 344,379.3 | 17,343.8 | 19.86× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 344,116.5 | 17,240.3 | 19.96× faster |
| Array protocol: contains | 3 int64 elements | 729.3 | 36.3 | 20.08× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,352.8 | 215.0 | 20.25× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,194.7 | 106.3 | 20.66× faster |
| coplanar: integer points | 576 elements | 14,848.8 | 698.0 | 21.27× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,120.0 | 141.5 | 22.05× faster |
| random.seed | seed value | 1,056.7 | 47.5 | 22.25× faster |
| nansum | 3 elements, finite/NaN | 1,905.8 | 79.8 | 23.90× faster |
| unique: axis=0, return index | 8 × 2 | 10,680.0 | 400.0 | 26.70× faster |
| unique: axis=0, return counts | 8 × 2 | 12,000.0 | 440.0 | 27.27× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 13,292.8 | 472.7 | 28.12× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 8,053.0 | 283.5 | 28.41× faster |
| Arguments: allclose atol | 8 × 3, float64 | 7,306.3 | 250.7 | 29.14× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 15,105.0 | 500.0 | 30.21× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 7,285.0 | 217.7 | 33.46× faster |
| var | 3 elements | 4,129.0 | 121.2 | 34.05× faster |
| allclose | 3 elements | 7,560.5 | 216.0 | 35.00× faster |
| std | 3 elements | 4,442.8 | 121.7 | 36.49× faster |
| Arguments: isclose atol | 8 × 3, float64 | 6,357.8 | 172.5 | 36.86× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 7,127.3 | 184.5 | 38.63× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 6,393.5 | 158.0 | 40.47× faster |
| isclose | 3 elements | 6,677.5 | 160.3 | 41.67× faster |
| unique | 3 elements | 4,600.0 | 105.2 | 43.72× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 54,196.8 | 1,089.2 | 49.76× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 18,688.5 | 139.2 | 134.21× faster |
| 3D vector cross product | pre-existing rows | 7,404.4 | 53.4 | 138.53× faster |
| cross | 3 elements | 7,611.2 | 54.7 | 139.16× faster |
| Array protocol: repr | 3 int64 elements | 8,250.0 | 57.4 | 143.72× faster |
| coplanar | 4 points | 10,146.0 | 59.7 | 169.81× faster |
| coplanar | 1,024 points | 672,253.9 | 870.7 | 772.04× faster |
| get vector math | Python setting | — | 32.9 | — |
| set vector math | Python setting | — | 28.6 | — |
| vector math | Python setting | — | 572.6 | — |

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
`tolistoftuples` and `totuples` compare with `struct.iter_unpack` directly on NumPy's
contiguous buffer, using three float64 or int64 values per row.
`nvarray` construction is compared with NumPy `zeros`. The tested `empty` arrays
are uninitialized in both libraries. The NumPy coplanarity expression
and nvarray use an absolute tolerance of `1e-12`.
Tests use ordinary nonzero inputs; edge-case behavior can differ. Timings
include benchmark invocation overhead and vary between runs.

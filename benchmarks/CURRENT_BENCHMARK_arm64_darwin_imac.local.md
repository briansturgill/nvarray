# nvarray full benchmark (arm64, darwin)

**Run started** 2026-12-26 15:08 MST on **imac.local**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4762/5042**
Output reuse at or above 2.0× NumPy: **757/1372**
Median nvarray vs NumPy: **2.60× faster** · Average nvarray vs NumPy: **3.99× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 23,877.1 | 65,128.0 | 2.73× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 15,162.3 | 37,583.2 | 2.48× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,433.4 | 32,608.4 | 2.11× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,400.0 | 32,516.6 | 2.11× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,491.6 | 35,675.0 | 2.04× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,508.2 | 35,666.6 | 2.04× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 10,417.1 | 1.89× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 270.7 | 476.5 | 1.76× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,341.6 | 19,883.4 | 1.75× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,375.0 | 19,866.6 | 1.75× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,658.4 | 20,075.0 | 1.72× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 283.3 | 487.5 | 1.72× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,658.4 | 19,958.4 | 1.71× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,569.9 | 2,683.0 | 1.71× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,916.6 | 35,550.0 | 1.70× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,900.0 | 35,508.4 | 1.70× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,025.0 | 32,316.6 | 1.70× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,016.6 | 32,233.4 | 1.70× slower |
| arange: integer step **NumPy wins** | 10,000 elements | 1,728.0 | 2,906.9 | 1.68× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,658.4 | 20,466.6 | 1.62× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,658.4 | 20,433.4 | 1.61× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 8,792.0 | 1.60× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,816.6 | 20,416.6 | 1.59× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,825.0 | 20,408.4 | 1.59× slower |
| interp **NumPy wins** | 1,024 elements | 4,977.7 | 7,553.3 | 1.52× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 2,221.6 | 3,233.6 | 1.46× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 2,237.9 | 3,242.0 | 1.45× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,966.8 | 23,008.4 | 1.44× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,983.2 | 22,991.6 | 1.44× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,341.8 | 26,116.8 | 1.42× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,316.6 | 25,908.2 | 1.41× slower |
| interp **NumPy wins** | 128 × 128, strided float64 queries, 2 samples | 60,973.1 | 86,185.3 | 1.41× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,525.0 | 22,875.0 | 1.38× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,550.0 | 22,841.8 | 1.38× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 44.2 | 59.6 | 1.35× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 44.2 | 59.4 | 1.34× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,100.0 | 19,775.0 | 1.31× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,975.0 | 19,600.0 | 1.31× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,100.0 | 19,725.0 | 1.31× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 16,817.2 | 21,862.5 | 1.30× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 15,108.2 | 19,625.0 | 1.30× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 16,819.2 | 21,794.6 | 1.30× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 2,354.2 | 3,022.9 | 1.28× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,166.6 | 23,300.0 | 1.28× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,166.6 | 23,283.4 | 1.28× slower |
| sort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,309.0 | 6,796.9 | 1.28× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 17,079.2 | 21,772.0 | 1.27× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 17,094.0 | 21,756.5 | 1.27× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,616.6 | 24,958.2 | 1.27× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,625.0 | 24,966.6 | 1.27× slower |
| sort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 5,399.9 | 6,787.0 | 1.26× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,733.4 | 23,433.2 | 1.25× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,733.2 | 23,416.8 | 1.25× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,275.0 | 20,300.0 | 1.25× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,291.6 | 20,258.2 | 1.24× slower |
| argsort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,782.4 | 7,185.8 | 1.24× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,083.5 | 2,562.5 | 1.23× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,466.6 | 20,233.4 | 1.23× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,466.8 | 20,225.0 | 1.23× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 2,587.5 | 3,175.0 | 1.23× slower |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 10,058.4 | 12,263.2 | 1.22× slower |
| Output reuse: nanmax across rows **Below 2.0×** | 512 × 64, float64 | 10,069.0 | 12,273.1 | 1.22× slower |
| Typed indices: repeat **NumPy wins** | 1,024 indices, int64 vector, strided int64 counts | 2,490.3 | 3,032.0 | 1.22× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,790.9 | 3,395.5 | 1.22× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,124.9 | 2,583.5 | 1.22× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,158.2 | 13,508.2 | 1.21× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,166.8 | 13,516.8 | 1.21× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,792.0 | 3,375.0 | 1.21× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,416.8 | 25,766.6 | 1.20× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,450.0 | 25,775.0 | 1.20× slower |
| Contour: read-only buffer **NumPy wins** | 36 × 2, float64 | 318.5 | 382.7 | 1.20× slower |
| Contour: read-only buffer **NumPy wins** | 100 × 2, float64 | 319.0 | 383.1 | 1.20× slower |
| Contour: read-only buffer **NumPy wins** | 12 × 2, float64 | 319.0 | 382.5 | 1.20× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,533.4 | 22,200.0 | 1.20× slower |
| Contour: read-only buffer **NumPy wins** | 1,000 × 2, float64 | 318.7 | 381.3 | 1.20× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,125.0 | 2,541.5 | 1.20× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,125.0 | 2,541.5 | 1.20× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 6,063.1 | 7,193.2 | 1.19× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,854.5 | 3,375.0 | 1.18× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,400.0 | 13,466.6 | 1.18× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 3,395.5 | 1.18× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,391.6 | 13,450.0 | 1.18× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,499.9 | 5,292.0 | 1.18× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 50,166.7 | 58,847.3 | 1.17× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 49,388.7 | 57,805.6 | 1.17× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 49,416.7 | 57,833.3 | 1.17× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 49,416.7 | 57,750.0 | 1.17× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 398.5 | 465.4 | 1.17× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 398.3 | 464.8 | 1.17× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,508.4 | 22,758.2 | 1.17× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 390.8 | 455.8 | 1.17× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 399.0 | 465.0 | 1.17× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 49,486.0 | 57,486.0 | 1.16× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 16,916.7 | 19,583.3 | 1.16× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 50,222.3 | 58,083.3 | 1.16× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 49,347.3 | 57,055.7 | 1.16× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 49,305.3 | 57,000.0 | 1.16× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,139.0 | 19,791.7 | 1.15× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 400.8 | 457.7 | 1.14× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 16,944.7 | 19,263.7 | 1.14× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,608.1 | 4,096.8 | 1.14× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 16,958.3 | 19,180.3 | 1.13× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,153.0 | 19,389.0 | 1.13× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 400.6 | 452.5 | 1.13× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 393.3 | 443.8 | 1.13× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 393.5 | 443.5 | 1.13× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,125.0 | 22,675.0 | 1.13× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 5,575.2 | 6,275.5 | 1.13× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 400.8 | 450.4 | 1.12× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,175.0 | 22,666.8 | 1.12× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,013.6 | 19,083.3 | 1.12× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 402.1 | 450.6 | 1.12× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 10,733.8 | 12,024.5 | 1.12× slower |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 77,166.7 | 86,353.3 | 1.12× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 12,863.6 | 14,362.2 | 1.12× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 75,692.5 | 84,339.2 | 1.11× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,111.0 | 19,055.3 | 1.11× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 76,093.3 | 84,607.5 | 1.11× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 403.5 | 448.1 | 1.11× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,111.0 | 19,000.0 | 1.11× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 75,639.2 | 83,950.0 | 1.11× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,027.7 | 18,875.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 49,069.7 | 54,389.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 49,139.0 | 54,458.4 | 1.11× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 395.0 | 437.5 | 1.11× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 402.7 | 445.0 | 1.11× slower |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 79,135.0 | 87,439.2 | 1.10× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 79,120.8 | 87,320.0 | 1.10× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,166.7 | 18,944.7 | 1.10× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 76,190.0 | 84,067.5 | 1.10× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 75,904.2 | 83,720.8 | 1.10× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,430.7 | 19,222.3 | 1.10× slower |
| bitwise xor: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 76,370.0 | 84,218.3 | 1.10× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 78,111.7 | 86,080.0 | 1.10× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 | 6,031.3 | 6,640.6 | 1.10× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 460.9 | 507.5 | 1.10× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 394.2 | 434.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,389.0 | 19,139.0 | 1.10× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 402.1 | 442.5 | 1.10× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 394.6 | 434.2 | 1.10× slower |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 76,898.3 | 84,519.2 | 1.10× slower |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 76,363.3 | 83,901.7 | 1.10× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 76,635.0 | 84,183.3 | 1.10× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,825.0 | 14,083.4 | 1.10× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,036.5 | 6,625.0 | 1.10× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 470.8 | 516.7 | 1.10× slower |
| divide: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, float64 | 77,106.7 | 84,580.0 | 1.10× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,825.0 | 14,058.4 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,222.0 | 18,819.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,541.7 | 19,166.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,263.7 | 18,861.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,333.3 | 18,903.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,180.7 | 18,736.3 | 1.09× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 77,783.3 | 84,814.2 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,347.0 | 18,875.0 | 1.09× slower |
| divide: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, float64 | 77,541.7 | 83,918.3 | 1.08× slower |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 77,660.0 | 83,808.3 | 1.08× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,639.0 | 43,777.7 | 1.08× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,319.7 | 43,430.7 | 1.08× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,316.8 | 22,958.4 | 1.08× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,389.0 | 43,444.7 | 1.08× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,956.4 | 6,404.7 | 1.08× slower |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 79,991.7 | 85,981.7 | 1.07× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 40,736.3 | 43,777.7 | 1.07× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 79,878.3 | 85,802.5 | 1.07× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,514.0 | 43,472.0 | 1.07× slower |
| 2D repeat, axis 1 **NumPy wins** | 8 × 12, reversed bool, variable counts | 780.4 | 837.2 | 1.07× slower |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 104,944.3 | 112,555.6 | 1.07× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 40,847.3 | 43,791.7 | 1.07× slower |
| stack: rank 3, bool, inner step, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,583.4 | 43,486.0 | 1.07× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,583.4 | 43,444.7 | 1.07× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,141.6 | 24,766.8 | 1.07× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,583.3 | 43,430.7 | 1.07× slower |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 107,222.0 | 114,722.3 | 1.07× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 80,172.5 | 85,775.0 | 1.07× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,150.0 | 24,758.2 | 1.07× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,683.4 | 13,558.4 | 1.07× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 80,173.3 | 85,666.7 | 1.07× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,708.2 | 13,575.0 | 1.07× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 4,583.5 | 1.07× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,716.6 | 23,108.4 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 16,958.3 | 18,013.6 | 1.06× slower |
| in-place power **NumPy wins** | 1,024 elements | 667.1 | 707.9 | 1.06× slower |
| divide: rank 1, same shape, allocate **NumPy wins** | 300,000, float64 | 77,754.2 | 82,516.7 | 1.06× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 52,858.2 | 55,925.0 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,027.6 | 18,014.0 | 1.06× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 53,916.6 | 57,016.8 | 1.06× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 82,605.8 | 87,101.7 | 1.05× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 82,717.5 | 87,112.5 | 1.05× slower |
| linalg.det **NumPy wins** | 32 × 32 | 4,800.1 | 5,050.7 | 1.05× slower |
| determinant **NumPy wins** | 32 × 32 | 4,806.2 | 5,050.7 | 1.05× slower |
| stack: rank 3, float64, contiguous, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 16,736.0 | 17,569.7 | 1.05× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,866.8 | 13,500.0 | 1.05× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,883.2 | 13,500.0 | 1.05× slower |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,281.2 | 6,572.9 | 1.05× slower |
| Column-major output: divide **NumPy wins** | 15 × 9, float64, transposed | 364.6 | 380.1 | 1.04× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,225.0 | 23,141.6 | 1.04× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,216.8 | 23,125.0 | 1.04× slower |
| divide: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 77,109.2 | 80,258.3 | 1.04× slower |
| dot **NumPy wins** | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,110.1 | 112,335.7 | 1.04× slower |
| inner **NumPy wins** | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,266.4 | 112,340.5 | 1.04× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 7,420.1 | 7,698.8 | 1.04× slower |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 104,888.7 | 108,778.0 | 1.04× slower |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 104,805.3 | 108,680.3 | 1.04× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,607.6 | 1,666.9 | 1.04× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 40,416.7 | 41,875.0 | 1.04× slower |
| 2D repeat, axis 0 **NumPy wins** | 48 × 64, count 2 | 1,359.4 | 1,406.4 | 1.03× slower |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,250.0 | 6,458.2 | 1.03× slower |
| Contour: bound column add **NumPy wins** | 1,000 × 2, float64 | 537.1 | 554.6 | 1.03× slower |
| isclose **NumPy wins** | 128 × 128, strided int64, broadcast column | 54,135.9 | 55,824.4 | 1.03× slower |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,714.2 | 8,975.8 | 1.03× slower |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,718.0 | 8,976.1 | 1.03× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,719.0 | 8,967.3 | 1.03× slower |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,270.8 | 6,442.7 | 1.03× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,739.0 | 8,978.3 | 1.03× slower |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,719.2 | 8,957.8 | 1.03× slower |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,731.7 | 8,967.9 | 1.03× slower |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,732.9 | 8,968.9 | 1.03× slower |
| Column-major output: square **NumPy wins** | 15 × 9, float64, transposed | 338.2 | 347.1 | 1.03× slower |
| divide: rank 1, same shape, in-place **NumPy wins** | 300,000, float64 | 84,501.7 | 86,669.2 | 1.03× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 448.8 | 460.2 | 1.03× slower |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,747.8 | 8,969.9 | 1.03× slower |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,948.6 | 6,094.6 | 1.02× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 449.2 | 459.8 | 1.02× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 441.0 | 451.0 | 1.02× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,622.5 | 1,659.1 | 1.02× slower |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 106,389.0 | 108,778.0 | 1.02× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,225.0 | 13,516.8 | 1.02× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 370.3 | 378.4 | 1.02× slower |
| Column-major output: subtract **NumPy wins** | 15 × 9, float64, transposed | 367.2 | 375.2 | 1.02× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,026.7 | 1,048.3 | 1.02× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,233.4 | 13,508.4 | 1.02× slower |
| Column-major output: multiply **NumPy wins** | 15 × 9, float64, transposed | 366.7 | 374.3 | 1.02× slower |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,805.6 | 11,017.6 | 1.02× slower |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 108,638.7 | 110,764.0 | 1.02× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 441.5 | 449.6 | 1.02× slower |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,958.2 | 6,065.7 | 1.02× slower |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,375.0 | 6,489.6 | 1.02× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,968.6 | 6,073.5 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,190.6 | 7,315.6 | 1.02× slower |
| Column-major output: add **NumPy wins** | 15 × 9, float64, transposed | 368.7 | 375.1 | 1.02× slower |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 106,875.0 | 108,680.7 | 1.02× slower |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 106,944.4 | 108,708.3 | 1.02× slower |
| Column-major output: add **NumPy wins** | 15 × 9, int64, transposed | 363.9 | 369.7 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 7,676.2 | 7,797.5 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 7,676.0 | 7,796.0 | 1.02× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,231.7 | 1,250.0 | 1.01× slower |
| dot **NumPy wins** | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,860.9 | 14,063.5 | 1.01× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 340.9 | 345.1 | 1.01× slower |
| Strided predicates: signbit **NumPy wins** | 16 × 8, float64, transposed, column-major output | 248.5 | 251.4 | 1.01× slower |
| Column-major output: bitwise or **NumPy wins** | 15 × 9, int64, transposed | 366.0 | 369.9 | 1.01× slower |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 6,022.4 | 6,085.7 | 1.01× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,037.5 | 1,047.5 | 1.01× slower |
| Column-major output: bitwise and **NumPy wins** | 15 × 9, int64, transposed | 366.2 | 369.5 | 1.01× slower |
| inner **NumPy wins** | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,009.3 | 14,128.9 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,267.9 | 7,327.3 | 1.01× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 18,658.4 | 18,808.4 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,238.1 | 7,291.7 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 59.0 | 1.01× slower |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 | 6,270.7 | 6,312.5 | 1.01× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,208.5 | 13,291.5 | 1.01× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,025.8 | 1,031.7 | 1.01× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 19,066.6 | 19,166.8 | 1.01× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 15,616.8 | 15,691.6 | 1.00× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 7,184.6 | 7,214.3 | 1.00× slower |
| Column-major output: bitwise xor **NumPy wins** | 15 × 9, int64, transposed | 368.0 | 369.5 | 1.00× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,946.3 | 5,968.6 | 1.00× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 15,633.4 | 15,691.6 | 1.00× slower |
| asarray **NumPy wins** | 3 elements | 58.8 | 59.0 | 1.00× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,305.3 | 40,430.7 | 1.00× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 208.6 | 209.2 | 1.00× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.9 | 59.0 | 1.00× slower |
| Column-major output: logical or **NumPy wins** | 15 × 9, float64, transposed | 387.2 | 387.5 | 1.00× slower |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 131,073.9 | 131,167.9 | 1.00× slower |
| Slice assignment **NumPy wins** | 4 × 4 × 8, int64 to float64, reversed middle axis | 322.0 | 322.2 | 1.00× slower |
| bitwise and: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 8,669.2 | 8,673.3 | 1.00× slower |
| Column-major output: bitwise or **NumPy wins** | 16 × 8, int64, transposed | 367.5 | 367.6 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 38.0 | 38.0 | 1.00× slower |
| Column-major output: subtract **NumPy wins** | 16 × 8, float64, transposed | 373.1 | 373.1 | 1.00× slower |
| Column-major output: add | 16 × 8, int64, transposed | 367.3 | 367.3 | same speed |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 7,333.4 | 7,333.3 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | 1.00× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 6,213.6 | 6,203.1 | 1.00× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 372.5 | 371.8 | 1.00× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 368.8 | 368.0 | 1.00× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 8,690.8 | 8,672.5 | 1.00× faster |
| Column-major output: add | 16 × 8, float64, transposed | 366.7 | 365.7 | 1.00× faster |
| asarray | 1,024 elements | 59.0 | 58.7 | 1.00× faster |
| arctan2 | 1,024 elements | 6,826.2 | 6,798.8 | 1.00× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 8,662.5 | 8,625.8 | 1.00× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 51,325.0 | 51,066.8 | 1.01× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 6,988.1 | 6,952.4 | 1.01× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 52,216.6 | 51,941.6 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.0 | 11,750.0 | 1.01× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 370.5 | 367.9 | 1.01× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 8,665.0 | 8,596.7 | 1.01× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 7,291.7 | 7,232.1 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,571.5 | 6,516.3 | 1.01× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 6,994.1 | 6,934.6 | 1.01× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 8,662.5 | 8,588.3 | 1.01× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,702.4 | 8,624.9 | 1.01× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 385.0 | 381.6 | 1.01× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 8,669.2 | 8,588.3 | 1.01× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 33,041.6 | 32,733.4 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 13,208.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,041.6 | 21,834.0 | 1.01× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 8,657.5 | 8,574.2 | 1.01× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 450.6 | 446.3 | 1.01× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 33,058.4 | 32,733.4 | 1.01× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 6,333.3 | 6,270.7 | 1.01× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 49,283.2 | 48,791.6 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 12,166.0 | 1.01× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,708.2 | 8,617.0 | 1.01× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 8,649.2 | 8,557.5 | 1.01× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 7,303.6 | 7,226.1 | 1.01× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 6,265.6 | 6,197.9 | 1.01× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,713.2 | 8,618.0 | 1.01× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,719.5 | 8,623.4 | 1.01× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,714.1 | 8,617.2 | 1.01× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 8,673.3 | 8,576.7 | 1.01× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,795.2 | 10,674.3 | 1.01× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 8,692.5 | 8,595.0 | 1.01× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 8,661.7 | 8,564.2 | 1.01× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,715.0 | 8,615.8 | 1.01× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 8,645.8 | 8,546.7 | 1.01× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,940.2 | 5,871.5 | 1.01× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,941.6 | 5,872.7 | 1.01× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 8,686.7 | 8,585.8 | 1.01× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,712.0 | 8,610.1 | 1.01× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 8,671.7 | 8,570.0 | 1.01× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 50,250.0 | 49,658.2 | 1.01× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 49,266.8 | 48,658.2 | 1.01× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,956.0 | 5,881.0 | 1.01× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,735.4 | 8,622.6 | 1.01× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 8,673.3 | 8,560.8 | 1.01× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 8,690.8 | 8,575.8 | 1.01× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,955.1 | 5,872.6 | 1.01× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 33,175.0 | 32,700.0 | 1.01× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 49,433.4 | 48,716.8 | 1.01× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 15,508.4 | 15,283.4 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,416.4 | 10,262.4 | 1.02× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 8,695.8 | 8,565.0 | 1.02× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 50,216.6 | 49,458.4 | 1.02× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 7,410.7 | 7,297.6 | 1.02× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 15,516.8 | 15,258.4 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 11,823.2 | 11,622.4 | 1.02× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 49,616.6 | 48,733.2 | 1.02× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 51,875.0 | 50,950.0 | 1.02× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 451.3 | 443.1 | 1.02× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 50,416.6 | 49,508.4 | 1.02× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 8,720.8 | 8,563.3 | 1.02× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 32,950.0 | 32,350.0 | 1.02× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 451.7 | 443.3 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,291.0 | 21,875.0 | 1.02× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 29,425.0 | 28,866.6 | 1.02× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 49,708.4 | 48,758.4 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,116.6 | 26,591.6 | 1.02× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,475.0 | 15,175.0 | 1.02× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,450.0 | 15,150.0 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,266.8 | 20,841.6 | 1.02× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 26,591.6 | 26,058.4 | 1.02× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 443.1 | 434.2 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,158.2 | 26,608.2 | 1.02× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 26,616.8 | 26,075.0 | 1.02× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 27,108.4 | 26,550.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,916.0 | 1.02× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,050.2 | 5,924.9 | 1.02× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 260.5 | 255.1 | 1.02× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 9,265.6 | 9,072.9 | 1.02× faster |
| fmin | 1,024 elements | 519.6 | 508.6 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,283.4 | 20,833.4 | 1.02× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 452.1 | 442.5 | 1.02× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 33,000.0 | 32,300.0 | 1.02× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 29,441.6 | 28,816.8 | 1.02× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,525.0 | 15,191.6 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 52,000.0 | 50,875.0 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,485.5 | 6,344.1 | 1.02× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,183.4 | 26,583.4 | 1.02× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 27,150.0 | 26,550.0 | 1.02× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,715.8 | 9,498.3 | 1.02× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,475.0 | 18,058.2 | 1.02× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,749.2 | 9,529.2 | 1.02× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,151.5 | 18,711.5 | 1.02× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,516.6 | 15,158.4 | 1.02× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,208.2 | 26,575.0 | 1.02× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,722.5 | 9,494.2 | 1.02× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 444.8 | 434.2 | 1.02× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,784.1 | 9,546.8 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,417.0 | 13,083.6 | 1.03× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 258.0 | 251.6 | 1.03× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 29,600.0 | 28,858.2 | 1.03× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,483.2 | 18,016.6 | 1.03× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 53,641.6 | 52,283.4 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,827.7 | 7,626.3 | 1.03× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 9,291.7 | 9,052.1 | 1.03× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 29,633.4 | 28,850.0 | 1.03× faster |
| integer power | 1,024 elements, int64 | 1,814.5 | 1,766.0 | 1.03× faster |
| integer pow | 1,024 elements, int64 | 1,815.0 | 1,765.9 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 13,208.0 | 1.03× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 33,175.0 | 32,258.4 | 1.03× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 53,783.4 | 52,291.8 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.0 | 12,354.5 | 1.03× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 26,816.8 | 26,066.8 | 1.03× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 27,341.6 | 26,575.0 | 1.03× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 33,233.2 | 32,291.8 | 1.03× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,475.0 | 20,858.4 | 1.03× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,239.6 | 8,973.9 | 1.03× faster |
| arcsinh | 1,024 elements | 7,282.9 | 7,072.3 | 1.03× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 26,833.2 | 26,050.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,104.5 | 11,750.0 | 1.03× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 52,625.0 | 51,083.4 | 1.03× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,684.4 | 9,396.9 | 1.03× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 258.9 | 251.1 | 1.03× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,437.5 | 9,156.2 | 1.03× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,491.8 | 20,841.6 | 1.03× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 451.7 | 437.9 | 1.03× faster |
| fmin.different | 1,024 elements | 501.7 | 486.4 | 1.03× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 376.9 | 365.3 | 1.03× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 27,350.0 | 26,508.4 | 1.03× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 443.1 | 429.4 | 1.03× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,041.7 | 43,639.0 | 1.03× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 451.3 | 437.1 | 1.03× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,800.0 | 9,490.8 | 1.03× faster |
| squared length | 16,384 values, stepped bool | 5,448.5 | 5,276.1 | 1.03× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 5,250.0 | 5,083.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 8,834.0 | 1.03× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,463.5 | 9,161.5 | 1.03× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 375.2 | 363.2 | 1.03× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 46,444.4 | 44,958.3 | 1.03× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 374.5 | 362.4 | 1.03× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 373.6 | 361.6 | 1.03× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,302.0 | 9,000.0 | 1.03× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,448.0 | 9,140.6 | 1.03× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 30,125.0 | 29,133.4 | 1.03× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,683.2 | 15,166.8 | 1.03× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 82,849.2 | 80,115.8 | 1.03× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,794.2 | 9,469.2 | 1.03× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 30,116.6 | 29,108.4 | 1.03× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,683.4 | 15,158.2 | 1.03× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 16,166.7 | 15,625.0 | 1.03× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.4 | 1,765.6 | 1.04× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,296.9 | 8,979.1 | 1.04× faster |
| arcsin | 1,024 elements | 4,530.4 | 4,375.0 | 1.04× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 375.9 | 363.0 | 1.04× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,675.0 | 18,025.0 | 1.04× faster |
| Column-major output: less | 16 × 8, float64, transposed | 374.9 | 361.8 | 1.04× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 45,472.0 | 43,847.3 | 1.04× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 377.4 | 363.9 | 1.04× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 375.5 | 362.0 | 1.04× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 9,860.8 | 9,504.2 | 1.04× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 378.1 | 364.4 | 1.04× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 5,322.4 | 5,127.1 | 1.04× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,897.5 | 9,534.2 | 1.04× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,890.0 | 9,520.8 | 1.04× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 47,611.0 | 45,833.3 | 1.04× faster |
| minimum | 35,937 × 1, float64 | 9,671.8 | 9,303.8 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 9,457.9 | 1.04× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 376.7 | 362.3 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,374.9 | 9,979.0 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,354.5 | 9,958.1 | 1.04× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 442.9 | 425.8 | 1.04× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 30,316.6 | 29,141.8 | 1.04× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 9,885.0 | 9,500.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 9,249.9 | 1.04× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 33,600.0 | 32,283.4 | 1.04× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 378.4 | 363.3 | 1.04× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 452.7 | 434.6 | 1.04× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 53,241.8 | 51,108.4 | 1.04× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 453.7 | 435.4 | 1.04× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 30,325.0 | 29,091.6 | 1.04× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 46,000.0 | 44,069.3 | 1.04× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 45,930.3 | 44,000.0 | 1.04× faster |
| Column-major output: less | 15 × 9, float64, transposed | 379.2 | 363.0 | 1.04× faster |
| log1p | 1,024 elements | 4,596.1 | 4,400.1 | 1.04× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,197.9 | 8,802.1 | 1.04× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 45,958.3 | 43,972.4 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,625.0 | 9,208.0 | 1.05× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 46,027.7 | 44,028.0 | 1.05× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 47,222.3 | 45,139.0 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,374.9 | 8,958.5 | 1.05× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 6,992.5 | 6,681.8 | 1.05× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 8,019.8 | 7,650.4 | 1.05× faster |
| arccos | 1,024 elements | 4,172.6 | 3,979.8 | 1.05× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,666.7 | 45,388.7 | 1.05× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,819.7 | 43,625.0 | 1.05× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,674.1 | 5,399.0 | 1.05× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,022.7 | 6,681.8 | 1.05× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 27,941.8 | 26,583.2 | 1.05× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 27,950.0 | 26,583.4 | 1.05× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 46,805.3 | 44,500.0 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,416.0 | 7,999.9 | 1.05× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 338.9 | 322.1 | 1.05× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,208.3 | 44,861.3 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 7,791.9 | 1.05× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 46,194.3 | 43,847.3 | 1.05× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 28,000.0 | 26,575.0 | 1.05× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,789.7 | 2,646.8 | 1.05× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 28,033.2 | 26,566.6 | 1.06× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,011.4 | 6,640.2 | 1.06× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,166.7 | 43,722.0 | 1.06× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 22,025.0 | 20,858.4 | 1.06× faster |
| Array method: reshape | 1,024 elements | 144.3 | 136.6 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,666.5 | 7,250.0 | 1.06× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,620.8 | 6,257.3 | 1.06× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 404.3 | 381.9 | 1.06× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 22,058.2 | 20,833.4 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,374.9 | 8,834.1 | 1.06× faster |
| ravel multi index | 3 elements | 626.8 | 590.2 | 1.06× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 22,150.0 | 20,850.0 | 1.06× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 22,166.6 | 20,858.4 | 1.06× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 2,799.6 | 2,633.0 | 1.06× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,133.4 | 17,983.4 | 1.06× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 19,183.4 | 18,008.4 | 1.07× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 433.3 | 406.7 | 1.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.5 | 8,833.0 | 1.07× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 19,216.6 | 18,008.4 | 1.07× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 3,930.7 | 3,680.7 | 1.07× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 9,351.7 | 8,745.8 | 1.07× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 16,333.4 | 15,258.4 | 1.07× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 763.3 | 712.9 | 1.07× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 16,350.0 | 15,266.8 | 1.07× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 10,210.0 | 9,529.2 | 1.07× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 340.9 | 318.0 | 1.07× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 10,206.7 | 9,519.2 | 1.07× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,612.3 | 3,368.5 | 1.07× faster |
| Contour: column slice add | 1,000 × 2, float64 | 770.2 | 717.9 | 1.07× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 928.3 | 864.4 | 1.07× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,223.9 | 8,578.1 | 1.08× faster |
| tan | 1,024 elements | 3,561.1 | 3,310.7 | 1.08× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,681.0 | 1,561.9 | 1.08× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 5,048.3 | 4,690.1 | 1.08× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,375.0 | 17,991.6 | 1.08× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,016.6 | 17,658.2 | 1.08× faster |
| arctan | 1,024 elements | 3,997.0 | 3,710.1 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 204.7 | 189.9 | 1.08× faster |
| sinh | 1,024 elements | 3,510.9 | 3,254.7 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,395.5 | 6,854.5 | 1.08× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 51,588.1 | 47,813.1 | 1.08× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,561.4 | 2,373.9 | 1.08× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 10,233.3 | 9,481.7 | 1.08× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 10,240.0 | 9,484.2 | 1.08× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 10,234.2 | 9,478.3 | 1.08× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,703.3 | 47,799.4 | 1.08× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 10,246.7 | 9,465.8 | 1.08× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 17,291.7 | 15,972.3 | 1.08× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,433.4 | 4,091.9 | 1.08× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,608.9 | 4,253.3 | 1.08× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,805.2 | 6,278.8 | 1.08× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,842.3 | 3,543.9 | 1.08× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,567.5 | 4,212.1 | 1.08× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,010.3 | 8,306.5 | 1.08× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,566.4 | 2,365.1 | 1.09× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,965.9 | 6,416.6 | 1.09× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,098.5 | 6,537.8 | 1.09× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,121.3 | 6,556.8 | 1.09× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 9,495.8 | 8,737.5 | 1.09× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 9,310.8 | 8,566.7 | 1.09× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,011.4 | 6,450.7 | 1.09× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,026.5 | 6,450.7 | 1.09× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 10,355.8 | 9,505.0 | 1.09× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 10,356.7 | 9,504.2 | 1.09× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,988.6 | 6,409.1 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,563.3 | 4,183.3 | 1.09× faster |
| Arguments: interp boundaries | 512 elements | 1,825.0 | 1,673.0 | 1.09× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 433.3 | 397.1 | 1.09× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,353.3 | 9,486.7 | 1.09× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 10,347.5 | 9,477.5 | 1.09× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 333.6 | 305.0 | 1.09× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 10,395.8 | 9,502.5 | 1.09× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,381.7 | 9,485.8 | 1.09× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 335.4 | 306.5 | 1.09× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 10,371.7 | 9,474.2 | 1.09× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 419.9 | 383.5 | 1.09× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 425.6 | 388.7 | 1.09× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,399.2 | 9,497.5 | 1.09× faster |
| searchsorted | 1,024 elements | 7,968.2 | 7,277.0 | 1.09× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 433.1 | 395.4 | 1.10× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 10,423.3 | 9,510.0 | 1.10× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 10,408.3 | 9,493.3 | 1.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,646.1 | 8,792.0 | 1.10× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 10,400.0 | 9,476.7 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 833.1 | 1.10× faster |
| log10 | 1,024 elements | 3,587.4 | 3,255.0 | 1.10× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,681.9 | 2,432.7 | 1.10× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,250.2 | 136,863.9 | 1.11× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,353.1 | 136,911.6 | 1.11× faster |
| Array method: tolist | 3 elements | 110.3 | 99.8 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,885.4 | 10,733.7 | 1.11× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 16,958.3 | 15,305.7 | 1.11× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 690.5 | 622.7 | 1.11× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 336.1 | 302.9 | 1.11× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 338.2 | 304.8 | 1.11× faster |
| log2 | 1,024 elements | 3,316.0 | 2,985.8 | 1.11× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,749.2 | 9,670.8 | 1.11× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,139.8 | 8,214.4 | 1.11× faster |
| log | 1,024 elements | 3,233.3 | 2,903.0 | 1.11× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 3,645.9 | 3,271.8 | 1.11× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 419.0 | 375.3 | 1.12× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,613.2 | 135,809.3 | 1.12× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 9,616.7 | 8,604.2 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,625.0 | 9,500.0 | 1.12× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,942.5 | 135,788.3 | 1.12× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 335.1 | 299.3 | 1.12× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 9,815.8 | 8,758.3 | 1.12× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 6,928.1 | 6,178.0 | 1.12× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 341.6 | 304.5 | 1.12× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,608.7 | 3,215.2 | 1.12× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 9,655.8 | 8,601.7 | 1.12× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 424.6 | 378.2 | 1.12× faster |
| expm1 | 1,024 elements | 3,246.6 | 2,891.7 | 1.12× faster |
| exp | 1,024 elements | 2,764.2 | 2,460.6 | 1.12× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,180.2 | 13,511.9 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,454.3 | 59,106.9 | 1.12× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 9,670.0 | 8,592.5 | 1.13× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,761.9 | 2,450.4 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,601.7 | 46,653.4 | 1.13× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,833.2 | 13,150.0 | 1.13× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,833.4 | 13,150.0 | 1.13× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 303,723.7 | 269,036.4 | 1.13× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,752.0 | 2,436.5 | 1.13× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 303,714.2 | 268,896.1 | 1.13× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 9,719.2 | 8,594.2 | 1.13× faster |
| Contour: minimum identical | 10,000 elements | 1,956.2 | 1,729.2 | 1.13× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 303,719.0 | 268,456.5 | 1.13× faster |
| Contour: minimum identical | 16,384 elements | 3,319.5 | 2,934.0 | 1.13× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 303,456.6 | 268,131.1 | 1.13× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,066.7 | 942.0 | 1.13× faster |
| sin | 1,024 elements | 2,772.2 | 2,444.8 | 1.13× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 344.3 | 302.8 | 1.14× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 781,491.8 | 687,183.4 | 1.14× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 6,625.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 59,354.2 | 52,133.8 | 1.14× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 16,833.3 | 14,764.0 | 1.14× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 656,800.0 | 575,683.2 | 1.14× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 49,903.0 | 43,736.3 | 1.14× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,609.4 | 9,296.9 | 1.14× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,843.3 | 3,364.1 | 1.14× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,079.0 | 944.4 | 1.14× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 49,930.3 | 43,694.7 | 1.14× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 347.6 | 303.8 | 1.14× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 10,140.6 | 8,859.4 | 1.14× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 777,250.0 | 678,816.6 | 1.15× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,894.0 | 6,011.4 | 1.15× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 15,482.7 | 13,499.0 | 1.15× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 15,008.4 | 13,083.4 | 1.15× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 15,050.0 | 13,116.8 | 1.15× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 10,890.6 | 9,489.6 | 1.15× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,633.8 | 3,159.4 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 7,787.9 | 6,750.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,227.7 | 1,063.7 | 1.15× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 10,744.9 | 9,307.2 | 1.15× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,253.3 | 1,085.0 | 1.16× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,145.9 | 8,781.3 | 1.16× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 292.9 | 253.3 | 1.16× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 291.1 | 251.7 | 1.16× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,253.3 | 1,083.3 | 1.16× faster |
| cos | 1,024 elements | 2,849.3 | 2,462.4 | 1.16× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 7,780.3 | 6,723.5 | 1.16× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,262.5 | 1,090.8 | 1.16× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 17,152.7 | 14,819.7 | 1.16× faster |
| isclose | 128 × 128, strided float64, broadcast column | 52,069.0 | 44,974.5 | 1.16× faster |
| sin out **Below 2.0×** | 512 elements | 1,737.5 | 1,500.0 | 1.16× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 7,822.0 | 6,742.4 | 1.16× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 7,943.2 | 6,844.7 | 1.16× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,405.0 | 130,455.5 | 1.16× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 661,491.6 | 569,516.8 | 1.16× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 10,390.6 | 8,937.5 | 1.16× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,355.8 | 130,173.5 | 1.16× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,741.6 | 15,250.0 | 1.16× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,076.3 | 924.9 | 1.16× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 800,166.8 | 687,241.6 | 1.16× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 437.5 | 375.6 | 1.16× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,064.3 | 913.5 | 1.16× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,783.4 | 15,258.2 | 1.17× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,072.4 | 919.8 | 1.17× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 18,266.6 | 15,658.2 | 1.17× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 7,822.0 | 6,704.5 | 1.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.9 | 500.0 | 1.17× faster |
| hypot | 1,024 elements | 2,276.5 | 1,949.2 | 1.17× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 500.0 | 1.17× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 18,300.0 | 15,666.6 | 1.17× faster |
| Contour: isfinite all | 16,384 elements | 2,739.6 | 2,343.8 | 1.17× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 436.9 | 373.7 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,959.2 | 38,454.8 | 1.17× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 435.9 | 372.7 | 1.17× faster |
| allclose | 128 × 128, strided float64, broadcast column | 52,932.3 | 45,243.4 | 1.17× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 438.1 | 374.4 | 1.17× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,080.8 | 923.4 | 1.17× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,791.6 | 15,191.6 | 1.17× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,851.7 | 2,434.6 | 1.17× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,255.1 | 8,755.1 | 1.17× faster |
| Array method: transpose | 1,024 elements | 153.7 | 131.3 | 1.17× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,673.9 | 129,461.1 | 1.17× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,432.3 | 8,901.1 | 1.17× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,800.0 | 15,183.2 | 1.17× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 10,541.6 | 8,984.4 | 1.17× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,580.2 | 4,754.2 | 1.17× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 345.9 | 294.6 | 1.17× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 10,252.5 | 8,729.2 | 1.17× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 661,741.8 | 563,216.6 | 1.17× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 436.9 | 371.8 | 1.18× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 354.8 | 301.8 | 1.18× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 147,861.7 | 125,683.3 | 1.18× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,375.0 | 8,817.6 | 1.18× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 666,266.6 | 565,975.0 | 1.18× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,795.6 | 3,224.2 | 1.18× faster |
| Arguments: tobytes order | 512 × 3, float64 | 879.2 | 745.8 | 1.18× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 437.5 | 371.1 | 1.18× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,687.5 | 9,052.1 | 1.18× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 7,981.0 | 6,753.8 | 1.18× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 3,272.5 | 2,768.1 | 1.18× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,127.1 | 127,779.4 | 1.18× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 152,210.7 | 128,678.2 | 1.18× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,009.1 | 127,634.5 | 1.18× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,060.9 | 127,625.8 | 1.18× faster |
| Arguments: tobytes order | 8 × 3, float64 | 247.1 | 208.6 | 1.18× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,138.9 | 127,624.0 | 1.18× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 17,983.4 | 15,183.2 | 1.18× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,104.6 | 5,151.3 | 1.19× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,390.6 | 8,765.6 | 1.19× faster |
| arange | 1,024 elements | 425.8 | 358.9 | 1.19× faster |
| Column-major output: square | 99 × 331, float64, transposed | 6,057.5 | 5,105.0 | 1.19× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 10,713.5 | 9,026.0 | 1.19× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 4,207.9 | 1.19× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 18,016.6 | 15,150.0 | 1.19× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 53,069.7 | 44,583.3 | 1.19× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 10,500.0 | 8,817.7 | 1.19× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 645.5 | 542.0 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,075.0 | 15,150.0 | 1.19× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 793,741.6 | 664,650.0 | 1.19× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 16,441.8 | 13,758.4 | 1.20× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,100.0 | 15,125.0 | 1.20× faster |
| integer remainder | 1,024 elements, int64 | 1,839.5 | 1,535.7 | 1.20× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,346.7 | 126,316.6 | 1.20× faster |
| integer mod | 1,024 elements, int64 | 1,840.2 | 1,535.9 | 1.20× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,345.0 | 126,307.4 | 1.20× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 8,219.6 | 6,856.1 | 1.20× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 8,079.6 | 6,738.6 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 9,053.9 | 7,550.6 | 1.20× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 3,648.0 | 3,042.1 | 1.20× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 15,005.8 | 12,510.0 | 1.20× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,749.7 | 126,346.4 | 1.20× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,796.6 | 126,306.4 | 1.20× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,784.7 | 8,136.7 | 1.20× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,628.7 | 6,333.4 | 1.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,791.0 | 6,459.1 | 1.21× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 2,861.1 | 2,369.0 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 99.8 | 82.6 | 1.21× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,851.0 | 1,530.2 | 1.21× faster |
| fmax | 1,024 elements | 519.7 | 429.0 | 1.21× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 18,483.2 | 15,241.6 | 1.21× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 18,466.6 | 15,225.0 | 1.21× faster |
| Array method: transpose | 3 elements | 157.1 | 129.4 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,486.7 | 2,043.1 | 1.22× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,784.1 | 6,382.6 | 1.22× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 535,450.0 | 438,500.0 | 1.22× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 3,844.7 | 3,147.7 | 1.22× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 5,033.5 | 4,119.6 | 1.22× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,765.2 | 6,340.9 | 1.22× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 3,856.1 | 3,147.7 | 1.23× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,022.4 | 4,093.6 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,768.4 | 1,440.7 | 1.23× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,734.9 | 6,299.3 | 1.23× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 530,833.2 | 432,183.2 | 1.23× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,693.2 | 6,261.4 | 1.23× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,742.5 | 6,295.5 | 1.23× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,015.8 | 4,077.1 | 1.23× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 5,051.7 | 4,102.3 | 1.23× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 2,896.8 | 2,351.2 | 1.23× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,316.6 | 13,225.0 | 1.23× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 473.8 | 383.5 | 1.24× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 531,333.4 | 430,000.0 | 1.24× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 473.7 | 383.3 | 1.24× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 540,616.6 | 437,283.4 | 1.24× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 437.5 | 1.24× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,350.0 | 13,216.8 | 1.24× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 483.3 | 390.4 | 1.24× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 483.3 | 390.4 | 1.24× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,393.2 | 24,548.0 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 437.5 | 1.24× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,721.8 | 5,420.5 | 1.24× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,709.0 | 3,791.5 | 1.24× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 2,910.7 | 2,343.2 | 1.24× faster |
| Arguments: array copy | 8 × 3, float64 | 101.5 | 81.7 | 1.24× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,075.0 | 12,900.0 | 1.25× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 2,890.9 | 2,319.5 | 1.25× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,475.0 | 13,200.0 | 1.25× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,022.6 | 3,218.7 | 1.25× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,027.8 | 3,218.7 | 1.25× faster |
| Contour: minimum identical | 4,096 elements | 959.2 | 766.5 | 1.25× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 195.3 | 156.0 | 1.25× faster |
| Array method: reshape | 3 elements | 144.3 | 115.2 | 1.25× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 16,516.8 | 13,191.6 | 1.25× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,031.2 | 3,218.7 | 1.25× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 2,944.4 | 2,349.2 | 1.25× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 360.5 | 287.5 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,254.8 | 4,986.9 | 1.25× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,017.3 | 3,201.4 | 1.25× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 16,525.0 | 13,166.6 | 1.26× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 696.5 | 554.7 | 1.26× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,038.2 | 3,215.3 | 1.26× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,483.9 | 3,565.4 | 1.26× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 16,550.0 | 13,158.4 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 79,736.0 | 63,375.0 | 1.26× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 81,333.3 | 64,569.3 | 1.26× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 81,472.0 | 64,638.7 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 79,861.0 | 63,347.4 | 1.26× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,057.7 | 7,977.7 | 1.26× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,029.5 | 3,194.5 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 79,736.0 | 63,208.4 | 1.26× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,291.7 | 64,430.3 | 1.26× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,041.7 | 3,203.1 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,347.3 | 64,444.7 | 1.26× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,041.7 | 3,201.4 | 1.26× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,458.3 | 64,486.0 | 1.26× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 2,966.2 | 2,347.2 | 1.26× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 2,930.5 | 2,317.4 | 1.26× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 2,990.1 | 2,363.1 | 1.27× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 320.0 | 252.8 | 1.27× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 322.3 | 254.6 | 1.27× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 12,093.7 | 9,552.0 | 1.27× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 318.9 | 251.5 | 1.27× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,108.5 | 7,971.5 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 2,998.0 | 2,363.1 | 1.27× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 325.6 | 256.2 | 1.27× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,043.7 | 2,394.9 | 1.27× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 320.4 | 252.0 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 27,138.7 | 21,319.3 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 27,639.0 | 21,708.4 | 1.27× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 321.1 | 251.9 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 2,986.1 | 2,341.3 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 27,708.3 | 21,722.3 | 1.28× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 324.6 | 254.4 | 1.28× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,351.3 | 1,058.3 | 1.28× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 15,948.3 | 12,486.7 | 1.28× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 27,750.0 | 21,722.3 | 1.28× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 323.0 | 252.8 | 1.28× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 323.9 | 253.4 | 1.28× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 11,395.9 | 8,911.5 | 1.28× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 27,764.0 | 21,708.3 | 1.28× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 324.7 | 253.8 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 27,763.7 | 21,694.3 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 79,403.0 | 61,986.3 | 1.28× faster |
| Arguments: identity dtype | 512 × 512, int64 | 20,904.2 | 16,318.8 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 79,514.0 | 62,041.7 | 1.28× faster |
| squared length | 16,384 values, packed bool | 755.5 | 589.3 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 27,958.3 | 21,777.7 | 1.28× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 81,139.0 | 63,194.4 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 79,639.0 | 62,014.0 | 1.28× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 79,611.3 | 61,986.0 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,019.8 | 2,351.2 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 79,625.0 | 61,986.0 | 1.28× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 325.1 | 253.0 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 27,930.7 | 21,736.3 | 1.28× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 81,250.0 | 63,222.3 | 1.29× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 81,305.7 | 63,194.7 | 1.29× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,525.6 | 1,961.9 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 172.9 | 134.3 | 1.29× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 10,678.6 | 8,279.7 | 1.29× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 329.4 | 255.2 | 1.29× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 3,013.9 | 2,333.3 | 1.29× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 326.2 | 252.5 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 27,166.7 | 21,014.0 | 1.29× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 329.3 | 254.7 | 1.29× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.5 | 354.5 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 27,236.0 | 21,055.7 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 27,236.3 | 21,041.6 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 27,222.3 | 21,027.7 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 27,194.3 | 21,000.0 | 1.29× faster |
| Contour: isfinite all | 10,000 elements | 1,543.7 | 1,191.7 | 1.30× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,540.4 | 1,960.4 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 10,684.6 | 8,244.0 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,039.7 | 2,345.2 | 1.30× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 10,750.0 | 8,291.7 | 1.30× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 329.0 | 253.4 | 1.30× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 327.3 | 252.1 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.5 | 417.0 | 1.30× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 27,361.0 | 21,069.7 | 1.30× faster |
| count nonzero | 16,384 values, packed bool | 757.0 | 582.9 | 1.30× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,035.7 | 2,337.3 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 10,773.9 | 8,291.7 | 1.30× faster |
| in-place power | 3 elements | 270.5 | 208.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.6 | 101.1 | 1.30× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 1,395.0 | 1,072.5 | 1.30× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 16,284.4 | 12,518.3 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 10,708.3 | 8,226.1 | 1.30× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 16,310.4 | 12,522.2 | 1.30× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 10,761.9 | 8,261.9 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 27,361.0 | 21,000.0 | 1.30× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,083.3 | 2,365.1 | 1.30× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 363,825.1 | 278,931.6 | 1.30× faster |
| Arguments: ravel multi index modes | 8 elements | 632.2 | 484.4 | 1.31× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 27,527.7 | 21,069.3 | 1.31× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 10,904.7 | 8,339.3 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 10,714.3 | 8,190.6 | 1.31× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 41,625.0 | 31,805.3 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 10,797.7 | 8,250.0 | 1.31× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 10,791.6 | 8,244.2 | 1.31× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 10,887.0 | 8,309.4 | 1.31× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 10,767.9 | 8,202.4 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 10,791.7 | 8,220.3 | 1.31× faster |
| pow | 3 elements | 272.9 | 207.8 | 1.31× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,146.8 | 3,155.3 | 1.31× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,145.8 | 3,153.8 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 10,821.4 | 8,226.1 | 1.32× faster |
| power | 3 elements | 272.9 | 207.4 | 1.32× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,286.7 | 7,051.9 | 1.32× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 822.0 | 622.4 | 1.32× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,018.9 | 6,825.7 | 1.32× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,867.5 | 6,700.7 | 1.32× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 10,910.7 | 8,244.2 | 1.32× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 563,791.6 | 425,783.4 | 1.32× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 563,483.2 | 425,333.4 | 1.32× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 10,922.7 | 8,238.1 | 1.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 366,420.5 | 276,323.0 | 1.33× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 363,982.8 | 274,416.9 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 324.9 | 244.8 | 1.33× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,371.2 | 6,295.5 | 1.33× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 381.5 | 286.8 | 1.33× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,237.5 | 929.2 | 1.33× faster |
| Contour: add row in-place | 31 × 3, float64 | 629.4 | 472.1 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,397.7 | 6,287.9 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 365,840.5 | 273,834.8 | 1.34× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 317,558.2 | 237,391.6 | 1.34× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 185.9 | 138.7 | 1.34× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,568.6 | 4,149.4 | 1.34× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 5,932.1 | 4,417.4 | 1.34× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,031.2 | 3,000.0 | 1.34× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 356.9 | 265.4 | 1.34× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,693.1 | 7,944.6 | 1.35× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,690.2 | 7,937.7 | 1.35× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,020.8 | 2,984.4 | 1.35× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 186.2 | 138.0 | 1.35× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,059,925.0 | 3,007,775.0 | 1.35× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 331.4 | 245.1 | 1.35× faster |
| Contour: add row in-place | 32 × 3, float64 | 638.1 | 471.5 | 1.35× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 22,452.1 | 16,570.8 | 1.35× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 332.7 | 245.5 | 1.36× faster |
| Contour: add row in-place | 36 × 2, float64 | 628.5 | 463.7 | 1.36× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 400.4 | 295.2 | 1.36× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 394.2 | 290.4 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 108.3 | 79.8 | 1.36× faster |
| Array method: ravel | 3 elements | 97.2 | 71.5 | 1.36× faster |
| Array method: ravel | 1,024 elements | 97.2 | 71.5 | 1.36× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 394.2 | 290.2 | 1.36× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 401.9 | 295.8 | 1.36× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 401.5 | 295.4 | 1.36× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 401.5 | 295.0 | 1.36× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 394.8 | 290.0 | 1.36× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 402.5 | 295.6 | 1.36× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 394.6 | 289.8 | 1.36× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 402.3 | 295.2 | 1.36× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 394.2 | 289.2 | 1.36× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 396.3 | 290.6 | 1.36× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 396.7 | 290.8 | 1.36× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 653,225.0 | 478,933.2 | 1.36× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 10,186.4 | 7,467.5 | 1.36× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 396.5 | 290.6 | 1.36× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 394.8 | 289.4 | 1.36× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 395.4 | 289.8 | 1.36× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,615.0 | 7,037.5 | 1.37× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 403.5 | 295.2 | 1.37× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 404.6 | 295.8 | 1.37× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 404.6 | 295.4 | 1.37× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 405.0 | 295.6 | 1.37× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,618.3 | 1,909.7 | 1.37× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 160,180.8 | 116,817.5 | 1.37× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 404.8 | 295.2 | 1.37× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 159,718.3 | 116,472.5 | 1.37× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,053,866.8 | 1,497,350.0 | 1.37× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 405.2 | 295.2 | 1.37× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,634.1 | 1,918.5 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,145.5 | 834.0 | 1.37× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 5,812.9 | 4,231.8 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.9 | 334.0 | 1.37× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 27,241.6 | 19,808.2 | 1.38× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 6,065.7 | 4,410.6 | 1.38× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 408.1 | 296.2 | 1.38× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,099.5 | 4,426.8 | 1.38× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 26,808.2 | 19,450.0 | 1.38× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 5,837.1 | 4,229.8 | 1.38× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,536.1 | 1,835.2 | 1.38× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 409.0 | 295.8 | 1.38× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,361.5 | 1,707.3 | 1.38× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 5,869.6 | 4,242.8 | 1.38× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,531.7 | 1,829.1 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,475.1 | 1,065.6 | 1.38× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 6,065.6 | 4,381.1 | 1.38× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 14,990.3 | 10,821.8 | 1.39× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,243.3 | 6,670.0 | 1.39× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 64,833.3 | 46,764.0 | 1.39× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 63,652.7 | 45,875.0 | 1.39× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 5,879.1 | 4,234.5 | 1.39× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 6,080.6 | 4,377.8 | 1.39× faster |
| Contour: add row in-place | 40 × 2, float64 | 645.4 | 464.6 | 1.39× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,982.3 | 7,904.5 | 1.39× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,093.4 | 4,383.1 | 1.39× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 515,726.7 | 370,849.6 | 1.39× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 65,013.6 | 46,750.0 | 1.39× faster |
| zeros | 1,024 elements | 240.2 | 172.7 | 1.39× faster |
| float64 | scalar 3 | 86.6 | 62.1 | 1.39× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 945.6 | 678.1 | 1.39× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,388.2 | 1,712.5 | 1.39× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 515,837.5 | 369,801.7 | 1.39× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 731.9 | 524.6 | 1.40× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,199.6 | 3,006.9 | 1.40× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 58,236.0 | 41,680.3 | 1.40× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 942.1 | 674.2 | 1.40× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 58,180.3 | 41,611.0 | 1.40× faster |
| arange: integer step | 576 elements | 409.6 | 292.9 | 1.40× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 58,333.4 | 41,708.4 | 1.40× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 83.4 | 1.40× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 62,125.0 | 44,416.6 | 1.40× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,392.8 | 1,710.5 | 1.40× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,230.9 | 3,024.3 | 1.40× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 515,840.6 | 368,697.6 | 1.40× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 61,833.3 | 44,166.7 | 1.40× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 516,238.0 | 368,737.0 | 1.40× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,239.6 | 3,027.7 | 1.40× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 58,333.4 | 41,653.0 | 1.40× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,392.6 | 1,707.2 | 1.40× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 66,889.2 | 47,705.8 | 1.40× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 411.2 | 293.1 | 1.40× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,196.2 | 2,989.6 | 1.40× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,343.6 | 957.1 | 1.40× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 62,180.3 | 44,291.7 | 1.40× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 10,944.7 | 7,794.5 | 1.40× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 4,203.1 | 2,993.0 | 1.40× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,404.8 | 1,712.4 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,539.1 | 1,806.5 | 1.41× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 361.4 | 257.1 | 1.41× faster |
| float64 | scalar 1,024 | 86.9 | 61.8 | 1.41× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 64,736.0 | 45,958.3 | 1.41× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,619.8 | 3,279.5 | 1.41× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 4,218.8 | 2,994.8 | 1.41× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 3,916.7 | 2,778.0 | 1.41× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 413.3 | 292.9 | 1.41× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 708.5 | 1.41× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 3,847.0 | 2,722.3 | 1.41× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,545.7 | 1,800.9 | 1.41× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 729.2 | 515.5 | 1.41× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 62,875.0 | 44,416.7 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,124.8 | 2,206.5 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,125.3 | 2,205.9 | 1.42× faster |
| Contour: add row in-place | 47 × 2, float64 | 673.7 | 475.4 | 1.42× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 203.1 | 143.2 | 1.42× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,223.3 | 862.5 | 1.42× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,630.2 | 3,260.4 | 1.42× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,136.2 | 4,320.2 | 1.42× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 10,989.6 | 7,735.4 | 1.42× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,565.7 | 3,916.7 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,051.6 | 2,851.2 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,037.7 | 2,841.2 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,709.0 | 3,312.5 | 1.42× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 422.9 | 297.5 | 1.42× faster |
| Column-major output: add | 99 × 331, int64, transposed | 8,818.3 | 6,195.0 | 1.42× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 424.0 | 297.7 | 1.42× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,835.5 | 6,204.2 | 1.42× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 8,815.8 | 6,187.3 | 1.42× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,831.4 | 6,196.0 | 1.43× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 8,847.0 | 6,202.5 | 1.43× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 362.5 | 254.1 | 1.43× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,855.0 | 6,203.5 | 1.43× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,122.9 | 4,289.2 | 1.43× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 8,872.8 | 6,211.3 | 1.43× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,835.7 | 6,180.7 | 1.43× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,024.4 | 7,008.8 | 1.43× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 8,831.7 | 6,173.2 | 1.43× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,303.8 | 3,007.0 | 1.43× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 293.8 | 205.2 | 1.43× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,221.7 | 853.3 | 1.43× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 205.1 | 143.2 | 1.43× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,863.2 | 6,189.3 | 1.43× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,270.8 | 2,979.2 | 1.43× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,883.0 | 6,189.1 | 1.44× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,844.0 | 6,160.4 | 1.44× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,901.1 | 6,895.9 | 1.44× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 736.1 | 512.5 | 1.44× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 960.8 | 668.5 | 1.44× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,291.7 | 2,986.1 | 1.44× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,836.1 | 6,145.9 | 1.44× faster |
| Column-major output: add | 99 × 331, float64, transposed | 8,876.1 | 6,172.0 | 1.44× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,121.0 | 2,865.0 | 1.44× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,235.0 | 858.3 | 1.44× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 4,864.5 | 3,380.2 | 1.44× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 8,921.3 | 6,193.3 | 1.44× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,295.1 | 2,977.5 | 1.44× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,340.3 | 3,008.7 | 1.44× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 205.7 | 142.6 | 1.44× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,765.6 | 3,302.1 | 1.44× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 960.0 | 664.6 | 1.44× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 4,755.3 | 3,291.7 | 1.44× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,309.0 | 2,982.6 | 1.44× faster |
| Contour: add row in-place | 48 × 2, float64 | 677.9 | 469.0 | 1.45× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 134,705.0 | 93,166.7 | 1.45× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,150.8 | 2,863.1 | 1.45× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,839.8 | 24,016.0 | 1.45× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 291.1 | 200.6 | 1.45× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 207.0 | 142.6 | 1.45× faster |
| rad2deg | 3 elements | 226.7 | 156.0 | 1.45× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 8,930.8 | 6,135.3 | 1.46× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 4,838.6 | 3,323.0 | 1.46× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 291.8 | 200.3 | 1.46× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,113.1 | 2,823.4 | 1.46× faster |
| Output reuse: logical or **Below 2.0×** | 15 × 9, float64, column-major input and output | 376.2 | 258.2 | 1.46× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,222.2 | 2,888.9 | 1.46× faster |
| arctan2 | 3 elements | 266.8 | 182.4 | 1.46× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 373.4 | 255.2 | 1.46× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,154.8 | 2,839.3 | 1.46× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 886.2 | 605.6 | 1.46× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 46,500.0 | 31,750.0 | 1.46× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 756.9 | 516.1 | 1.47× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 625.0 | 1.47× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,660.9 | 5,902.4 | 1.47× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 47,500.0 | 32,347.0 | 1.47× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,621.9 | 1,784.0 | 1.47× faster |
| random.seed | seed value | 1,521.7 | 1,034.1 | 1.47× faster |
| deg2rad | 3 elements | 228.6 | 155.1 | 1.47× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 971.0 | 658.5 | 1.47× faster |
| degrees | 3 elements | 230.3 | 156.1 | 1.48× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,242.0 | 2,873.0 | 1.48× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,625.4 | 1,777.5 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,834.0 | 1,917.0 | 1.48× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 4,776.0 | 3,229.3 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 1,999.9 | 1.48× faster |
| radians | 3 elements | 229.8 | 155.2 | 1.48× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 990.2 | 668.8 | 1.48× faster |
| divmod | 1,024 elements | 5,270.4 | 3,556.8 | 1.48× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,286.5 | 5,591.5 | 1.48× faster |
| Contour: minimum identical | 2,048 elements | 637.9 | 430.4 | 1.48× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 291.9 | 196.6 | 1.48× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 48,097.3 | 32,388.7 | 1.49× faster |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 7,901.7 | 5,311.2 | 1.49× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,327.9 | 5,594.6 | 1.49× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,268.9 | 6,893.9 | 1.49× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,496.2 | 7,026.6 | 1.49× faster |
| integer power | 3 elements, int64 | 255.7 | 171.1 | 1.49× faster |
| integer pow | 3 elements, int64 | 255.7 | 171.0 | 1.50× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,049.6 | 2,708.3 | 1.50× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,489.4 | 1,663.0 | 1.50× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,037.7 | 2,694.4 | 1.50× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,497.8 | 1,665.9 | 1.50× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,494.1 | 1,662.2 | 1.50× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,390.2 | 6,924.2 | 1.50× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 785.3 | 523.1 | 1.50× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,494.6 | 1,659.9 | 1.50× faster |
| sqrt | 1,024 elements | 595.6 | 396.3 | 1.50× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,621.2 | 7,064.4 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 368.2 | 244.8 | 1.50× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 631,747.1 | 419,709.3 | 1.51× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,886.9 | 6,564.0 | 1.51× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 630,218.7 | 418,259.6 | 1.51× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 1,385.6 | 918.1 | 1.51× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 771,525.0 | 511,191.8 | 1.51× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 632,601.0 | 419,007.9 | 1.51× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 769,575.0 | 508,791.6 | 1.51× faster |
| concatenate | 1,024 elements | 692.1 | 457.5 | 1.51× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,121.0 | 2,724.2 | 1.51× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 669.8 | 442.7 | 1.51× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 633,644.9 | 418,776.1 | 1.51× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,559,533.2 | 3,010,158.2 | 1.51× faster |
| concatenate | 3 elements | 387.9 | 255.9 | 1.52× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 5,005.2 | 3,296.9 | 1.52× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,537.5 | 1,012.5 | 1.52× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,143.8 | 3,386.7 | 1.52× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 292.0 | 192.0 | 1.52× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 9,462.1 | 6,215.9 | 1.52× faster |
| nvarray | 1,024 elements | 240.9 | 158.3 | 1.52× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,027.1 | 674.2 | 1.52× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,420.5 | 6,181.8 | 1.52× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,144.8 | 2,718.2 | 1.52× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,127.0 | 2,704.4 | 1.53× faster |
| Output reuse: matmul **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 936.7 | 613.7 | 1.53× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 391.3 | 256.2 | 1.53× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,439.4 | 6,178.1 | 1.53× faster |
| Array method: min | 1,024 elements | 466.4 | 305.0 | 1.53× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,212.3 | 2,753.9 | 1.53× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,480.6 | 6,195.4 | 1.53× faster |
| Array method: max | 1,024 elements | 466.4 | 304.7 | 1.53× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 9,549.2 | 6,234.8 | 1.53× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 795.7 | 519.5 | 1.53× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,528.6 | 5,564.8 | 1.53× faster |
| Arguments: unique equal nan | 512 elements | 7,462.5 | 4,866.6 | 1.53× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 5,036.5 | 3,283.0 | 1.53× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,030.2 | 670.6 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,154.8 | 2,704.3 | 1.54× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 10,109.8 | 6,579.5 | 1.54× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.1 | 541.9 | 1.54× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,543.9 | 5,557.3 | 1.54× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 10,222.3 | 6,644.6 | 1.54× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 111,537.5 | 72,471.7 | 1.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,379.5 | 896.2 | 1.54× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 270.1 | 175.3 | 1.54× faster |
| Contour: same column | 10,000 × 2, float64 | 154.2 | 100.0 | 1.54× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 131,518.3 | 85,265.0 | 1.54× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,353.0 | 1,525.4 | 1.54× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 431.0 | 279.4 | 1.54× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 55,014.0 | 35,653.0 | 1.54× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 397.8 | 257.8 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,216.3 | 2,732.1 | 1.54× faster |
| integer operator.power | 3 elements, int64 | 264.5 | 171.3 | 1.54× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 270.2 | 175.0 | 1.54× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,565.0 | 5,540.9 | 1.55× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 430.6 | 278.5 | 1.55× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 431.5 | 279.0 | 1.55× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,981.1 | 6,450.8 | 1.55× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 431.0 | 278.5 | 1.55× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 424.0 | 274.0 | 1.55× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 439,133.2 | 283,675.0 | 1.55× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,531.7 | 6,157.3 | 1.55× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 432.1 | 279.0 | 1.55× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 837.3 | 540.4 | 1.55× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 55,055.7 | 35,527.7 | 1.55× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 424.0 | 273.5 | 1.55× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 74,071.5 | 47,707.9 | 1.55× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 433.1 | 279.0 | 1.55× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 442.7 | 285.0 | 1.55× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 432.1 | 278.1 | 1.55× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 427.1 | 274.8 | 1.55× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 451.0 | 290.2 | 1.55× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 433.5 | 278.8 | 1.56× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 427.1 | 274.6 | 1.56× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,618.0 | 5,538.2 | 1.56× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 425.4 | 273.3 | 1.56× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 435.8 | 280.0 | 1.56× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 443.7 | 285.0 | 1.56× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 443.1 | 284.6 | 1.56× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 426.7 | 274.0 | 1.56× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 1,466.6 | 941.6 | 1.56× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 425.4 | 273.1 | 1.56× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,568.5 | 6,140.2 | 1.56× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 719,808.2 | 461,858.2 | 1.56× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 443.5 | 284.6 | 1.56× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 442.3 | 283.8 | 1.56× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 451.5 | 289.6 | 1.56× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 426.5 | 273.5 | 1.56× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 427.5 | 274.2 | 1.56× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,571.8 | 6,137.8 | 1.56× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 452.9 | 290.4 | 1.56× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 443.5 | 284.4 | 1.56× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 279.0 | 178.9 | 1.56× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 442.9 | 284.0 | 1.56× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 427.7 | 274.2 | 1.56× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 451.7 | 289.4 | 1.56× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 5,092.0 | 3,262.2 | 1.56× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 435.8 | 279.2 | 1.56× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 10,102.3 | 6,469.7 | 1.56× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,592.1 | 6,142.2 | 1.56× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 284.9 | 182.4 | 1.56× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 443.5 | 284.0 | 1.56× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 435.4 | 278.7 | 1.56× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 452.1 | 289.4 | 1.56× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 436.5 | 279.4 | 1.56× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 452.7 | 289.6 | 1.56× faster |
| prod | 1,024 elements | 2,126.0 | 1,359.6 | 1.56× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 288.3 | 184.4 | 1.56× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,139.2 | 7,760.8 | 1.56× faster |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,548.5 | 7,383.0 | 1.56× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 438.3 | 280.2 | 1.56× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,562.5 | 6,750.0 | 1.56× faster |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,538.6 | 7,373.0 | 1.56× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 444.8 | 284.2 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,373.7 | 877.6 | 1.57× faster |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,543.9 | 7,374.1 | 1.57× faster |
| dot | 1,024 elements | 506.5 | 323.5 | 1.57× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 54,472.4 | 34,791.7 | 1.57× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,708.0 | 3,645.5 | 1.57× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,571.6 | 1,641.8 | 1.57× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 446.5 | 284.8 | 1.57× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 454.2 | 289.6 | 1.57× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 55,444.7 | 35,333.3 | 1.57× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,122.1 | 715.0 | 1.57× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 438.8 | 279.4 | 1.57× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 454.8 | 289.6 | 1.57× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,578.1 | 6,734.4 | 1.57× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 456.0 | 290.2 | 1.57× faster |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,554.9 | 7,352.3 | 1.57× faster |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,560.2 | 7,355.0 | 1.57× faster |
| Output reuse: logical xor **Below 2.0×** | 15 × 9, float64, column-major input and output | 410.8 | 261.4 | 1.57× faster |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,564.6 | 7,353.8 | 1.57× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,665.0 | 6,145.0 | 1.57× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 5,001.6 | 3,179.9 | 1.57× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 446.7 | 284.0 | 1.57× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 446.7 | 284.0 | 1.57× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 447.3 | 284.2 | 1.57× faster |
| square | 1,024 elements | 413.9 | 262.9 | 1.57× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 455.8 | 289.6 | 1.57× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 447.1 | 284.0 | 1.57× faster |
| Arguments: empty dtype | 8 × 3, int64 | 190.4 | 120.8 | 1.58× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 820.9 | 520.8 | 1.58× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,121.2 | 6,420.5 | 1.58× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 10,677.0 | 6,770.9 | 1.58× faster |
| vecdot | 1,024 elements | 647.7 | 410.3 | 1.58× faster |
| variable-count repeat | 8 elements, float64, contiguous | 791.5 | 500.0 | 1.58× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| where(condition): 2d | 8 × 2 | 429.2 | 270.9 | 1.58× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 292.3 | 184.4 | 1.59× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 857.5 | 540.6 | 1.59× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 461.7 | 290.8 | 1.59× faster |
| Contour: same column | 40 × 2, float64 | 145.6 | 91.7 | 1.59× faster |
| Contour: same column | 1,000 × 2, float64 | 145.6 | 91.7 | 1.59× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,168.7 | 24,017.5 | 1.59× faster |
| in-place true divide | 1,024 elements | 729.5 | 458.0 | 1.59× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,866.5 | 5,566.0 | 1.59× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 463.1 | 290.4 | 1.59× faster |
| arange: integer step float dtype | 10,000 elements | 3,482.3 | 2,181.0 | 1.60× faster |
| sqrt out **Below 2.0×** | 512 elements | 412.5 | 258.3 | 1.60× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 199.8 | 125.1 | 1.60× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 381.7 | 238.9 | 1.60× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 406.1 | 254.2 | 1.60× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 295.2 | 184.7 | 1.60× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,725.0 | 1,079.1 | 1.60× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 625.0 | 1.60× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,696.9 | 2,310.5 | 1.60× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,025.0 | 6,264.6 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,442.3 | 901.3 | 1.60× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 533.1 | 333.1 | 1.60× faster |
| column stack | 1,024 elements | 1,856.7 | 1,160.1 | 1.60× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 292.6 | 182.8 | 1.60× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,704.5 | 2,314.4 | 1.60× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 292.6 | 182.7 | 1.60× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 363.3 | 226.7 | 1.60× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 691.1 | 431.0 | 1.60× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 3,833.3 | 2,390.2 | 1.60× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 435,483.4 | 271,500.0 | 1.60× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 220.7 | 137.5 | 1.61× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 364.2 | 226.7 | 1.61× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 460.8 | 286.7 | 1.61× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 764.4 | 474.9 | 1.61× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,957.5 | 5,556.2 | 1.61× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 258.7 | 160.4 | 1.61× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 878,933.4 | 544,641.8 | 1.61× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 863.7 | 535.2 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 645.5 | 1.61× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 863.1 | 534.6 | 1.61× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,597.9 | 1,608.2 | 1.62× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 565.2 | 349.7 | 1.62× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,844.6 | 2,995.6 | 1.62× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 463.3 | 286.3 | 1.62× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 295.6 | 182.6 | 1.62× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 298.9 | 184.6 | 1.62× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 887.1 | 547.5 | 1.62× faster |
| arange: float stop | 10,000 elements | 3,488.3 | 2,149.6 | 1.62× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 1,523.5 | 936.7 | 1.63× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 3,844.6 | 2,363.6 | 1.63× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 19,423.0 | 11,937.1 | 1.63× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 335,104.9 | 205,895.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 1,791.5 | 1.63× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 381.7 | 234.4 | 1.63× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 711.7 | 437.0 | 1.63× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 457.9 | 281.0 | 1.63× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 888.1 | 545.0 | 1.63× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 123,224.2 | 75,589.2 | 1.63× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 270.4 | 165.7 | 1.63× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 599.4 | 367.2 | 1.63× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 458.5 | 280.8 | 1.63× faster |
| unravel index | 1,024 elements | 1,888.6 | 1,154.4 | 1.64× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 340.8 | 208.3 | 1.64× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,446.2 | 882.7 | 1.64× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 402.3 | 245.5 | 1.64× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 402.3 | 245.5 | 1.64× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 367.5 | 224.2 | 1.64× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 441,350.0 | 269,216.6 | 1.64× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,551.1 | 7,040.4 | 1.64× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,555.2 | 7,042.2 | 1.64× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,559.0 | 7,039.7 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,981.0 | 1,205.6 | 1.64× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 267.4 | 162.6 | 1.64× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 262.9 | 159.8 | 1.65× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 262.8 | 159.7 | 1.65× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,905.4 | 4,803.0 | 1.65× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 141,819.2 | 86,135.0 | 1.65× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,543.2 | 7,007.2 | 1.65× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,543.5 | 7,006.4 | 1.65× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,037.9 | 4,875.0 | 1.65× faster |
| arange: descending float | 10,000 elements | 3,533.9 | 2,143.2 | 1.65× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,551.0 | 7,005.4 | 1.65× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,482.7 | 898.7 | 1.65× faster |
| arange: fractional step | 10,000 elements | 3,536.0 | 2,142.5 | 1.65× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,460.2 | 884.0 | 1.65× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,844.6 | 5,954.5 | 1.65× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 27,390.6 | 16,562.5 | 1.65× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 388.5 | 234.9 | 1.65× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 8,151.5 | 4,928.0 | 1.65× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,856.1 | 5,958.4 | 1.65× faster |
| Output reuse: radians **Below 2.0×** | 8 × 3, float64 | 218.5 | 132.1 | 1.65× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,833.4 | 5,943.2 | 1.65× faster |
| integer multiply | 1,024 elements, int64 | 723.6 | 437.2 | 1.65× faster |
| squared length | 1,024 elements | 522.1 | 315.4 | 1.66× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 318.2 | 192.2 | 1.66× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 27,937.5 | 16,859.4 | 1.66× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,867.5 | 5,954.5 | 1.66× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 458.8 | 276.7 | 1.66× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 27,442.6 | 16,536.5 | 1.66× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 8,015.2 | 4,829.5 | 1.66× faster |
| Output reuse: degrees **Below 2.0×** | 8 × 3, float64 | 220.6 | 132.9 | 1.66× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 457.3 | 275.4 | 1.66× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 27,942.7 | 16,817.6 | 1.66× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,731.0 | 5,250.0 | 1.66× faster |
| where | 1,024 elements | 1,047.5 | 629.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.1 | 500.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.0 | 1,750.0 | 1.67× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,611.1 | 3,365.0 | 1.67× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,750.0 | 5,246.3 | 1.67× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 12,379.4 | 7,419.8 | 1.67× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 8,799.2 | 5,269.0 | 1.67× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,596.5 | 1,554.1 | 1.67× faster |
| arange: float dtype | 10,000 elements | 3,483.5 | 2,080.6 | 1.67× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,631.0 | 3,363.1 | 1.67× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,555.8 | 928.8 | 1.67× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 250.7 | 149.6 | 1.68× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,648.8 | 3,369.0 | 1.68× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 409.9 | 244.2 | 1.68× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,660.7 | 3,371.0 | 1.68× faster |
| Contour: isfinite all | 4,096 elements | 1,010.4 | 601.6 | 1.68× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 8,833.3 | 5,257.6 | 1.68× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,601.6 | 1,547.5 | 1.68× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,576.8 | 1,532.2 | 1.68× faster |
| interp.periodic | 1,024 elements | 22,196.5 | 13,183.2 | 1.68× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,543.0 | 916.0 | 1.68× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,593.6 | 1,539.5 | 1.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 868.3 | 514.7 | 1.69× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,569.5 | 1,522.7 | 1.69× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,595.0 | 1,535.8 | 1.69× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,606.0 | 1,541.7 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,001.5 | 1,183.9 | 1.69× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 407.0 | 240.6 | 1.69× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,186,358.4 | 1,291,891.6 | 1.69× faster |
| square | 3 elements | 243.9 | 144.0 | 1.69× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 | 2,590.6 | 1,528.5 | 1.69× faster |
| left shift | 1,024 elements | 463.2 | 273.1 | 1.70× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 417.0 | 1.70× faster |
| empty | 1,024 elements | 145.6 | 85.7 | 1.70× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,522.7 | 1,484.6 | 1.70× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 1,873.8 | 1,101.7 | 1.70× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,373,225.0 | 2,570,825.0 | 1.70× faster |
| in-place multiply | 1,024 elements | 708.0 | 416.1 | 1.70× faster |
| where(condition): 1d | 8 elements | 262.5 | 154.2 | 1.70× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 490.3 | 287.8 | 1.70× faster |
| integer operator.multiply | 1,024 elements, int64 | 737.1 | 432.5 | 1.70× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 1,879.8 | 1,102.5 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,978.5 | 1,160.2 | 1.71× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 241.7 | 141.7 | 1.71× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,917.0 | 1,709.0 | 1.71× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.4 | 134.9 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 883.1 | 516.3 | 1.71× faster |
| arange: integer step float dtype | 576 elements | 484.3 | 282.8 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 500.5 | 292.1 | 1.71× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 8, float64 | 144,025.0 | 83,905.0 | 1.72× faster |
| iterable | 1,024 elements | 99.1 | 57.7 | 1.72× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,001.6 | 1,165.8 | 1.72× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 499.7 | 290.6 | 1.72× faster |
| iterable | 3 elements | 99.6 | 57.9 | 1.72× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,458.0 | 5,500.0 | 1.72× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 370.9 | 215.3 | 1.72× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,572.3 | 2,066.1 | 1.73× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,555,316.8 | 1,477,741.8 | 1.73× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 458.0 | 1.73× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 144,655.8 | 83,588.3 | 1.73× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,457.9 | 5,458.0 | 1.73× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 997.6 | 575.5 | 1.73× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 115,671.7 | 66,729.2 | 1.73× faster |
| Array method: flatten | 1,024 elements | 337.7 | 194.7 | 1.73× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 613.8 | 353.7 | 1.74× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 2,611.8 | 1,504.4 | 1.74× faster |
| sin out **Below 2.0×** | 8 elements | 260.5 | 150.0 | 1.74× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 13,206.4 | 7,605.1 | 1.74× faster |
| Arguments: repeat counts | 8 × 3, float64 | 562.2 | 323.6 | 1.74× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 2,617.7 | 1,506.6 | 1.74× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 342.8 | 197.3 | 1.74× faster |
| Output reuse: greater equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 364.8 | 209.9 | 1.74× faster |
| empty | 3 elements | 119.1 | 68.5 | 1.74× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 258.0 | 148.3 | 1.74× faster |
| hypot | 3 elements | 259.3 | 149.0 | 1.74× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,705.4 | 15,908.7 | 1.74× faster |
| Array method: copy | 1,024 elements | 336.0 | 192.9 | 1.74× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 375.5 | 215.6 | 1.74× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,512.4 | 1,442.2 | 1.74× faster |
| Output reuse: less equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 365.0 | 209.4 | 1.74× faster |
| maximum | 1,024 elements | 496.3 | 284.7 | 1.74× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 115,732.5 | 66,260.0 | 1.75× faster |
| arcsinh | 3 elements | 263.3 | 150.7 | 1.75× faster |
| minimum | 1,024 elements | 497.4 | 284.4 | 1.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,917.0 | 1,667.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.1 | 500.0 | 1.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 515.1 | 294.2 | 1.75× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,581.5 | 2,045.3 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,006.3 | 1,145.5 | 1.75× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 361.4 | 206.2 | 1.75× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.5 | 332.9 | 1.75× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,553.1 | 7,154.8 | 1.75× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 472.1 | 269.0 | 1.76× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 472.3 | 269.0 | 1.76× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 482.3 | 274.4 | 1.76× faster |
| true divide | 1,024 elements | 483.1 | 274.8 | 1.76× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,685.1 | 1,526.0 | 1.76× faster |
| Output reuse: greater **Below 2.0×** | 15 × 9, float64, column-major input and output | 365.7 | 207.8 | 1.76× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 472.7 | 268.5 | 1.76× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 361.5 | 205.1 | 1.76× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 362.4 | 205.6 | 1.76× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 471.5 | 267.5 | 1.76× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 482.9 | 274.0 | 1.76× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,601.9 | 7,147.7 | 1.76× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 16,363.6 | 9,280.3 | 1.76× faster |
| frombuffer.writable | 3 elements | 146.8 | 83.2 | 1.76× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 474.0 | 268.8 | 1.76× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 28,056.9 | 15,895.8 | 1.77× faster |
| divide | 1,024 elements | 485.1 | 274.8 | 1.77× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 474.8 | 269.0 | 1.77× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 482.7 | 273.3 | 1.77× faster |
| Output reuse: not equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 365.7 | 207.1 | 1.77× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 472.7 | 267.5 | 1.77× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 362.7 | 205.2 | 1.77× faster |
| Output reuse: less **Below 2.0×** | 15 × 9, float64, column-major input and output | 366.8 | 207.5 | 1.77× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,806.3 | 8,941.7 | 1.77× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 362.6 | 205.0 | 1.77× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,062.5 | 1,166.0 | 1.77× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 472.5 | 267.1 | 1.77× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 364.2 | 205.8 | 1.77× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 476.0 | 269.0 | 1.77× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 482.5 | 272.5 | 1.77× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,812.5 | 5,541.0 | 1.77× faster |
| operator.left shift | 1,024 elements | 474.1 | 267.7 | 1.77× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 389.7 | 220.0 | 1.77× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 483.1 | 272.7 | 1.77× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 482.1 | 272.1 | 1.77× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 485.8 | 274.2 | 1.77× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 481.9 | 271.9 | 1.77× faster |
| Output reuse: equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 366.9 | 207.0 | 1.77× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 483.5 | 272.7 | 1.77× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 73,109.0 | 41,222.5 | 1.77× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 16,674.2 | 9,401.5 | 1.77× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 820.8 | 462.5 | 1.77× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 33,473.7 | 18,860.9 | 1.77× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 362.9 | 204.5 | 1.77× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 4,788.1 | 2,696.0 | 1.78× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 477.3 | 268.5 | 1.78× faster |
| frombuffer.writable | 1,024 elements | 148.3 | 83.4 | 1.78× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 382.2 | 214.9 | 1.78× faster |
| right shift | 1,024 elements | 491.1 | 276.0 | 1.78× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,792.0 | 5,500.0 | 1.78× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 476.7 | 267.7 | 1.78× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 476.2 | 267.3 | 1.78× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 476.7 | 267.5 | 1.78× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 476.7 | 267.5 | 1.78× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 309,301.7 | 173,522.8 | 1.78× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 385.6 | 216.3 | 1.78× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 364.2 | 204.2 | 1.78× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 487.9 | 273.3 | 1.79× faster |
| zeros | 3 elements | 128.5 | 72.0 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 521.2 | 291.6 | 1.79× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 152,950.8 | 85,549.2 | 1.79× faster |
| variable-count repeat | 8 elements, float64, reversed | 896.0 | 500.0 | 1.79× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 470.8 | 262.5 | 1.79× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 388.3 | 216.5 | 1.79× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 60,650.0 | 33,800.0 | 1.79× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 495.0 | 275.6 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 523.4 | 291.2 | 1.80× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 155,850.0 | 86,680.8 | 1.80× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 749.9 | 417.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 749.9 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 749.9 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 749.9 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.1 | 417.0 | 1.80× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 556.6 | 309.3 | 1.80× faster |
| Arguments: empty dtype | 512 × 3, int64 | 225.0 | 125.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,375.0 | 1,875.0 | 1.80× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 140,401.7 | 77,913.3 | 1.80× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,603.1 | 1,443.7 | 1.80× faster |
| nvarray | 3 elements | 130.3 | 72.2 | 1.80× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 628.1 | 347.9 | 1.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 523.0 | 289.6 | 1.81× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 495.0 | 274.0 | 1.81× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,621.3 | 1,450.3 | 1.81× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,623.5 | 1,450.3 | 1.81× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,285.4 | 8,447.9 | 1.81× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,610.4 | 1,441.5 | 1.81× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 7, float64 | 140,568.3 | 77,575.8 | 1.81× faster |
| isinf | 1,024 elements | 394.5 | 217.6 | 1.81× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,588.4 | 1,424.7 | 1.82× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 340.8 | 187.5 | 1.82× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,666.0 | 916.1 | 1.82× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 155,451.7 | 85,465.0 | 1.82× faster |
| Array method: astype | 3 elements | 213.4 | 117.3 | 1.82× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 328.1 | 180.3 | 1.82× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,916.6 | 1,602.0 | 1.82× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,593.6 | 1,424.0 | 1.82× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,646.9 | 1,453.2 | 1.82× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 581.1 | 319.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,096.7 | 2,246.3 | 1.82× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 360.8 | 197.8 | 1.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,917.0 | 1.83× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,944.2 | 20,776.7 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 533.3 | 292.0 | 1.83× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,659.4 | 1,455.4 | 1.83× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,602.3 | 1,424.0 | 1.83× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,600.2 | 1,422.5 | 1.83× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 764.0 | 417.7 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,667.0 | 1,458.0 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 546.3 | 298.5 | 1.83× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 367.5 | 200.8 | 1.83× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 395.5 | 216.0 | 1.83× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 40,541.7 | 22,139.0 | 1.83× faster |
| arcsin | 3 elements | 252.6 | 137.9 | 1.83× faster |
| Arguments: unravel index order | 8 coordinates, F order | 644.0 | 351.2 | 1.83× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 6,951.7 | 3,791.5 | 1.83× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 16,644.0 | 9,075.8 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 540.6 | 294.8 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,078.0 | 2,221.0 | 1.84× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,589.5 | 8,489.6 | 1.84× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 576 × 3 | 2,630.1 | 1,428.4 | 1.84× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 451.1 | 244.6 | 1.84× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 576 × 3 | 2,638.2 | 1,428.4 | 1.85× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,722.0 | 22,027.6 | 1.85× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 40,902.7 | 22,097.0 | 1.85× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 553.1 | 298.6 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,114.3 | 2,220.2 | 1.85× faster |
| squared distance | 1,024 elements | 979.4 | 528.0 | 1.85× faster |
| inner | 1,024 elements | 633.5 | 341.5 | 1.86× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 16,363.6 | 8,810.6 | 1.86× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,861.0 | 22,000.0 | 1.86× faster |
| operator.right shift | 1,024 elements | 502.2 | 270.4 | 1.86× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 129,898.3 | 69,914.2 | 1.86× faster |
| count nonzero | 3 elements | 165.0 | 88.7 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,984.2 | 1,065.9 | 1.86× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 21,625.0 | 11,616.6 | 1.86× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 510.8 | 274.4 | 1.86× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 503.8 | 270.4 | 1.86× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 160,375.0 | 86,048.3 | 1.86× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 159,217.5 | 85,415.0 | 1.86× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 588.4 | 315.3 | 1.87× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 333.3 | 178.3 | 1.87× faster |
| Arguments: bincount minlength | 8 elements | 307.6 | 164.5 | 1.87× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 3,960.3 | 2,117.1 | 1.87× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 6, float64 | 130,144.2 | 69,447.5 | 1.87× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 3,968.2 | 2,117.0 | 1.87× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 325.0 | 173.2 | 1.88× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,058.0 | 1,096.0 | 1.88× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 317.0 | 168.7 | 1.88× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 80,097.3 | 42,597.3 | 1.88× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,253.5 | 52,251.7 | 1.88× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 319.4 | 169.8 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,665.9 | 1,417.0 | 1.88× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 605.1 | 321.6 | 1.88× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 160,886.7 | 85,500.8 | 1.88× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 3,958.3 | 2,103.2 | 1.88× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,375.0 | 1,792.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.1 | 1,437.5 | 1.88× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,537.4 | 52,292.2 | 1.88× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 138,516.6 | 73,491.8 | 1.88× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 698.9 | 369.5 | 1.89× faster |
| isfinite | 1,024 elements | 380.4 | 201.0 | 1.89× faster |
| sort | 64 × 64, bool, strided axis 0 | 28,901.1 | 15,270.5 | 1.89× faster |
| squared length | 128 values, stepped bool | 206.7 | 109.2 | 1.89× faster |
| arange: float stop | 576 elements | 482.2 | 254.6 | 1.89× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 3,984.1 | 2,103.2 | 1.89× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 467.8 | 246.9 | 1.89× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 700.4 | 369.3 | 1.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,687.6 | 1,417.0 | 1.90× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 10,631.0 | 5,601.3 | 1.90× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,479.0 | 1,833.0 | 1.90× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,458.3 | 42,902.7 | 1.90× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 10,636.9 | 5,601.3 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,997.1 | 1,051.4 | 1.90× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 138,158.4 | 72,733.4 | 1.90× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 162,293.3 | 85,392.5 | 1.90× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 646.7 | 339.9 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,164.9 | 1,137.7 | 1.90× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,415.8 | 120,397.1 | 1.91× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 10,630.9 | 5,571.4 | 1.91× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 27,166.7 | 14,236.0 | 1.91× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,549.3 | 120,281.7 | 1.91× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 81,458.3 | 42,680.7 | 1.91× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 400.8 | 210.0 | 1.91× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,265.8 | 2,757.9 | 1.91× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 81,458.3 | 42,625.0 | 1.91× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 435.0 | 227.5 | 1.91× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 27,208.3 | 14,222.3 | 1.91× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 10,636.9 | 5,559.6 | 1.91× faster |
| integer subtract | 1,024 elements, int64 | 448.6 | 234.3 | 1.92× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 680.5 | 355.3 | 1.92× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 434.2 | 226.7 | 1.92× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 27,708.3 | 14,458.4 | 1.92× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 203.6 | 106.2 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,954.4 | 1,019.2 | 1.92× faster |
| Arguments: divmod partial out **Below 2.0×** | 512 × 3, float64 | 8,016.7 | 4,179.1 | 1.92× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 292,916.6 | 152,600.0 | 1.92× faster |
| integer add | 1,024 elements, int64 | 448.4 | 233.6 | 1.92× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 535.6 | 278.9 | 1.92× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,174.2 | 8,417.3 | 1.92× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 27,750.0 | 14,430.6 | 1.92× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 293,516.6 | 152,566.6 | 1.92× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,213.3 | 1,150.1 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,958.5 | 1,017.6 | 1.92× faster |
| bitwise xor | 1,024 elements | 450.6 | 234.1 | 1.92× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 330.5 | 171.6 | 1.93× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 681.6 | 353.7 | 1.93× faster |
| subtract | 1,024 elements | 453.7 | 235.3 | 1.93× faster |
| bitwise and | 1,024 elements | 451.1 | 233.7 | 1.93× faster |
| bitwise or | 1,024 elements | 451.7 | 233.9 | 1.93× faster |
| log1p | 3 elements | 252.9 | 130.8 | 1.93× faster |
| multiply | 1,024 elements | 454.6 | 235.2 | 1.93× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 5,158.2 | 2,666.2 | 1.93× faster |
| arange: bool | 1 elements | 195.5 | 101.0 | 1.93× faster |
| floor divide | 3 elements | 268.0 | 138.3 | 1.94× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 726.2 | 374.7 | 1.94× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 5,634.1 | 2,905.6 | 1.94× faster |
| Contour: column slice add | 40 × 2, float64 | 573.3 | 295.6 | 1.94× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,351.3 | 3,788.1 | 1.94× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 727.9 | 375.0 | 1.94× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 588.7 | 303.1 | 1.94× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,617.7 | 6,493.2 | 1.94× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,720.6 | 6,543.4 | 1.94× faster |
| sinh | 3 elements | 252.1 | 129.6 | 1.95× faster |
| size | 3 elements | 144.6 | 74.3 | 1.95× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,926.3 | 101,632.0 | 1.95× faster |
| add | 1,024 elements | 458.2 | 234.9 | 1.95× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 197,878.4 | 101,385.9 | 1.95× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 198,142.7 | 101,510.5 | 1.95× faster |
| remainder | 3 elements | 267.4 | 136.9 | 1.95× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 586.4 | 300.0 | 1.95× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 438.3 | 224.2 | 1.96× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 198,023.5 | 101,227.8 | 1.96× faster |
| mod | 3 elements | 268.8 | 137.3 | 1.96× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 707.5 | 361.4 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,964.2 | 1,002.9 | 1.96× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 332.1 | 169.5 | 1.96× faster |
| Output reuse: 2D minimum with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 247,141.1 | 126,102.0 | 1.96× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 333.4 | 170.1 | 1.96× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,535.2 | 3,840.6 | 1.96× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 574.2 | 292.5 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,202.0 | 1,120.9 | 1.96× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,563.8 | 125,996.7 | 1.96× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,900.7 | 1,984.6 | 1.97× faster |
| Output reuse: 2D maximum with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 247,864.3 | 126,078.9 | 1.97× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,432.2 | 4,796.9 | 1.97× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 312,158.4 | 158,666.6 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,967.8 | 999.5 | 1.97× faster |
| Arguments: repeat counts | 512 × 3, float64 | 2,975.0 | 1,510.4 | 1.97× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,792.0 | 1,417.0 | 1.97× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 248,326.8 | 126,016.0 | 1.97× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,536.4 | 4,838.5 | 1.97× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.1 | 1,458.0 | 1.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 592.1 | 300.2 | 1.97× faster |
| Arguments: ravel multi index modes | 512 elements | 2,120.8 | 1,075.0 | 1.97× faster |
| rint | 1,024 elements | 412.9 | 209.3 | 1.97× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 583.9 | 295.7 | 1.97× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,089.6 | 1,058.3 | 1.97× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,708.4 | 4,916.6 | 1.97× faster |
| size | 1,024 elements | 145.8 | 73.8 | 1.98× faster |
| arange: bool | 2 elements | 200.4 | 101.4 | 1.98× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,630.1 | 4,869.9 | 1.98× faster |
| arctan | 3 elements | 252.6 | 127.6 | 1.98× faster |
| Arguments: interp period | 512 elements | 9,383.4 | 4,725.0 | 1.99× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,895.5 | 1,458.0 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 591.3 | 297.7 | 1.99× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 156,501.7 | 78,610.0 | 1.99× faster |
| 2D logical and with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 575.2 | 288.9 | 1.99× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 47,875.0 | 24,041.7 | 1.99× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 413.3 | 207.5 | 1.99× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,108.3 | 1,058.4 | 1.99× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,112.9 | 47,238.0 | 1.99× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,134.5 | 47,233.8 | 1.99× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 596.7 | 299.1 | 1.99× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 575.5 | 288.4 | 2.00× faster |
| 2D logical or with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 573.6 | 287.3 | 2.00× faster |
| random.rand | 1,024 elements | 3,774.9 | 1,890.6 | 2.00× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,200.3 | 47,152.4 | 2.00× faster |
| integer operator.subtract | 1,024 elements, int64 | 458.9 | 229.7 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,916.6 | 1,459.0 | 2.00× faster |
| log10 | 3 elements | 250.7 | 125.4 | 2.00× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,250.5 | 47,138.4 | 2.00× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 834.0 | 417.0 | 2.00× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 292.0 | 2.00× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 307,075.0 | 153,441.6 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 519.6 | 259.6 | 2.00× faster |
| exp | 3 elements | 250.8 | 125.3 | 2.00× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 833.1 | 416.1 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 578.8 | 289.1 | 2.00× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,079.2 | 6,031.2 | 2.00× faster |
| expm1 | 3 elements | 252.4 | 125.9 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 579.1 | 288.7 | 2.01× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.4 | 286.3 | 2.01× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 579.3 | 288.4 | 2.01× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 308,000.0 | 153,141.6 | 2.01× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 309,750.0 | 154,008.4 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 717.3 | 356.6 | 2.01× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,342.0 | 1,163.2 | 2.01× faster |
| integer operator.matmul | 1,024 elements, int64 | 842.4 | 418.0 | 2.02× faster |
| log | 3 elements | 245.5 | 121.7 | 2.02× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 47,875.0 | 23,722.0 | 2.02× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,907.3 | 1,936.0 | 2.02× faster |
| Arguments: bincount weights | 8 elements | 341.2 | 169.0 | 2.02× faster |
| signbit | 1,024 elements | 362.0 | 179.2 | 2.02× faster |
| trunc | 1,024 elements | 420.7 | 208.2 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 691.9 | 341.8 | 2.02× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 595.7 | 294.1 | 2.03× faster |
| integer operator.add | 1,024 elements, int64 | 463.2 | 228.6 | 2.03× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 608.3 | 300.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,875.0 | 1,417.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,875.0 | 1,417.0 | 2.03× faster |
| integer equal | 1,024 elements, int64 | 431.1 | 212.5 | 2.03× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,498.2 | 2,217.0 | 2.03× faster |
| matmul | 1,024 elements | 658.8 | 324.7 | 2.03× faster |
| operator.xor | 1,024 elements | 464.3 | 228.8 | 2.03× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 464.1 | 228.6 | 2.03× faster |
| log2 | 3 elements | 252.9 | 124.6 | 2.03× faster |
| where(condition): 1d | 512 elements | 1,108.3 | 545.8 | 2.03× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,585.9 | 1,273.3 | 2.03× faster |
| integer less equal | 1,024 elements, int64 | 431.3 | 212.4 | 2.03× faster |
| unique | 1,024 elements | 13,600.8 | 6,696.4 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,587.1 | 1,273.4 | 2.03× faster |
| Array method: flatten | 3 elements | 171.9 | 84.5 | 2.03× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 662.8 | 325.4 | 2.04× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 617.3 | 303.0 | 2.04× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 464.5 | 227.8 | 2.04× faster |
| integer greater | 1,024 elements, int64 | 434.9 | 213.0 | 2.04× faster |
| integer greater equal | 1,024 elements, int64 | 435.3 | 213.0 | 2.04× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,556.3 | 761.3 | 2.04× faster |
| ndim | 1,024 elements | 124.4 | 60.8 | 2.04× faster |
| minimum | 512 × 1, float64 | 422.4 | 206.6 | 2.04× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 74,019.2 | 36,194.2 | 2.05× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 4,154.1 | 2,030.7 | 2.05× faster |
| ndim | 3 elements | 124.3 | 60.7 | 2.05× faster |
| reshape | 1,024 elements | 413.3 | 202.0 | 2.05× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 47,819.7 | 23,361.3 | 2.05× faster |
| integer operator.positive | 1,024 elements, int64 | 418.3 | 204.4 | 2.05× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,775.9 | 117,564.7 | 2.05× faster |
| copysign | 3 elements | 271.7 | 132.6 | 2.05× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,940.4 | 117,604.9 | 2.05× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 854.5 | 417.0 | 2.05× faster |
| integer less | 1,024 elements, int64 | 435.4 | 212.4 | 2.05× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 665.5 | 324.5 | 2.05× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,872.8 | 5,789.6 | 2.05× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 665.7 | 324.5 | 2.05× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,870.8 | 5,783.9 | 2.05× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 241,335.4 | 117,557.3 | 2.05× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 241,434.3 | 117,515.8 | 2.05× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 241,694.9 | 117,637.4 | 2.05× faster |
| Output reuse: assign float to bool | 576 elements | 282.1 | 137.2 | 2.06× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,217.0 | 1,076.4 | 2.06× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,216.5 | 117,523.9 | 2.06× faster |
| Array method: copy | 3 elements | 169.5 | 82.2 | 2.06× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 687.5 | 333.1 | 2.06× faster |
| squared length | 128 values, packed bool | 155.4 | 75.2 | 2.07× faster |
| Output reuse: assign bool to bool | 576 elements | 282.8 | 136.8 | 2.07× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,115.5 | 7,305.8 | 2.07× faster |
| integer not equal | 1,024 elements, int64 | 442.4 | 213.4 | 2.07× faster |
| frombuffer | 3 elements | 166.0 | 80.1 | 2.07× faster |
| Arguments: empty like shape | 8 × 3, float64 | 266.0 | 128.3 | 2.07× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 425.0 | 205.0 | 2.07× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 261,039.2 | 125,855.0 | 2.07× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 257,790.8 | 124,264.2 | 2.07× faster |
| frombuffer | 1,024 elements | 165.1 | 79.6 | 2.07× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,221.4 | 2,032.6 | 2.08× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,144.4 | 550.5 | 2.08× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 613.1 | 294.8 | 2.08× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 834,027.7 | 400,944.3 | 2.08× faster |
| vstack | 1,024 elements | 1,459.5 | 701.5 | 2.08× faster |
| integer positive | 1,024 elements, int64 | 409.6 | 196.9 | 2.08× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,800.4 | 119,085.6 | 2.08× faster |
| bitwise invert | 1,024 elements | 407.8 | 195.8 | 2.08× faster |
| Output reuse: assign int to bool | 576 elements | 288.0 | 138.2 | 2.08× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,680.8 | 2,725.4 | 2.08× faster |
| floor | 1,024 elements | 402.7 | 193.2 | 2.08× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 105,308.3 | 50,501.7 | 2.09× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 673,791.6 | 323,116.6 | 2.09× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 12,009.8 | 5,759.1 | 2.09× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,328.3 | 1,595.5 | 2.09× faster |
| bincount | 3 elements | 250.9 | 120.2 | 2.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,755.4 | 1,319.3 | 2.09× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,996.6 | 6,701.7 | 2.09× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,728.8 | 1,306.0 | 2.09× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 47,861.0 | 22,902.7 | 2.09× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,253.8 | 2,035.5 | 2.09× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 248,754.5 | 118,979.4 | 2.09× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,236.1 | 1,069.5 | 2.09× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 245,070.1 | 117,186.6 | 2.09× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 840,347.3 | 401,236.0 | 2.09× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,352,258.4 | 645,325.0 | 2.10× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 1,738.6 | 829.5 | 2.10× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 245,450.5 | 117,097.6 | 2.10× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,324.2 | 1,585.6 | 2.10× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 15,736.4 | 7,501.7 | 2.10× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 875.1 | 417.0 | 2.10× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 844,764.0 | 401,902.7 | 2.10× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 237.2 | 112.8 | 2.10× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 255,793.3 | 121,618.3 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 416.0 | 2.10× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 260,601.7 | 123,870.8 | 2.10× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,236.1 | 1,062.5 | 2.10× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 630.2 | 299.3 | 2.11× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 842,180.7 | 399,916.7 | 2.11× faster |
| Arguments: index memoryview | 8 × 3, float64 | 958.3 | 454.7 | 2.11× faster |
| arange: fractional step | 576 elements | 525.9 | 249.5 | 2.11× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,222.2 | 1,053.8 | 2.11× faster |
| fmin | 3 elements | 281.0 | 133.2 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 572.3 | 271.2 | 2.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,591.0 | 1,226.6 | 2.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,590.2 | 1,225.9 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 659.6 | 312.0 | 2.11× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 296.3 | 140.1 | 2.11× faster |
| arange: descending float | 576 elements | 526.9 | 249.2 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 572.8 | 270.8 | 2.11× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,592.0 | 1,224.9 | 2.12× faster |
| integer abs | 1,024 elements, int64 | 409.7 | 193.6 | 2.12× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 251,202.6 | 118,627.8 | 2.12× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,222.7 | 44,486.1 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 255.3 | 120.5 | 2.12× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 92,694.2 | 43,761.7 | 2.12× faster |
| negative | 1,024 elements | 409.4 | 193.2 | 2.12× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 618.4 | 291.6 | 2.12× faster |
| invert | 1,024 elements | 408.2 | 192.4 | 2.12× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,281.3 | 1,074.7 | 2.12× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 251,555.7 | 118,481.0 | 2.12× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,029.2 | 44,284.0 | 2.12× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,072.7 | 1,446.5 | 2.12× faster |
| ceil | 1,024 elements | 403.0 | 189.7 | 2.12× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,338.9 | 44,404.7 | 2.12× faster |
| integer minimum | 1,024 elements, int64 | 506.8 | 238.5 | 2.13× faster |
| integer maximum | 1,024 elements, int64 | 506.5 | 238.3 | 2.13× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,298.6 | 1,081.6 | 2.13× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 96,819.7 | 45,500.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.5 | 332.9 | 2.13× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 400.8 | 188.3 | 2.13× faster |
| integer operator.less equal | 1,024 elements, int64 | 446.1 | 209.5 | 2.13× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.4 | 145.8 | 2.13× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,143.0 | 44,210.3 | 2.13× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,595.4 | 1,218.7 | 2.13× faster |
| integer operator.equal | 1,024 elements, int64 | 445.9 | 209.2 | 2.13× faster |
| operator.matmul | 1,024 elements | 670.0 | 314.3 | 2.13× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.1 | 270.5 | 2.13× faster |
| around.decimals | 1,024 elements | 2,025.6 | 949.3 | 2.13× faster |
| column stack | 3 elements | 1,068.2 | 500.4 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,612.5 | 754.6 | 2.14× faster |
| integer mod | 3 elements, int64 | 257.2 | 120.4 | 2.14× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 96,361.3 | 45,055.7 | 2.14× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,176.0 | 44,016.9 | 2.14× faster |
| integer remainder | 3 elements, int64 | 257.6 | 120.4 | 2.14× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 625.0 | 292.0 | 2.14× faster |
| bitwise not | 1,024 elements | 410.9 | 191.9 | 2.14× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,023.6 | 43,896.1 | 2.14× faster |
| absolute | 1,024 elements | 407.3 | 190.1 | 2.14× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 24,375.0 | 11,375.0 | 2.14× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,045.9 | 43,886.0 | 2.14× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,016.1 | 43,870.8 | 2.14× faster |
| integer operator.greater equal | 1,024 elements, int64 | 449.3 | 209.6 | 2.14× faster |
| integer operator.greater | 1,024 elements, int64 | 450.0 | 209.7 | 2.15× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 96,680.7 | 45,055.6 | 2.15× faster |
| fmax | 3 elements | 281.9 | 131.4 | 2.15× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,247.8 | 43,918.5 | 2.15× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 94,847.3 | 44,180.7 | 2.15× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,120.3 | 43,840.4 | 2.15× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,125.9 | 43,819.7 | 2.15× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 579.8 | 269.9 | 2.15× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 94,236.3 | 43,861.3 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,702.1 | 1,257.0 | 2.15× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,133.3 | 43,777.1 | 2.15× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,835.7 | 853.3 | 2.15× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 94,083.3 | 43,708.3 | 2.15× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,837.9 | 853.7 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,701.3 | 1,254.6 | 2.15× faster |
| integer operator.less | 1,024 elements, int64 | 450.5 | 209.2 | 2.15× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 94,291.7 | 43,750.0 | 2.16× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 73,634.2 | 34,160.0 | 2.16× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,336.3 | 1,547.5 | 2.16× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 94,111.0 | 43,652.7 | 2.16× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,394.6 | 2,501.7 | 2.16× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 583.7 | 270.5 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,629.7 | 755.0 | 2.16× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 5,563.3 | 2,575.8 | 2.16× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 685.6 | 317.4 | 2.16× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.4 | 288.3 | 2.16× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 584.0 | 270.0 | 2.16× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 24,409.7 | 11,284.7 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,687.5 | 2,167.0 | 2.16× faster |
| abs | 1,024 elements | 409.9 | 189.5 | 2.16× faster |
| Contour: isfinite all | 2,048 elements | 844.1 | 390.0 | 2.16× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 583.7 | 269.7 | 2.16× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.9 | 287.3 | 2.16× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 72,945.0 | 33,687.5 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 583.7 | 269.5 | 2.17× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,413.5 | 2,499.4 | 2.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,417.0 | 2,500.5 | 2.17× faster |
| integer absolute | 1,024 elements, int64 | 407.0 | 187.9 | 2.17× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.2 | 210.4 | 2.17× faster |
| unravel index | 3 elements | 477.3 | 220.1 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 584.6 | 269.5 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,598.5 | 1,197.3 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 575.8 | 265.3 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,598.1 | 1,196.4 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,634.3 | 1,212.6 | 2.17× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,343.3 | 1,538.5 | 2.17× faster |
| Output reuse: sign | 512 × 3, float64 | 967.2 | 444.4 | 2.18× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,604.5 | 1,196.6 | 2.18× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,321.3 | 1,985.2 | 2.18× faster |
| integer negative | 1,024 elements, int64 | 410.2 | 188.4 | 2.18× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 689.5 | 316.4 | 2.18× faster |
| round.decimals | 1,024 elements | 2,062.8 | 945.8 | 2.18× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,331.8 | 1,986.0 | 2.18× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 677.6 | 310.5 | 2.18× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 79,777.7 | 36,555.7 | 2.18× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 79,875.0 | 36,583.3 | 2.18× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 80,027.7 | 36,639.0 | 2.18× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,343.8 | 1,072.9 | 2.18× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.1 | 287.1 | 2.19× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 591.0 | 270.0 | 2.19× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 590.7 | 269.9 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,572.6 | 718.4 | 2.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,482.3 | 2,502.0 | 2.19× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 592.1 | 270.2 | 2.19× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,421.7 | 4,297.5 | 2.19× faster |
| sqrt out | 8 elements | 237.5 | 108.3 | 2.19× faster |
| ptp | 1,024 elements | 1,553.0 | 707.9 | 2.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.1 | 150.0 | 2.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,679.4 | 1,220.9 | 2.19× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.3 | 286.1 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 924.6 | 420.9 | 2.20× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,572.9 | 2,081.6 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 593.6 | 270.2 | 2.20× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 92,791.7 | 42,208.4 | 2.20× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 92,861.0 | 42,222.4 | 2.20× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 92,847.4 | 42,194.3 | 2.20× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 96,486.3 | 43,833.3 | 2.20× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 92,764.0 | 42,139.0 | 2.20× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 713.2 | 323.9 | 2.20× faster |
| arccos | 3 elements | 235.6 | 107.0 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 204.8 | 92.9 | 2.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,914.1 | 1,321.9 | 2.20× faster |
| Arguments: bincount minlength | 512 elements | 956.3 | 433.3 | 2.21× faster |
| Arguments: sort axis | 8 × 3, float64 | 792.2 | 358.6 | 2.21× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 95,944.3 | 43,403.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.8 | 1,175.8 | 2.21× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 96,166.7 | 43,472.4 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,598.3 | 1,174.2 | 2.21× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 96,222.0 | 43,472.4 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,635.9 | 738.9 | 2.21× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 135.4 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,614.7 | 1,179.7 | 2.22× faster |
| tan | 3 elements | 236.1 | 106.5 | 2.22× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 24,389.0 | 10,993.2 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 717.8 | 323.4 | 2.22× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 1,838.5 | 828.1 | 2.22× faster |
| count nonzero | 1,024 elements | 504.0 | 226.9 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 718.1 | 323.2 | 2.22× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,507.5 | 10,578.1 | 2.22× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,564.2 | 2,053.8 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,644.4 | 739.7 | 2.22× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 834.0 | 375.1 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,680.2 | 1,204.8 | 2.22× faster |
| isnan | 1,024 elements | 395.0 | 177.5 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,051.1 | 1,368.6 | 2.23× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 46,513.7 | 20,861.0 | 2.23× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,451.3 | 10,513.8 | 2.23× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 46,625.0 | 20,902.7 | 2.23× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,472.3 | 10,520.8 | 2.23× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,230.8 | 1,895.9 | 2.23× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 46,597.4 | 20,875.0 | 2.23× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,503.5 | 2,017.3 | 2.23× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 607.7 | 272.2 | 2.23× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 14,526.5 | 6,503.8 | 2.23× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 14,518.9 | 6,500.0 | 2.23× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 14,545.5 | 6,511.4 | 2.23× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,507.0 | 10,520.8 | 2.23× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 15,166.6 | 6,787.9 | 2.23× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,472.2 | 10,500.0 | 2.24× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 14,803.0 | 6,621.2 | 2.24× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 15,090.9 | 6,746.2 | 2.24× faster |
| count nonzero | 128 values, packed bool | 155.2 | 69.4 | 2.24× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 46,652.7 | 20,847.3 | 2.24× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 14,924.2 | 6,662.8 | 2.24× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,743.8 | 120,423.4 | 2.24× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 841.0 | 375.4 | 2.24× faster |
| atleast 1d | 1,024 elements | 158.7 | 70.8 | 2.24× faster |
| cos | 3 elements | 236.1 | 105.3 | 2.24× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,006.2 | 4,462.1 | 2.24× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 642.6 | 286.5 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,707.8 | 1,206.9 | 2.24× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,925.1 | 120,292.7 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,709.3 | 1,207.0 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,710.4 | 1,207.2 | 2.25× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 471.7 | 210.0 | 2.25× faster |
| Contour: readonly view | 12 × 2, float64 | 157.3 | 70.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.8 | 315.4 | 2.25× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,250.8 | 1,891.0 | 2.25× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 375,055.3 | 166,764.0 | 2.25× faster |
| Array protocol: unpickle | 3 int64 elements | 1,921.4 | 853.9 | 2.25× faster |
| divmod | 3 elements | 609.3 | 270.7 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,086.1 | 1,370.1 | 2.25× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 24,402.8 | 10,833.3 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 576.3 | 255.7 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 694.7 | 308.1 | 2.25× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 14,522.7 | 6,435.5 | 2.26× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 378,305.7 | 167,625.0 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,058.1 | 1,354.7 | 2.26× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,663.6 | 1,179.9 | 2.26× faster |
| sin | 3 elements | 235.8 | 104.4 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 390.9 | 173.0 | 2.26× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 288.1 | 127.5 | 2.26× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,485.2 | 1,984.7 | 2.26× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 5,429.2 | 2,401.7 | 2.26× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 576.3 | 254.9 | 2.26× faster |
| Arguments: transpose axes | 8 × 3, float64 | 317.0 | 140.1 | 2.26× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,623.5 | 5,136.2 | 2.26× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 713.9 | 315.1 | 2.27× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,663.4 | 5,148.1 | 2.27× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 93,975.0 | 41,475.0 | 2.27× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,055.6 | 7,084.9 | 2.27× faster |
| atleast 1d | 3 elements | 159.3 | 70.2 | 2.27× faster |
| Arguments: argsort axis | 8 × 3, float64 | 886.7 | 390.6 | 2.27× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.7 | 1,247.2 | 2.27× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,824.6 | 803.0 | 2.27× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 187,194.4 | 82,361.3 | 2.27× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 187,333.3 | 82,416.7 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,586.3 | 697.4 | 2.27× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,647.6 | 5,120.7 | 2.27× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,637.0 | 5,109.7 | 2.28× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 187,208.3 | 82,180.3 | 2.28× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 187,222.0 | 82,180.7 | 2.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,092.0 | 1,357.1 | 2.28× faster |
| empty like | 3 elements | 190.8 | 83.7 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,083.5 | 1,792.1 | 2.28× faster |
| integer operator.invert | 1,024 elements, int64 | 417.9 | 183.3 | 2.28× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 378,236.0 | 165,694.3 | 2.28× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,631.9 | 5,094.1 | 2.28× faster |
| true divide | 3 elements | 250.9 | 109.8 | 2.28× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,823.9 | 798.4 | 2.28× faster |
| integer operator.negative | 1,024 elements, int64 | 415.5 | 181.8 | 2.29× faster |
| Output reuse: subtract | 512 × 3, float64 | 550.4 | 240.7 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 386.7 | 168.9 | 2.29× faster |
| integer operator.absolute | 1,024 elements, int64 | 417.5 | 182.3 | 2.29× faster |
| integer operator.remainder | 3 elements, int64 | 264.8 | 115.6 | 2.29× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 326.3 | 142.3 | 2.29× faster |
| Output reuse: add | 512 × 3, float64 | 549.0 | 239.4 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 386.7 | 168.6 | 2.29× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,613.6 | 5,063.7 | 2.29× faster |
| Array method: readonly_view | 1,024 elements | 157.7 | 68.8 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 584.8 | 254.9 | 2.29× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 11,757.0 | 5,123.5 | 2.29× faster |
| Array method: readonly_view | 3 elements | 157.8 | 68.7 | 2.30× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 11,746.4 | 5,115.8 | 2.30× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 107,895.0 | 46,982.5 | 2.30× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 11,748.8 | 5,115.3 | 2.30× faster |
| Output reuse: multiply | 512 × 3, float64 | 549.0 | 239.0 | 2.30× faster |
| bincount | 1,024 elements | 1,540.3 | 670.2 | 2.30× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 383,028.0 | 166,625.0 | 2.30× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,991.3 | 2,170.1 | 2.30× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 11,749.5 | 5,108.0 | 2.30× faster |
| Output reuse: signbit | 8 × 3, float64 | 198.6 | 86.4 | 2.30× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 11,736.8 | 5,097.5 | 2.30× faster |
| divide | 3 elements | 253.0 | 109.9 | 2.30× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 5,294.2 | 2,297.5 | 2.30× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,294.0 | 2,296.7 | 2.31× faster |
| Contour: readonly view | 1,000 × 2, float64 | 163.3 | 70.8 | 2.31× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,268.9 | 3,151.5 | 2.31× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.7 | 288.9 | 2.31× faster |
| signbit | 3 elements | 240.5 | 104.2 | 2.31× faster |
| shape | 1,024 elements | 136.9 | 59.3 | 2.31× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,082.4 | 1,767.0 | 2.31× faster |
| shape | 3 elements | 137.0 | 59.3 | 2.31× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.8 | 288.9 | 2.31× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,087.5 | 1,767.6 | 2.31× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,625.0 | 2,000.0 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 712.9 | 308.3 | 2.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,089.6 | 1,768.2 | 2.31× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 588.1 | 254.2 | 2.31× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 614.6 | 265.6 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 669.6 | 289.2 | 2.32× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 301,975.0 | 130,408.2 | 2.32× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,185.5 | 3,102.3 | 2.32× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.6 | 289.1 | 2.32× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 426.7 | 184.2 | 2.32× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 93,907.5 | 40,524.2 | 2.32× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,287.8 | 3,143.9 | 2.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,680.3 | 1,155.3 | 2.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,682.3 | 1,155.9 | 2.32× faster |
| Column-major output: less | 99 × 331, float64, transposed | 11,721.5 | 5,049.4 | 2.32× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,723.1 | 1,172.5 | 2.32× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.4 | 247.7 | 2.32× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,688.0 | 1,157.2 | 2.32× faster |
| vstack | 3 elements | 1,140.9 | 490.9 | 2.32× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.6 | 288.1 | 2.32× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 303,608.2 | 130,600.0 | 2.32× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,042.3 | 1,307.3 | 2.33× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 108,347.4 | 46,541.7 | 2.33× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,506.1 | 1,935.5 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 689.3 | 296.1 | 2.33× faster |
| Contour: readonly view | 36 × 2, float64 | 162.5 | 69.8 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.5 | 246.7 | 2.33× faster |
| integer maximum | 3 elements, int64 | 255.3 | 109.6 | 2.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,110.8 | 1,765.2 | 2.33× faster |
| Arguments: array dtype | 512 × 3, int64 | 81,147.9 | 34,835.4 | 2.33× faster |
| integer minimum | 3 elements, int64 | 255.2 | 109.5 | 2.33× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 108,278.0 | 46,444.4 | 2.33× faster |
| Contour: readonly view | 100 × 2, float64 | 162.7 | 69.8 | 2.33× faster |
| copy | 1,024 elements | 461.5 | 197.9 | 2.33× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,850,466.6 | 1,651,316.8 | 2.33× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 14,973.5 | 6,420.5 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.6 | 287.1 | 2.33× faster |
| fmin.different | 3 elements | 263.1 | 112.8 | 2.33× faster |
| add | 3 elements | 260.4 | 111.6 | 2.33× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,288.1 | 552.2 | 2.33× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 108,264.0 | 46,402.6 | 2.33× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 875.0 | 375.0 | 2.33× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 108,458.3 | 46,472.3 | 2.33× faster |
| subtract | 3 elements | 255.8 | 109.5 | 2.34× faster |
| fabs | 3 elements | 244.8 | 104.8 | 2.34× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.1 | 247.1 | 2.34× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 592.9 | 253.7 | 2.34× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.5 | 246.1 | 2.34× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,320.0 | 1,846.6 | 2.34× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 108,510.0 | 46,380.0 | 2.34× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 578.5 | 247.2 | 2.34× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 578.1 | 247.1 | 2.34× faster |
| operator.floordiv | 3 elements | 270.3 | 115.5 | 2.34× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,683.3 | 1,146.3 | 2.34× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 1,792.4 | 765.4 | 2.34× faster |
| multiply | 3 elements | 257.1 | 109.8 | 2.34× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 16,106.0 | 6,871.2 | 2.34× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 264,732.5 | 112,937.5 | 2.34× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,849.7 | 789.0 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 762.5 | 325.2 | 2.34× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,851.9 | 789.6 | 2.35× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.4 | 247.4 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,722.0 | 1,160.2 | 2.35× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 16,117.4 | 6,867.5 | 2.35× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,566.1 | 8,336.3 | 2.35× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 265,224.2 | 112,950.8 | 2.35× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 264,545.8 | 112,647.5 | 2.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 674.1 | 286.8 | 2.35× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 674.8 | 286.9 | 2.35× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 15,904.0 | 6,761.8 | 2.35× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 588.5 | 250.2 | 2.35× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.7 | 246.7 | 2.35× faster |
| Output reuse: sqrt | 8 × 3, float64 | 197.6 | 84.0 | 2.35× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 372.8 | 158.3 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,072.3 | 1,304.4 | 2.36× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.2 | 246.8 | 2.36× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,174.3 | 3,045.4 | 2.36× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,346.4 | 1,844.9 | 2.36× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,769.9 | 751.3 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 357.4 | 151.7 | 2.36× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 275.0 | 116.7 | 2.36× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 265,193.3 | 112,528.3 | 2.36× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 626.1 | 265.6 | 2.36× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 582.0 | 246.7 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 357.9 | 151.7 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,714.7 | 1,150.4 | 2.36× faster |
| distance | 1,024 elements | 1,309.7 | 554.9 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 914.6 | 387.5 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,721.2 | 1,152.5 | 2.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,083.3 | 1,305.3 | 2.36× faster |
| reshape | 3 elements | 427.2 | 180.8 | 2.36× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 306,850.0 | 129,866.8 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,723.0 | 1,152.3 | 2.36× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 582.4 | 246.4 | 2.36× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,775.0 | 751.0 | 2.36× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,662.2 | 120,001.8 | 2.36× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 104,375.0 | 44,152.7 | 2.36× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,922,408.4 | 813,200.0 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 627.4 | 265.3 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 767.6 | 324.5 | 2.37× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,716.5 | 1,148.4 | 2.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,087.9 | 1,305.0 | 2.37× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,768.0 | 119,907.3 | 2.37× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,779.3 | 751.6 | 2.37× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 14,977.3 | 6,325.8 | 2.37× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,774.6 | 749.4 | 2.37× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 104,388.7 | 44,069.7 | 2.37× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 14,859.8 | 6,272.7 | 2.37× faster |
| ravel multi index | 1,024 elements | 3,657.7 | 1,544.0 | 2.37× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,723.8 | 1,149.6 | 2.37× faster |
| Arguments: eye dtype | 512 × 3, int64 | 879.2 | 370.9 | 2.37× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,975.7 | 2,099.0 | 2.37× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 584.1 | 246.4 | 2.37× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,725.1 | 1,149.4 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 767.9 | 323.9 | 2.37× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 14,890.2 | 6,280.4 | 2.37× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,128.2 | 6,802.2 | 2.37× faster |
| maximum | 3 elements | 260.4 | 109.8 | 2.37× faster |
| minimum | 3 elements | 260.6 | 109.9 | 2.37× faster |
| Arguments: tile reps | 512 × 3, float64 | 13,595.8 | 5,731.3 | 2.37× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 104,513.7 | 44,028.0 | 2.37× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,701.2 | 1,980.3 | 2.37× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 5,585.8 | 2,352.5 | 2.37× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 689.5 | 290.4 | 2.37× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 1,800.4 | 758.0 | 2.38× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 5,555.8 | 2,339.2 | 2.38× faster |
| 3D vector unary plus | pre-existing rows | 238.3 | 100.3 | 2.38× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 309,050.0 | 129,983.4 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 964.5 | 405.3 | 2.38× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 345.3 | 145.0 | 2.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 689.1 | 289.2 | 2.38× faster |
| array | 3 elements | 221.8 | 93.0 | 2.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 632.8 | 265.3 | 2.39× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 63,144.6 | 26,468.5 | 2.39× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,840.0 | 5,379.6 | 2.39× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 104,250.0 | 43,625.0 | 2.39× faster |
| logical or | 3 elements | 261.8 | 109.5 | 2.39× faster |
| logical and | 3 elements | 261.8 | 109.4 | 2.39× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,935.2 | 2,479.8 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,199.9 | 1,334.3 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 354.5 | 147.8 | 2.40× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 900.0 | 375.0 | 2.40× faster |
| Output reuse: positive | 8 × 3, float64 | 209.3 | 87.2 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,204.7 | 1,335.0 | 2.40× faster |
| 2D vector unary plus | pre-existing rows | 239.2 | 99.6 | 2.40× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 833.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,445.8 | 3,512.7 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,100.4 | 1,288.7 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 737.0 | 306.3 | 2.41× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,335.8 | 555.2 | 2.41× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 649.6 | 269.4 | 2.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,112.0 | 1,289.4 | 2.41× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 628.7 | 260.4 | 2.41× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 16,507.6 | 6,837.1 | 2.41× faster |
| nonzero | 3 elements | 343.0 | 142.0 | 2.42× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,930.6 | 2,453.5 | 2.42× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 713.2 | 294.9 | 2.42× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 16,197.0 | 6,696.9 | 2.42× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 652.0 | 269.2 | 2.42× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,171.4 | 1,721.7 | 2.42× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,337.0 | 2,202.4 | 2.42× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 15,916.6 | 6,568.2 | 2.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 8,575.2 | 3,536.9 | 2.42× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 15,867.5 | 6,541.7 | 2.43× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 62,764.0 | 25,875.0 | 2.43× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 62,694.3 | 25,819.4 | 2.43× faster |
| Output reuse: isfinite | 8 × 3, float64 | 206.7 | 85.1 | 2.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.1 | 292.0 | 2.43× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,185.9 | 1,723.5 | 2.43× faster |
| integer operator.positive | 3 elements, int64 | 242.7 | 99.9 | 2.43× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 62,833.3 | 25,861.0 | 2.43× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,187.0 | 1,722.7 | 2.43× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 15,965.9 | 6,568.2 | 2.43× faster |
| Output reuse: isinf | 8 × 3, float64 | 205.9 | 84.7 | 2.43× faster |
| operator.divmod | 3 elements | 607.9 | 250.0 | 2.43× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 32,362.5 | 13,306.5 | 2.43× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 62,833.3 | 25,805.7 | 2.43× faster |
| Output reuse: fabs | 8 × 3, float64 | 221.6 | 90.9 | 2.44× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 15,947.0 | 6,545.5 | 2.44× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 500.0 | 205.0 | 2.44× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,709.9 | 1,929.7 | 2.44× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,342,858.2 | 549,316.6 | 2.44× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 658.7 | 269.4 | 2.45× faster |
| Output reuse: right shift | 512 × 3, int64 | 599.2 | 245.0 | 2.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,407.6 | 2,209.3 | 2.45× faster |
| logical xor | 3 elements | 258.6 | 105.6 | 2.45× faster |
| Contour: fill rows | 40 × 2, float64 | 501.7 | 204.8 | 2.45× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,206.1 | 1,717.0 | 2.45× faster |
| rint | 3 elements | 243.3 | 99.3 | 2.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 958.7 | 390.5 | 2.46× faster |
| integer add | 3 elements, int64 | 255.0 | 103.8 | 2.46× faster |
| Output reuse: invert | 8 × 3, int64 | 199.6 | 81.3 | 2.46× faster |
| integer subtract | 3 elements, int64 | 255.1 | 103.8 | 2.46× faster |
| arange: float dtype | 576 elements | 475.6 | 193.3 | 2.46× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.9 | 97.9 | 2.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 776.7 | 315.6 | 2.46× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 703.9 | 285.8 | 2.46× faster |
| Arguments: index tuple | 8 × 3, float64 | 931.9 | 378.3 | 2.46× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 16,385.4 | 6,651.0 | 2.46× faster |
| fromiter | 3 elements | 371.4 | 150.7 | 2.46× faster |
| integer multiply | 3 elements, int64 | 256.6 | 104.1 | 2.46× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 704.8 | 286.0 | 2.46× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 95,770,687.3 | 38,852,909.8 | 2.46× faster |
| right shift | 3 elements | 257.2 | 104.1 | 2.47× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,802.1 | 729.1 | 2.47× faster |
| Output reuse: rint | 8 × 3, float64 | 197.5 | 79.9 | 2.47× faster |
| Output reuse: floor | 8 × 3, float64 | 205.9 | 83.2 | 2.47× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 709.1 | 286.5 | 2.48× faster |
| Output reuse: left shift | 512 × 3, int64 | 602.6 | 243.2 | 2.48× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 602.4 | 243.1 | 2.48× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 670.2 | 270.5 | 2.48× faster |
| bitwise xor | 3 elements | 257.4 | 103.9 | 2.48× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,117.3 | 4,883.6 | 2.48× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,756.7 | 707.9 | 2.48× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,840.4 | 741.5 | 2.48× faster |
| bitwise and | 3 elements | 257.9 | 103.9 | 2.48× faster |
| Arguments: index tuple | 512 × 3, float64 | 962.5 | 387.5 | 2.48× faster |
| Arguments: fromiter count | 8 Python integers | 429.5 | 172.7 | 2.49× faster |
| transpose | 16 × 64 | 244.3 | 98.2 | 2.49× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 16,437.5 | 6,604.1 | 2.49× faster |
| transpose | 1 × 3 | 243.0 | 97.6 | 2.49× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,717.3 | 3,500.2 | 2.49× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,506.4 | 3,013.6 | 2.49× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 581.1 | 233.2 | 2.49× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 601.9 | 241.6 | 2.49× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 774.7 | 310.9 | 2.49× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 673.8 | 270.3 | 2.49× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 581.1 | 233.1 | 2.49× faster |
| left shift | 3 elements | 259.5 | 104.0 | 2.49× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 583.0 | 233.7 | 2.49× faster |
| 3D vector component-wise division | pre-existing rows | 260.8 | 104.6 | 2.49× faster |
| 2D vector component-wise division | pre-existing rows | 259.5 | 104.0 | 2.50× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 601.3 | 240.7 | 2.50× faster |
| bitwise or | 3 elements | 259.1 | 103.7 | 2.50× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 10,878.4 | 4,354.4 | 2.50× faster |
| isnan | 3 elements | 248.5 | 99.5 | 2.50× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,892.1 | 2,757.9 | 2.50× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,882.1 | 2,753.7 | 2.50× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,796.9 | 718.7 | 2.50× faster |
| in-place add | 1,024 elements | 625.0 | 249.9 | 2.50× faster |
| in-place subtract | 1,024 elements | 625.0 | 249.9 | 2.50× faster |
| Output reuse: isnan | 8 × 3, float64 | 206.6 | 82.6 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,084.0 | 833.1 | 2.50× faster |
| in-place floor divide | 3 elements | 520.5 | 208.0 | 2.50× faster |
| isinf | 3 elements | 248.2 | 99.2 | 2.50× faster |
| Output reuse: negative | 8 × 3, float64 | 205.5 | 82.1 | 2.50× faster |
| isfinite | 3 elements | 246.4 | 98.3 | 2.51× faster |
| Arguments: full array fill | 8 × 3, float64 | 482.8 | 192.7 | 2.51× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 8,840.2 | 3,527.7 | 2.51× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,841.1 | 734.3 | 2.51× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 8,842.3 | 3,524.9 | 2.51× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 706.7 | 281.6 | 2.51× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,761.2 | 701.7 | 2.51× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 18,923.4 | 7,536.5 | 2.51× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,764.6 | 701.7 | 2.51× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 583.0 | 231.8 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 698.7 | 277.7 | 2.52× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 5,713.5 | 2,269.2 | 2.52× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 683.6 | 271.5 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 716.5 | 284.5 | 2.52× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 778.8 | 309.1 | 2.52× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 273,125.0 | 108,308.4 | 2.52× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 273,083.2 | 108,216.6 | 2.52× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 273,141.6 | 108,216.6 | 2.52× faster |
| diag | 32 elements | 879.5 | 348.4 | 2.52× faster |
| trunc | 3 elements | 252.5 | 100.0 | 2.53× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 273,291.6 | 108,233.4 | 2.53× faster |
| Output reuse: abs | 8 × 3, float64 | 209.5 | 82.9 | 2.53× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,775.8 | 702.5 | 2.53× faster |
| Output reuse: minimum | 512 × 3, float64 | 912.2 | 360.5 | 2.53× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,724.8 | 2,259.4 | 2.53× faster |
| integer divmod | 3 elements, int64 | 600.0 | 236.6 | 2.54× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,778.8 | 701.3 | 2.54× faster |
| Array protocol: pickle | 3 int64 elements | 2,828.5 | 1,114.9 | 2.54× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 675.1 | 265.9 | 2.54× faster |
| Output reuse: maximum | 512 × 3, float64 | 914.3 | 360.1 | 2.54× faster |
| where(condition): 2d | 512 × 2 | 4,433.3 | 1,745.9 | 2.54× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,883.8 | 3,498.5 | 2.54× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 586.9 | 231.1 | 2.54× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 9,406.3 | 3,701.4 | 2.54× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 594.9 | 234.0 | 2.54× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,767.1 | 695.0 | 2.54× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 675.5 | 265.6 | 2.54× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,783.8 | 701.2 | 2.54× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 589.8 | 231.8 | 2.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 724.1 | 284.2 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 433.9 | 170.3 | 2.55× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 12,273.0 | 4,812.5 | 2.55× faster |
| Output reuse: sign | 8 × 3, float64 | 212.3 | 83.2 | 2.55× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,762.1 | 690.8 | 2.55× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 591.3 | 231.8 | 2.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 709.5 | 278.0 | 2.55× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 592.1 | 231.8 | 2.55× faster |
| 3D vector subtraction | pre-existing rows | 267.2 | 104.6 | 2.56× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 669.8 | 262.1 | 2.56× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 29,691.6 | 11,616.8 | 2.56× faster |
| 2D vector subtraction | pre-existing rows | 266.5 | 104.2 | 2.56× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,982.6 | 1,947.9 | 2.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 592.4 | 231.4 | 2.56× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 581.2 | 226.9 | 2.56× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 444.8 | 173.4 | 2.56× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.2 | 246.4 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 738.3 | 287.8 | 2.57× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,777.1 | 692.1 | 2.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.8 | 246.7 | 2.57× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,618.1 | 90,930.4 | 2.57× faster |
| Output reuse: hypot | 8 × 3, float64 | 396.5 | 154.3 | 2.57× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 9,361.2 | 3,642.4 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.0 | 245.8 | 2.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 595.5 | 231.4 | 2.57× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 432,083.4 | 167,800.0 | 2.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.8 | 246.1 | 2.58× faster |
| Output reuse: ceil | 8 × 3, float64 | 204.5 | 79.4 | 2.58× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,877.5 | 1,505.1 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.8 | 245.4 | 2.58× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,780.4 | 690.4 | 2.58× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 625.7 | 242.5 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 690.4 | 267.6 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.8 | 245.8 | 2.58× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 685.1 | 265.1 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 691.1 | 267.4 | 2.58× faster |
| 2D vector addition | pre-existing rows | 268.4 | 103.8 | 2.58× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 685.9 | 265.3 | 2.59× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 394,433.2 | 152,533.2 | 2.59× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,732.7 | 91,131.6 | 2.59× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,705.0 | 91,088.3 | 2.59× faster |
| positive | 3 elements | 231.6 | 89.5 | 2.59× faster |
| Output reuse: trunc | 8 × 3, float64 | 208.4 | 80.5 | 2.59× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 9,368.1 | 3,618.1 | 2.59× faster |
| atleast 2d | 1,024 elements | 303.7 | 117.3 | 2.59× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 395,225.0 | 152,608.4 | 2.59× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 395,183.4 | 152,550.0 | 2.59× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,986.1 | 1,923.6 | 2.59× faster |
| atleast 2d | 3 elements | 304.9 | 117.5 | 2.59× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 877.2 | 338.0 | 2.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 974.0 | 375.0 | 2.60× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,283.4 | 494.1 | 2.60× faster |
| integer positive | 3 elements, int64 | 232.3 | 89.3 | 2.60× faster |
| in-place true divide | 3 elements | 541.0 | 208.0 | 2.60× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,787.0 | 687.1 | 2.60× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 396,858.2 | 152,566.6 | 2.60× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 433,075.0 | 166,433.4 | 2.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,210.9 | 3,539.7 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 747.2 | 287.1 | 2.60× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,369,983.4 | 526,308.4 | 2.60× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,915.4 | 1,504.2 | 2.60× faster |
| 3D vector addition | pre-existing rows | 270.6 | 103.9 | 2.60× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,791.4 | 687.6 | 2.61× faster |
| Output reuse: logical not | 8 × 3, float64 | 209.8 | 80.5 | 2.61× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 237,550.8 | 91,137.7 | 2.61× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,790.8 | 686.9 | 2.61× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,370,966.6 | 525,741.6 | 2.61× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,789.9 | 686.4 | 2.61× faster |
| empty like | 1,024 elements | 217.1 | 83.2 | 2.61× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,812.5 | 3,760.4 | 2.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,409.7 | 1,305.8 | 2.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 728.2 | 278.3 | 2.62× faster |
| 2D vector component-wise multiplication | pre-existing rows | 272.3 | 103.9 | 2.62× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 437,758.2 | 167,041.6 | 2.62× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,905.4 | 1,108.5 | 2.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,041.5 | 1,541.5 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,117.3 | 1,188.5 | 2.62× faster |
| 3D vector component-wise multiplication | pre-existing rows | 268.7 | 102.4 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,344.2 | 1,274.4 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,349.3 | 1,274.4 | 2.63× faster |
| Arguments: take clip | 8 × 3, float64 | 706.7 | 268.9 | 2.63× faster |
| operator.right shift | 3 elements | 267.5 | 101.5 | 2.63× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,743.0 | 3,697.9 | 2.63× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,306.2 | 495.4 | 2.64× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,779.6 | 674.6 | 2.64× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 26,706,784.7 | 10,122,430.5 | 2.64× faster |
| integer greater equal | 3 elements, int64 | 256.9 | 97.3 | 2.64× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,761.7 | 666.7 | 2.64× faster |
| integer greater | 3 elements, int64 | 257.3 | 97.4 | 2.64× faster |
| integer equal | 3 elements, int64 | 256.0 | 96.8 | 2.64× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,781.7 | 673.8 | 2.64× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,763.2 | 665.2 | 2.65× faster |
| integer not equal | 3 elements, int64 | 256.6 | 96.8 | 2.65× faster |
| integer less equal | 3 elements, int64 | 256.7 | 96.8 | 2.65× faster |
| result type | 1,024 elements | 134.4 | 50.7 | 2.65× faster |
| isscalar | 1,024 elements | 469.3 | 176.8 | 2.65× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 776.2 | 292.3 | 2.66× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,875.0 | 1,458.0 | 2.66× faster |
| result type | 3 elements | 134.8 | 50.7 | 2.66× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,056.0 | 2,652.9 | 2.66× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,799.2 | 675.4 | 2.66× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 249.9 | 2.66× faster |
| isscalar | 3 elements | 470.8 | 176.7 | 2.67× faster |
| in-place bitwise and | 1,024 elements | 666.9 | 250.1 | 2.67× faster |
| in-place left shift | 1,024 elements | 666.9 | 250.1 | 2.67× faster |
| in-place bitwise or | 1,024 elements | 667.1 | 250.1 | 2.67× faster |
| in-place right shift | 1,024 elements | 666.9 | 250.0 | 2.67× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 244,525.0 | 91,658.4 | 2.67× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,834.6 | 687.1 | 2.67× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,321.5 | 494.8 | 2.67× faster |
| random.uniform | 1,024 elements | 5,150.2 | 1,927.6 | 2.67× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,831.3 | 685.0 | 2.67× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 734,275.0 | 274,658.4 | 2.67× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,584.0 | 4,333.0 | 2.67× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,801.7 | 673.8 | 2.67× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,921.0 | 3,334.0 | 2.68× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,103.3 | 2,654.2 | 2.68× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 443,466.6 | 165,658.2 | 2.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,161.9 | 1,181.2 | 2.68× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 710.4 | 265.3 | 2.68× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,797.1 | 670.8 | 2.68× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,850.4 | 4,050.1 | 2.68× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,301.9 | 2,725.2 | 2.68× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,295.6 | 2,722.7 | 2.68× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 392.2 | 146.4 | 2.68× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 750.3 | 279.9 | 2.68× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 16,375.0 | 6,109.4 | 2.68× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 736,133.2 | 274,383.4 | 2.68× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,803.3 | 672.1 | 2.68× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 622.1 | 231.8 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 461.4 | 171.9 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,917.0 | 1,458.0 | 2.69× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,512.4 | 1,306.2 | 2.69× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,788.3 | 665.0 | 2.69× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 823.6 | 306.1 | 2.69× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,102.3 | 409.6 | 2.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,549.6 | 1,318.8 | 2.69× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,474.4 | 3,518.1 | 2.69× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,481,183.2 | 549,700.0 | 2.69× faster |
| arange | 3 elements | 258.7 | 96.0 | 2.70× faster |
| integer less | 3 elements, int64 | 261.2 | 96.9 | 2.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,483.7 | 3,517.1 | 2.70× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,924.0 | 1,454.6 | 2.70× faster |
| operator.xor | 3 elements | 271.6 | 100.7 | 2.70× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 936.3 | 347.0 | 2.70× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,823.8 | 675.8 | 2.70× faster |
| take | 1,024 elements | 2,909.6 | 1,078.1 | 2.70× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,324.4 | 861.3 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,391.6 | 515.4 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,390.7 | 514.6 | 2.70× faster |
| not equal | 3 elements | 264.2 | 97.7 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 691.4 | 255.7 | 2.70× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 464.8 | 171.9 | 2.70× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,870.8 | 691.7 | 2.70× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,792.1 | 662.5 | 2.71× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 628.9 | 232.4 | 2.71× faster |
| integer operator.subtract | 3 elements, int64 | 267.3 | 98.8 | 2.71× faster |
| operator.left shift | 3 elements | 273.2 | 101.0 | 2.71× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 392.9 | 145.1 | 2.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 629.1 | 232.3 | 2.71× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,490,841.6 | 550,416.8 | 2.71× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.0 | 231.4 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 723.3 | 266.9 | 2.71× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,794.2 | 662.1 | 2.71× faster |
| Arguments: diag offset | 512 × 3, float64 | 587.5 | 216.7 | 2.71× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,797.9 | 662.9 | 2.71× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 16,333.4 | 6,020.9 | 2.71× faster |
| greater equal | 3 elements | 264.4 | 97.4 | 2.71× faster |
| greater | 3 elements | 264.3 | 97.3 | 2.72× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 224,883.5 | 82,785.5 | 2.72× faster |
| sqrt | 3 elements | 227.2 | 83.6 | 2.72× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,844.2 | 677.9 | 2.72× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 27,380.2 | 10,062.5 | 2.72× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 27,385.5 | 10,062.5 | 2.72× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 631.3 | 231.9 | 2.72× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,733.2 | 636.7 | 2.72× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 631.3 | 231.8 | 2.72× faster |
| less | 3 elements | 264.1 | 96.9 | 2.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,159.0 | 1,159.0 | 2.73× faster |
| around.decimals | 3 elements | 1,465.1 | 537.3 | 2.73× faster |
| Arguments: isclose atol | 512 × 3, float64 | 10,675.0 | 3,912.5 | 2.73× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,971.7 | 1,455.5 | 2.73× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,845.4 | 676.3 | 2.73× faster |
| less equal | 3 elements | 264.5 | 96.9 | 2.73× faster |
| Output reuse: round | 512 × 3, float64 | 727.8 | 266.7 | 2.73× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 27,520.9 | 10,083.4 | 2.73× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,738.3 | 636.7 | 2.73× faster |
| integer operator.multiply | 3 elements, int64 | 270.6 | 99.1 | 2.73× faster |
| equal | 3 elements | 264.5 | 96.8 | 2.73× faster |
| round.decimals | 3 elements | 1,477.7 | 541.0 | 2.73× faster |
| nonzero | 1,024 elements | 2,345.7 | 858.2 | 2.73× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 13,360.5 | 4,887.5 | 2.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,571.3 | 1,306.3 | 2.73× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 9,371.6 | 3,427.1 | 2.73× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 27,531.2 | 10,067.6 | 2.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,349.3 | 1,224.6 | 2.73× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 279,975.0 | 102,300.0 | 2.74× faster |
| integer operator.add | 3 elements, int64 | 270.0 | 98.6 | 2.74× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.2 | 247.7 | 2.74× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,360.0 | 1,226.2 | 2.74× faster |
| integer operator.bitwise or | 3 elements, int64 | 272.2 | 99.3 | 2.74× faster |
| Arguments: diag offset | 8 × 3, float64 | 574.1 | 209.4 | 2.74× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,820.0 | 663.3 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 701.3 | 255.5 | 2.74× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,362.6 | 1,224.6 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.7 | 247.1 | 2.75× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,370.0 | 498.6 | 2.75× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 10,720.8 | 3,900.0 | 2.75× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,370.0 | 498.3 | 2.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.2 | 246.6 | 2.75× faster |
| Arguments: take wrap | 8 × 3, float64 | 722.9 | 262.5 | 2.75× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,906.3 | 1,054.7 | 2.76× faster |
| Contour: bound column add | 40 × 2, float64 | 341.0 | 123.8 | 2.76× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,761.6 | 1,001.9 | 2.76× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.4 | 246.4 | 2.76× faster |
| 3D vector absolute value | pre-existing rows | 230.3 | 83.5 | 2.76× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 280,808.4 | 101,808.2 | 2.76× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.2 | 98.7 | 2.76× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,479.5 | 4,145.5 | 2.77× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,535.4 | 82,489.8 | 2.77× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,543.7 | 8,496.9 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.0 | 246.1 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 712.4 | 257.0 | 2.77× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.7 | 245.4 | 2.77× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 233,192.2 | 84,059.8 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,347.3 | 1,205.9 | 2.78× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 229,898.6 | 82,817.1 | 2.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,347.7 | 1,205.7 | 2.78× faster |
| integer negative | 3 elements, int64 | 229.6 | 82.7 | 2.78× faster |
| copysign | 1,024 elements | 717.5 | 258.3 | 2.78× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,024.5 | 82,017.0 | 2.78× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,406.4 | 865.4 | 2.78× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,067.7 | 2,181.0 | 2.78× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,746.5 | 82,560.7 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,094.1 | 752.3 | 2.78× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,880.9 | 82,567.8 | 2.78× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,070.3 | 2,179.7 | 2.78× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 13,640.6 | 4,895.9 | 2.79× faster |
| negative | 3 elements | 231.8 | 83.2 | 2.79× faster |
| flip | 3 elements | 270.3 | 97.0 | 2.79× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,872.5 | 1,388.1 | 2.79× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 13,692.6 | 4,906.3 | 2.79× faster |
| normalize | 1,024 elements | 1,466.3 | 525.2 | 2.79× faster |
| bitwise not | 3 elements | 231.9 | 83.0 | 2.79× faster |
| diagonal | 1 × 3 | 390.3 | 139.7 | 2.79× faster |
| integer absolute | 3 elements, int64 | 230.2 | 82.4 | 2.79× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,010.0 | 2,508.5 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 744.1 | 266.3 | 2.79× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,834.8 | 656.4 | 2.80× faster |
| integer abs | 3 elements, int64 | 230.2 | 82.4 | 2.80× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 13,671.9 | 4,890.6 | 2.80× faster |
| hstack | 1,024 elements | 1,140.0 | 407.7 | 2.80× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,652.3 | 1,306.2 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 721.8 | 258.1 | 2.80× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,809.1 | 83,600.7 | 2.80× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 13,692.7 | 4,895.9 | 2.80× faster |
| full | 1,024 elements | 649.2 | 232.0 | 2.80× faster |
| bitwise invert | 3 elements | 232.3 | 83.0 | 2.80× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 13,645.9 | 4,875.0 | 2.80× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 13,625.0 | 4,864.6 | 2.80× faster |
| diagonal | 32 × 32 | 392.0 | 139.9 | 2.80× faster |
| flip | 1,024 elements | 270.3 | 96.5 | 2.80× faster |
| ix | 1,024 elements | 1,297.5 | 462.9 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 741.9 | 264.6 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 724.6 | 258.5 | 2.80× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 13,640.6 | 4,864.6 | 2.80× faster |
| invert | 3 elements | 232.8 | 83.0 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,351.7 | 1,195.0 | 2.80× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 13,661.5 | 4,869.8 | 2.81× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 235,611.0 | 83,927.3 | 2.81× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,052.9 | 2,511.7 | 2.81× faster |
| 2D vector absolute value | pre-existing rows | 230.4 | 82.0 | 2.81× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,717,608.4 | 611,308.2 | 2.81× faster |
| Output reuse: take | 512 × 3, float64 | 3,787.2 | 1,347.1 | 2.81× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,717,700.0 | 610,875.0 | 2.81× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,673.8 | 1,306.0 | 2.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 737.3 | 262.0 | 2.81× faster |
| floor | 3 elements | 233.8 | 83.1 | 2.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 721.4 | 256.2 | 2.82× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 861,383.4 | 305,716.6 | 2.82× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 232,493.4 | 82,487.5 | 2.82× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 862,675.0 | 305,966.6 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 760.6 | 269.7 | 2.82× faster |
| abs | 3 elements | 234.6 | 83.2 | 2.82× faster |
| logical not | 3 elements | 234.4 | 83.1 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 759.0 | 268.9 | 2.82× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,923.2 | 1,388.2 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 743.0 | 262.7 | 2.83× faster |
| diag | 3 elements | 649.6 | 229.6 | 2.83× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,187.5 | 773.0 | 2.83× faster |
| Arguments: full dtype | 512 × 3, int64 | 837.5 | 295.9 | 2.83× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,170.8 | 766.6 | 2.83× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 25,414.8 | 8,974.8 | 2.83× faster |
| absolute | 3 elements | 235.6 | 83.2 | 2.83× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 232,122.3 | 81,944.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 772.8 | 272.8 | 2.83× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 25,431.3 | 8,972.1 | 2.83× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 9,347.3 | 3,291.7 | 2.84× faster |
| Arguments: reshape copy | 8 × 3, float64 | 683.5 | 240.3 | 2.84× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 9,347.2 | 3,284.7 | 2.85× faster |
| ceil | 3 elements | 234.6 | 82.4 | 2.85× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 1,990.8 | 699.4 | 2.85× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 21,357.6 | 7,497.5 | 2.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.6 | 1,175.6 | 2.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 833.0 | 2.85× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 238,357.5 | 83,591.8 | 2.85× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,348.0 | 1,173.7 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,348.8 | 1,173.8 | 2.85× faster |
| repeat | 3 elements | 580.2 | 202.9 | 2.86× faster |
| sign | 3 elements | 235.8 | 82.5 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 781.7 | 273.1 | 2.86× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 443,400.0 | 154,900.0 | 2.86× faster |
| integer operator.not equal | 3 elements, int64 | 269.8 | 94.0 | 2.87× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 456,208.4 | 158,975.0 | 2.87× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 446,633.2 | 155,441.6 | 2.87× faster |
| integer operator.greater | 3 elements, int64 | 272.6 | 94.9 | 2.87× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 896.5 | 311.8 | 2.87× faster |
| integer operator.greater equal | 3 elements, int64 | 271.5 | 94.4 | 2.87× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 455,383.4 | 158,275.0 | 2.88× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,069.7 | 371.7 | 2.88× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,403.5 | 7,783.5 | 2.88× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 449,850.0 | 155,950.0 | 2.88× faster |
| integer operator.less equal | 3 elements, int64 | 271.5 | 94.1 | 2.89× faster |
| integer operator.equal | 3 elements, int64 | 271.1 | 93.9 | 2.89× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 166.0 | 2.89× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,180.0 | 41,249.1 | 2.89× faster |
| squeeze | 1 × 3 | 198.9 | 68.7 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,165.7 | 748.7 | 2.89× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 446,466.6 | 154,341.6 | 2.89× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,911.5 | 1,006.1 | 2.89× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,495.2 | 862.1 | 2.89× faster |
| Arguments: bincount weights | 512 elements | 1,629.1 | 562.5 | 2.90× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,326.1 | 41,167.7 | 2.90× faster |
| floor divide | 1,024 elements | 5,157.8 | 1,778.3 | 2.90× faster |
| Array method: prod | 3 elements | 453.6 | 156.4 | 2.90× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 56,612.1 | 19,467.0 | 2.91× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 9,354.2 | 3,215.3 | 2.91× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,746.2 | 598.4 | 2.92× faster |
| ix | 3 elements | 1,303.4 | 446.7 | 2.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 1,542.0 | 2.92× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 127,652.7 | 43,736.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 703.8 | 241.0 | 2.92× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,714.4 | 7,779.8 | 2.92× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 9,795.1 | 3,354.2 | 2.92× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 21,873.6 | 7,488.6 | 2.92× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,329.6 | 797.3 | 2.92× faster |
| Arguments: interp boundaries | 8 elements | 920.1 | 314.9 | 2.92× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 9,388.8 | 3,211.8 | 2.92× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 128,333.3 | 43,889.0 | 2.92× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,798.3 | 3,349.1 | 2.93× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,719.4 | 1,271.2 | 2.93× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,904.5 | 992.2 | 2.93× faster |
| integer operator.less | 3 elements, int64 | 275.7 | 94.0 | 2.93× faster |
| Arguments: eye dtype | 8 × 3, int64 | 714.7 | 243.8 | 2.93× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,916.4 | 1,335.6 | 2.93× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,515.2 | 6,655.3 | 2.93× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,244.0 | 9,969.8 | 2.93× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,252.7 | 9,972.5 | 2.93× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,503.8 | 6,643.9 | 2.94× faster |
| sign | 1,024 elements | 978.6 | 333.1 | 2.94× faster |
| flatnonzero | 1,024 elements | 2,589.2 | 879.2 | 2.95× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 27,411.5 | 9,307.2 | 2.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,516.6 | 1,193.4 | 2.95× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,698.8 | 2,612.5 | 2.95× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,409.6 | 817.3 | 2.95× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 810.8 | 275.0 | 2.95× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 744.6 | 252.4 | 2.95× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 11,737.5 | 3,979.1 | 2.95× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,254.1 | 425.0 | 2.95× faster |
| remainder | 1,024 elements | 5,224.2 | 1,770.2 | 2.95× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 269,691.8 | 91,383.2 | 2.95× faster |
| mod | 1,024 elements | 5,224.6 | 1,770.1 | 2.95× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,819.6 | 4,342.9 | 2.95× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 714.7 | 242.0 | 2.95× faster |
| Arguments: allclose atol | 512 × 3, float64 | 11,739.6 | 3,975.0 | 2.95× faster |
| Arguments: randint dtype | 512 Boolean elements | 2,881.3 | 975.0 | 2.96× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 313.4 | 106.0 | 2.96× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,116.1 | 715.7 | 2.96× faster |
| fliplr | 3 elements | 234.9 | 79.4 | 2.96× faster |
| fliplr | 1,024 elements | 235.4 | 79.5 | 2.96× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 244.9 | 82.6 | 2.96× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 27,927.0 | 9,416.7 | 2.97× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,579.9 | 869.9 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 688.0 | 231.9 | 2.97× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 28,062.5 | 9,458.4 | 2.97× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 50,014.5 | 16,851.2 | 2.97× faster |
| Array method: astype | 1,024 elements | 652.9 | 219.9 | 2.97× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,181.3 | 1,071.6 | 2.97× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,774.1 | 1,271.1 | 2.97× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 27,531.2 | 9,270.8 | 2.97× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 689.3 | 232.1 | 2.97× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 691.2 | 232.6 | 2.97× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,778.6 | 1,271.1 | 2.97× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,254.2 | 758.3 | 2.97× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,740.0 | 2,602.7 | 2.97× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,510.2 | 4,541.7 | 2.97× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,509.6 | 4,540.2 | 2.98× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 27,354.1 | 9,182.3 | 2.98× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,796.8 | 1,274.1 | 2.98× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 732.0 | 245.4 | 2.98× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,992.2 | 1,337.9 | 2.98× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 690.4 | 231.3 | 2.99× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,479.0 | 1,500.0 | 2.99× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,024.9 | 36,172.5 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 721.4 | 241.4 | 2.99× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 40,727.5 | 13,624.0 | 2.99× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,695.8 | 1,904.2 | 2.99× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,081.0 | 36,093.2 | 2.99× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.9 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.9 | 3.00× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,115.5 | 706.1 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 695.2 | 231.9 | 3.00× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 107,988.1 | 36,018.6 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 687.2 | 229.2 | 3.00× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 21,335.4 | 7,113.4 | 3.00× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 27,875.0 | 9,291.6 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,541.5 | 2,846.5 | 3.00× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 9,840.3 | 3,277.8 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 754.7 | 251.3 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 695.3 | 231.4 | 3.00× faster |
| repeat | 1,024 elements | 1,272.5 | 423.4 | 3.01× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,071.8 | 35,951.0 | 3.01× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,816.6 | 604.2 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 756.7 | 251.5 | 3.01× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| in-place add | 3 elements | 500.0 | 166.0 | 3.01× faster |
| in-place subtract | 3 elements | 500.0 | 166.0 | 3.01× faster |
| in-place bitwise and | 3 elements | 500.0 | 166.0 | 3.01× faster |
| in-place bitwise or | 3 elements | 500.0 | 166.0 | 3.01× faster |
| in-place left shift | 3 elements | 500.0 | 166.0 | 3.01× faster |
| in-place right shift | 3 elements | 500.0 | 166.0 | 3.01× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 27,114.6 | 9,000.0 | 3.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,550.1 | 1,178.1 | 3.01× faster |
| in-place multiply | 3 elements | 500.0 | 165.9 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 733.6 | 243.3 | 3.01× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 27,104.1 | 8,989.6 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 732.4 | 242.8 | 3.02× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,026.9 | 1,665.0 | 3.02× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,693.2 | 560.6 | 3.02× faster |
| bool | scalar 3 | 171.5 | 56.8 | 3.02× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 27,166.6 | 8,989.5 | 3.02× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 528.6 | 174.9 | 3.02× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,395.5 | 792.1 | 3.02× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,890.5 | 625.0 | 3.02× faster |
| where | 3 elements | 522.2 | 172.4 | 3.03× faster |
| 3D vector negation | pre-existing rows | 239.3 | 78.9 | 3.03× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,763.3 | 911.3 | 3.03× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 736.0 | 242.5 | 3.03× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,899.5 | 625.9 | 3.03× faster |
| Output reuse: clip | 512 × 3, float64 | 2,138.2 | 704.4 | 3.04× faster |
| Output reuse: floor divide | 8 × 3, float64 | 476.5 | 156.9 | 3.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,767.3 | 910.9 | 3.04× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 510.7 | 168.1 | 3.04× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,521.5 | 2,471.0 | 3.04× faster |
| Output reuse: remainder | 8 × 3, float64 | 476.7 | 156.5 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,083.0 | 4,292.0 | 3.05× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,929.8 | 3,583.7 | 3.05× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.9 | 169.7 | 3.05× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,057.2 | 1,655.8 | 3.05× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,539.0 | 2,464.6 | 3.06× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.0 | 708.0 | 3.06× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 517.0 | 169.0 | 3.06× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,356.8 | 1,423.5 | 3.06× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 708.0 | 3.06× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,887.9 | 616.4 | 3.06× faster |
| bool | scalar 1,024 | 171.7 | 56.0 | 3.06× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 658.5 | 214.8 | 3.07× faster |
| Output reuse: positive | 512 × 3, float64 | 732.0 | 238.7 | 3.07× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,691.9 | 2,831.7 | 3.07× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,468.8 | 1,129.2 | 3.07× faster |
| Array method: sum | 1,024 elements | 578.3 | 188.0 | 3.08× faster |
| integer operator.negative | 3 elements, int64 | 241.6 | 78.5 | 3.08× faster |
| broadcast arrays | 1,024 elements | 750.5 | 243.6 | 3.08× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 11,044.5 | 3,583.8 | 3.08× faster |
| 2D vector addition | indexed row, tuple as left operand | 523.6 | 169.8 | 3.08× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 675.9 | 218.7 | 3.09× faster |
| integer operator.invert | 3 elements, int64 | 243.4 | 78.8 | 3.09× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.3 | 168.0 | 3.09× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 522.1 | 168.8 | 3.09× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 542.4 | 175.1 | 3.10× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 521.7 | 168.2 | 3.10× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,459.0 | 792.0 | 3.10× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,033.3 | 1,619.4 | 3.11× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 22,126.0 | 7,113.2 | 3.11× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,795.9 | 1,220.1 | 3.11× faster |
| frombuffer.offset | 1,024 elements | 324.6 | 104.3 | 3.11× faster |
| 3D vector addition | indexed row, tuple as left operand | 547.3 | 175.8 | 3.11× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,816.9 | 1,224.8 | 3.12× faster |
| integer operator.absolute | 3 elements, int64 | 242.4 | 77.8 | 3.12× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 545.4 | 174.9 | 3.12× faster |
| positive | 1,024 elements | 632.5 | 202.8 | 3.12× faster |
| 2D vector addition | indexed row, tuple as right operand | 522.7 | 167.5 | 3.12× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,602.1 | 833.3 | 3.12× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 710.3 | 227.2 | 3.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,858.9 | 2,833.8 | 3.13× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,976.7 | 2,229.4 | 3.13× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 711.1 | 227.2 | 3.13× faster |
| amin | 1,024 elements | 913.0 | 291.6 | 3.13× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,050.4 | 1,293.4 | 3.13× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,411.5 | 769.9 | 3.13× faster |
| 2D vector negation | pre-existing rows | 241.4 | 77.1 | 3.13× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,031.2 | 329.1 | 3.13× faster |
| broadcast arrays | 3 elements | 759.9 | 242.5 | 3.13× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,708.4 | 1,183.4 | 3.13× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 448.4 | 143.0 | 3.14× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,502.0 | 797.7 | 3.14× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,825.9 | 1,219.3 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,208.0 | 4,208.1 | 3.14× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,833.6 | 1,221.1 | 3.14× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 544.5 | 173.3 | 3.14× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,112.8 | 1,309.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 687.5 | 218.7 | 3.14× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,412.2 | 767.3 | 3.14× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 303,539.6 | 96,491.8 | 3.15× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 943.7 | 300.0 | 3.15× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 624.2 | 198.4 | 3.15× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 21,388.4 | 6,798.1 | 3.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 545.6 | 173.4 | 3.15× faster |
| amax | 1,024 elements | 917.7 | 291.6 | 3.15× faster |
| random.rand | 3 elements | 366.9 | 116.6 | 3.15× faster |
| stack | 1,024 elements | 1,572.5 | 499.5 | 3.15× faster |
| diff | 1,024 elements | 1,327.9 | 421.4 | 3.15× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,063.8 | 1,606.6 | 3.15× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 303,566.1 | 96,297.5 | 3.15× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,039.9 | 1,281.3 | 3.15× faster |
| eye | 32 × 32 | 969.2 | 307.3 | 3.15× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,892.6 | 600.1 | 3.15× faster |
| 3D vector addition | indexed row, tuple as right operand | 545.8 | 172.9 | 3.16× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 625.6 | 198.2 | 3.16× faster |
| not equal | 1,024 elements | 673.9 | 213.5 | 3.16× faster |
| frombuffer.offset | 3 elements | 330.8 | 104.8 | 3.16× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,474.9 | 2,681.8 | 3.16× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,496.0 | 2,055.4 | 3.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,275.2 | 719.9 | 3.16× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,545.8 | 1,120.8 | 3.16× faster |
| less | 1,024 elements | 672.5 | 212.5 | 3.16× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 442.6 | 139.8 | 3.17× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 21,511.4 | 6,792.4 | 3.17× faster |
| greater | 1,024 elements | 674.4 | 212.9 | 3.17× faster |
| greater equal | 1,024 elements | 674.5 | 212.9 | 3.17× faster |
| equal | 1,024 elements | 673.3 | 212.5 | 3.17× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,924.4 | 5,024.8 | 3.17× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,940.2 | 5,028.1 | 3.17× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,105.9 | 1,295.1 | 3.17× faster |
| less equal | 1,024 elements | 673.5 | 212.4 | 3.17× faster |
| isclose | 1,024 elements | 9,693.9 | 3,055.6 | 3.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 990.6 | 312.2 | 3.17× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 41,986.0 | 13,222.3 | 3.18× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,027.9 | 41,246.2 | 3.18× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 550.8 | 173.3 | 3.18× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 27,694.3 | 8,708.3 | 3.18× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 305,453.2 | 96,042.1 | 3.18× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,896.5 | 596.2 | 3.18× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,969.4 | 41,171.0 | 3.18× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,423.5 | 2,019.0 | 3.18× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 633.9 | 199.2 | 3.18× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 305,569.6 | 95,949.8 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 667.1 | 3.19× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 667.0 | 3.19× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,583.3 | 810.8 | 3.19× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 634.8 | 199.2 | 3.19× faster |
| sort | 3 elements, non-monotonic | 536.0 | 168.1 | 3.19× faster |
| full like | 1,024 elements | 762.1 | 239.0 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 619.8 | 194.3 | 3.19× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 27,888.6 | 8,736.0 | 3.19× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 27,722.3 | 8,680.7 | 3.19× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 5,458.0 | 1,709.0 | 3.19× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 27,903.0 | 8,736.0 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 681.5 | 213.2 | 3.20× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 27,791.7 | 8,694.4 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,187.5 | 4,125.1 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 683.3 | 213.5 | 3.20× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 585.6 | 183.0 | 3.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 632.0 | 197.4 | 3.20× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,084.1 | 4,399.4 | 3.20× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 27,778.0 | 8,666.7 | 3.21× faster |
| linalg.norm | 1,024 elements | 817.8 | 255.0 | 3.21× faster |
| Arguments: ones dtype | 512 × 3, int64 | 841.7 | 262.5 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,937.5 | 916.0 | 3.21× faster |
| clip | 1,024 elements | 1,879.8 | 585.4 | 3.21× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,314.4 | 6,325.7 | 3.21× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 630.4 | 196.3 | 3.21× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 27,791.6 | 8,653.0 | 3.21× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 27,819.3 | 8,652.7 | 3.22× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,003.3 | 312.0 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,270.5 | 4,125.1 | 3.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 632.0 | 196.3 | 3.22× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 5,038.0 | 1,564.3 | 3.22× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 143,013.7 | 44,361.0 | 3.22× faster |
| Output reuse: take | 8 × 3, float64 | 958.9 | 297.4 | 3.22× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,408.3 | 746.8 | 3.22× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,412.8 | 746.8 | 3.23× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,412.8 | 746.8 | 3.23× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,409.0 | 745.5 | 3.23× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,119.5 | 655.4 | 3.23× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 140,319.3 | 43,375.0 | 3.24× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,405.8 | 743.6 | 3.24× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 143,569.7 | 44,347.0 | 3.24× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 144,375.0 | 44,583.3 | 3.24× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 541.0 | 167.0 | 3.24× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 628.6 | 194.0 | 3.24× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,409.6 | 743.0 | 3.24× faster |
| trace | 32 × 32 | 695.0 | 214.3 | 3.24× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,865.0 | 883.1 | 3.24× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,410.9 | 743.0 | 3.25× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 5,005.8 | 1,542.4 | 3.25× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,462.2 | 6,303.0 | 3.25× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,712.1 | 6,378.8 | 3.25× faster |
| Output reuse: any | 512 × 3, float64 | 4,027.4 | 1,240.1 | 3.25× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,416.0 | 743.6 | 3.25× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 22,078.9 | 6,795.2 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,167.0 | 666.9 | 3.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.1 | 833.1 | 3.25× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 10,684.6 | 3,285.7 | 3.25× faster |
| array | 1,024 elements | 20,030.2 | 6,152.2 | 3.26× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 827.0 | 254.0 | 3.26× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,012.5 | 617.8 | 3.26× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 80,652.7 | 24,722.0 | 3.26× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 22,198.2 | 6,802.8 | 3.26× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 21,402.6 | 6,555.7 | 3.26× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 79,736.0 | 24,416.7 | 3.27× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,562.9 | 784.4 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,285.6 | 698.7 | 3.27× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,844.6 | 6,371.3 | 3.27× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 659.2 | 201.5 | 3.27× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 79,764.0 | 24,375.0 | 3.27× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 10,791.6 | 3,297.7 | 3.27× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 79,861.0 | 24,403.0 | 3.27× faster |
| Arguments: take clip | 512 × 3, float64 | 4,472.9 | 1,366.7 | 3.27× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 10,892.9 | 3,327.3 | 3.27× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 79,764.0 | 24,361.3 | 3.27× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,884.6 | 880.8 | 3.27× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,006.5 | 307.2 | 3.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,729.5 | 833.0 | 3.28× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 10,785.7 | 3,291.6 | 3.28× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,578.2 | 786.5 | 3.28× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,887.0 | 575.6 | 3.28× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,120.8 | 646.2 | 3.28× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,037.7 | 1,230.1 | 3.28× faster |
| cumprod | 1,024 elements | 4,404.4 | 1,339.3 | 3.29× faster |
| trace | 1 × 3 | 691.2 | 209.9 | 3.29× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 5,070.2 | 1,539.5 | 3.29× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 42,055.3 | 12,764.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,333.0 | 708.0 | 3.30× faster |
| Arguments: full like array fill | 8 × 3, float64 | 582.2 | 176.7 | 3.30× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 10,886.9 | 3,303.6 | 3.30× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,333.5 | 708.0 | 3.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 10,672.6 | 3,238.1 | 3.30× faster |
| around | 1,024 elements | 808.7 | 245.1 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.1 | 833.0 | 3.30× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 542.0 | 3.31× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 436.5 | 131.9 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,895.5 | 875.1 | 3.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,208.0 | 666.9 | 3.31× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,878.6 | 3,889.9 | 3.31× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,548.6 | 41,206.1 | 3.31× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 444.2 | 134.0 | 3.32× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 10,803.6 | 3,256.0 | 3.32× faster |
| Array protocol: repr | 1,024 int64 elements | 14,098.3 | 4,248.3 | 3.32× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,460.5 | 440.1 | 3.32× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 907.9 | 273.5 | 3.32× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 6,672.9 | 2,010.2 | 3.32× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,354.5 | 709.0 | 3.32× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,602.3 | 41,134.9 | 3.32× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 627.1 | 188.8 | 3.32× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 4,043.7 | 1,216.3 | 3.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 812.5 | 3.33× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 22,864.6 | 6,859.4 | 3.33× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 10,767.9 | 3,226.3 | 3.34× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,799.2 | 838.3 | 3.34× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 6,718.8 | 2,012.1 | 3.34× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 22,932.2 | 6,864.6 | 3.34× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 23,093.7 | 6,911.5 | 3.34× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,354.8 | 1,600.6 | 3.35× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 22,984.4 | 6,869.7 | 3.35× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 953.1 | 284.8 | 3.35× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 918.1 | 274.2 | 3.35× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,285.7 | 1,279.8 | 3.35× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,127.0 | 1,232.1 | 3.35× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 22,890.6 | 6,828.1 | 3.35× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 708.0 | 3.35× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 461.7 | 137.6 | 3.35× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 23,052.1 | 6,869.9 | 3.36× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,315.5 | 1,285.7 | 3.36× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 22,927.0 | 6,828.1 | 3.36× faster |
| logical xor | 1,024 elements | 975.9 | 290.4 | 3.36× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,112.3 | 331.0 | 3.36× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 22,963.5 | 6,833.4 | 3.36× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,148.8 | 1,234.1 | 3.36× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 280,658.2 | 83,433.4 | 3.36× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 21,444.7 | 6,375.0 | 3.36× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,127.0 | 1,226.2 | 3.37× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,835.8 | 841.7 | 3.37× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 437.3 | 129.8 | 3.37× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 276,283.4 | 81,941.6 | 3.37× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,114.8 | 330.4 | 3.37× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,512.2 | 447.9 | 3.38× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,535.1 | 750.0 | 3.38× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 361,900.0 | 107,058.4 | 3.38× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,543.1 | 752.2 | 3.38× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,705.8 | 504.0 | 3.38× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,833.3 | 836.7 | 3.39× faster |
| Output reuse: fmin | 8 × 3, float64 | 358.5 | 105.8 | 3.39× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,885.3 | 556.3 | 3.39× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,715.2 | 505.7 | 3.39× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,154.8 | 1,224.2 | 3.39× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 9,835.3 | 2,895.0 | 3.40× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,928.3 | 567.0 | 3.40× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 9,762.0 | 2,870.0 | 3.40× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,367.5 | 402.0 | 3.40× faster |
| 2D vector addition | existing row, tuple as left operand | 452.1 | 132.9 | 3.40× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 948.3 | 278.8 | 3.40× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 3,422.4 | 1,005.8 | 3.40× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 452.3 | 132.8 | 3.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 3,426.9 | 1,005.1 | 3.41× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 450.4 | 131.9 | 3.42× faster |
| 2D vector subtraction | existing row, tuple as left operand | 450.3 | 131.8 | 3.42× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 67,069.3 | 19,625.0 | 3.42× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,719.8 | 502.9 | 3.42× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 463.1 | 135.4 | 3.42× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 67,055.7 | 19,597.4 | 3.42× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 67,250.0 | 19,652.7 | 3.42× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,897.8 | 554.6 | 3.42× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 11,132.0 | 3,250.0 | 3.43× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 68,236.0 | 19,916.7 | 3.43× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,519.9 | 1,611.1 | 3.43× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 67,222.0 | 19,611.3 | 3.43× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 67,250.0 | 19,611.0 | 3.43× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 67,027.7 | 19,541.7 | 3.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,702.8 | 496.4 | 3.43× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 446.8 | 130.2 | 3.43× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,519.1 | 442.7 | 3.43× faster |
| Arguments: full like shape | 512 × 3, float64 | 987.5 | 287.5 | 3.43× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 145.5 | 3.44× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 145.5 | 3.44× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,525.8 | 1,607.1 | 3.44× faster |
| 2D vector subtraction | existing row, tuple as right operand | 446.0 | 129.7 | 3.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 359.1 | 104.4 | 3.44× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 67,277.7 | 19,555.3 | 3.44× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,529.8 | 1,607.1 | 3.44× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,366.7 | 18,415.3 | 3.44× faster |
| Arguments: ones like shape | 512 × 3, float64 | 975.0 | 283.3 | 3.44× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,884.5 | 547.2 | 3.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,188.0 | 2,958.6 | 3.44× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,527.8 | 1,605.1 | 3.44× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,601.3 | 1,045.5 | 3.44× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,892.6 | 549.4 | 3.44× faster |
| allclose | 1,024 elements | 10,781.0 | 3,129.2 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,729.5 | 792.0 | 3.45× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,084.4 | 314.6 | 3.45× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 991.6 | 287.5 | 3.45× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,523.8 | 1,601.2 | 3.45× faster |
| rollaxis | 1 × 3 | 394.6 | 114.4 | 3.45× faster |
| 3D vector addition | existing row, tuple as left operand | 476.4 | 138.0 | 3.45× faster |
| rollaxis | 16 × 64 | 394.8 | 114.4 | 3.45× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,547.6 | 1,607.1 | 3.45× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,673.7 | 1,064.1 | 3.45× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 9,069.5 | 2,627.0 | 3.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,145.5 | 2,937.5 | 3.45× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,474.3 | 2,453.4 | 3.45× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 964.5 | 279.2 | 3.45× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 9,255.9 | 2,678.6 | 3.46× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,498.1 | 1,010.9 | 3.46× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,535.7 | 1,599.2 | 3.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 541.5 | 3.46× faster |
| 2D vector addition | existing row, tuple as right operand | 448.7 | 129.6 | 3.46× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,599.6 | 461.9 | 3.46× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,567.5 | 1,607.1 | 3.46× faster |
| Contour: multiply row | 31 × 3, float64 | 698.7 | 201.7 | 3.46× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 9,160.7 | 2,642.9 | 3.47× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,540.7 | 2,464.0 | 3.47× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,609.9 | 464.2 | 3.47× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,055.6 | 1,457.6 | 3.47× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,497.4 | 1,008.3 | 3.47× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 9,135.0 | 2,631.0 | 3.47× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,062.1 | 1,457.6 | 3.47× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 9,925.0 | 2,855.5 | 3.48× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,608.6 | 462.5 | 3.48× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,515.6 | 435.7 | 3.48× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,029.1 | 295.9 | 3.48× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,045.9 | 2,022.9 | 3.48× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 288,066.6 | 82,658.2 | 3.49× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,610.7 | 462.1 | 3.49× faster |
| copy | 3 elements | 301.8 | 86.6 | 3.49× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,106.5 | 317.3 | 3.49× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 471.9 | 135.3 | 3.49× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,523.7 | 1,010.2 | 3.49× faster |
| Contour: multiply row | 32 × 3, float64 | 706.0 | 202.1 | 3.49× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,522.4 | 1,007.7 | 3.50× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 9,051.6 | 2,589.3 | 3.50× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 929.0 | 265.6 | 3.50× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 632.5 | 180.8 | 3.50× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,900.8 | 543.4 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,062.5 | 875.0 | 3.50× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 5,021.2 | 1,434.2 | 3.50× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 6,166.6 | 1,761.4 | 3.50× faster |
| Output reuse: all | 512 × 3, float64 | 4,342.2 | 1,240.2 | 3.50× faster |
| in-place mod | 1,024 elements | 2,042.0 | 583.0 | 3.50× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.7 | 134.6 | 3.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 3,423.7 | 976.9 | 3.50× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 9,242.1 | 2,636.9 | 3.50× faster |
| 3D vector addition | existing row, tuple as right operand | 472.5 | 134.7 | 3.51× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,380.0 | 678.5 | 3.51× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 10,010.6 | 2,852.2 | 3.51× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,182.3 | 621.7 | 3.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 3,425.0 | 975.6 | 3.51× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 931.0 | 265.2 | 3.51× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 23,463.5 | 6,682.3 | 3.51× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 5,046.8 | 1,437.1 | 3.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 22,864.5 | 6,510.4 | 3.51× faster |
| Output reuse: divide | 8 × 3, float64 | 347.7 | 99.0 | 3.51× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,041.5 | 865.3 | 3.51× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 22,911.5 | 6,515.6 | 3.52× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,750.0 | 2,770.6 | 3.52× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 734.5 | 208.7 | 3.52× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 474.7 | 134.8 | 3.52× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 9,125.0 | 2,591.2 | 3.52× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 22,953.1 | 6,515.6 | 3.52× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,596.2 | 1,020.5 | 3.52× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,529.5 | 434.0 | 3.52× faster |
| array equiv | 3 elements | 935.4 | 265.2 | 3.53× faster |
| eye | 2 × 2 | 680.7 | 192.9 | 3.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,291.0 | 2,916.1 | 3.53× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 9,154.8 | 2,593.2 | 3.53× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,142.7 | 323.5 | 3.53× faster |
| Output reuse: maximum | 8 × 3, float64 | 362.1 | 102.5 | 3.53× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 737.5 | 208.7 | 3.53× faster |
| 3D vector subtraction | existing row, tuple as left operand | 476.1 | 134.7 | 3.53× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,740.3 | 3,886.5 | 3.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 542.0 | 3.54× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,845.5 | 804.4 | 3.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,504.5 | 990.4 | 3.54× faster |
| Output reuse: minimum | 8 × 3, float64 | 361.9 | 102.2 | 3.54× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,596.8 | 1,014.1 | 3.55× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 665,170.7 | 187,542.8 | 3.55× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 5,100.2 | 1,437.1 | 3.55× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 703.6 | 198.2 | 3.55× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,170,525.0 | 611,083.2 | 3.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 22,854.2 | 6,432.2 | 3.55× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 5,106.7 | 1,436.4 | 3.56× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,143.1 | 321.5 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 749.9 | 3.56× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,806.8 | 2,757.6 | 3.56× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,795.5 | 2,753.8 | 3.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 22,921.9 | 6,442.7 | 3.56× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,174,900.0 | 611,283.2 | 3.56× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 23,505.1 | 6,604.2 | 3.56× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,814.4 | 2,757.5 | 3.56× faster |
| round | 1,024 elements | 782.8 | 219.8 | 3.56× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 9,825.8 | 2,757.5 | 3.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,395.9 | 2,917.0 | 3.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 22,942.8 | 6,437.5 | 3.56× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,269.6 | 1,759.2 | 3.56× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,791.6 | 2,746.2 | 3.57× faster |
| Output reuse: copysign | 8 × 3, float64 | 351.1 | 98.4 | 3.57× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,494.9 | 979.5 | 3.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,124.9 | 875.0 | 3.57× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 997.9 | 279.2 | 3.57× faster |
| int64 | scalar 3 | 198.1 | 55.4 | 3.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,333.0 | 3,167.0 | 3.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,519.2 | 983.3 | 3.58× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,844.6 | 2,750.0 | 3.58× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,818.2 | 2,742.5 | 3.58× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 9,818.2 | 2,742.5 | 3.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,286.0 | 2,872.2 | 3.58× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,297.7 | 1,758.5 | 3.58× faster |
| intp | scalar 1,024 | 198.3 | 55.3 | 3.59× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 452.4 | 126.1 | 3.59× faster |
| logical and | 1,024 elements | 1,062.1 | 296.0 | 3.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,542.0 | 708.5 | 3.59× faster |
| logical or | 1,024 elements | 1,062.8 | 296.1 | 3.59× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 462.7 | 128.9 | 3.59× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,510.0 | 420.4 | 3.59× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,518.6 | 979.5 | 3.59× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,573.4 | 994.0 | 3.59× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,776.5 | 2,161.9 | 3.60× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 66,986.0 | 18,611.0 | 3.60× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,507.5 | 418.7 | 3.60× faster |
| Output reuse: add | 8 × 3, float64 | 354.4 | 98.4 | 3.60× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 569,073.0 | 157,911.7 | 3.60× faster |
| Arguments: full dtype | 8 × 3, int64 | 616.9 | 171.1 | 3.60× faster |
| Output reuse: subtract | 8 × 3, float64 | 354.1 | 98.2 | 3.60× faster |
| Array protocol: iter | 3 int64 elements | 422.8 | 117.3 | 3.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 67,236.3 | 18,652.6 | 3.60× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 67,041.7 | 18,597.3 | 3.60× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 750.1 | 208.0 | 3.61× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,495.0 | 414.6 | 3.61× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 66,930.4 | 18,541.7 | 3.61× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 67,180.7 | 18,611.0 | 3.61× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,525.4 | 422.5 | 3.61× faster |
| flatnonzero | 3 elements | 583.4 | 161.6 | 3.61× faster |
| Output reuse: multiply | 8 × 3, float64 | 354.6 | 98.1 | 3.61× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 963,650.0 | 266,558.4 | 3.62× faster |
| Contour: multiply row | 36 × 2, float64 | 699.0 | 193.3 | 3.62× faster |
| intp | scalar 3 | 198.5 | 54.9 | 3.62× faster |
| int64 | scalar 1,024 | 199.0 | 55.0 | 3.62× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 67,041.7 | 18,500.0 | 3.62× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,672.5 | 4,323.8 | 3.62× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,667.0 | 2,666.0 | 3.63× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 67,194.7 | 18,527.7 | 3.63× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 67,138.7 | 18,500.0 | 3.63× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,511.7 | 415.4 | 3.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,583.0 | 709.0 | 3.64× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,532.5 | 420.4 | 3.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,395.5 | 3,124.9 | 3.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,084.0 | 3,583.0 | 3.65× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,882.0 | 1,062.5 | 3.65× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 17,965.3 | 4,916.7 | 3.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,792.0 | 3,500.0 | 3.65× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 3,243.0 | 887.2 | 3.66× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,553.3 | 424.6 | 3.66× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,215.4 | 878.7 | 3.66× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,858.0 | 1,872.2 | 3.66× faster |
| Arguments: astype dtype | 512 × 3, float64 | 885.4 | 241.7 | 3.66× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 17,986.2 | 4,909.7 | 3.66× faster |
| Array method: max | 3 elements | 373.7 | 102.0 | 3.66× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 18,000.0 | 4,909.8 | 3.67× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 11,152.7 | 3,041.7 | 3.67× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,521.3 | 414.6 | 3.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,611.7 | 2,891.6 | 3.67× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 17,944.3 | 4,889.0 | 3.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,625.0 | 3,167.0 | 3.67× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,611.7 | 9,969.8 | 3.67× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 17,979.2 | 4,895.8 | 3.67× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 18,007.0 | 4,902.8 | 3.67× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 17,965.3 | 4,888.8 | 3.67× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,653.7 | 9,969.4 | 3.68× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.0 | 258.3 | 3.68× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,313.0 | 628.7 | 3.68× faster |
| Contour: multiply row | 40 × 2, float64 | 716.0 | 194.6 | 3.68× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,589.1 | 431.6 | 3.68× faster |
| Array method: min | 3 elements | 374.5 | 101.6 | 3.68× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,314.1 | 627.9 | 3.69× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 18,000.0 | 4,882.0 | 3.69× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,468.2 | 3,380.5 | 3.69× faster |
| unique: return index | 8 elements | 2,606.2 | 706.3 | 3.69× faster |
| Arguments: searchsorted right | 512 elements | 677.0 | 183.4 | 3.69× faster |
| array equiv | 1,024 elements | 1,382.1 | 374.4 | 3.69× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,587.5 | 429.8 | 3.69× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,899.1 | 1,867.6 | 3.69× faster |
| Output reuse: logical not | 512 × 3, float64 | 732.5 | 198.1 | 3.70× faster |
| Contour: assign row | 40 × 2, float64 | 166.5 | 45.0 | 3.70× faster |
| ones | 1,024 elements | 716.7 | 193.2 | 3.71× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,916.7 | 1,324.7 | 3.71× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,920.1 | 1,324.7 | 3.71× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,927.1 | 1,324.6 | 3.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,328.9 | 626.0 | 3.72× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,916.7 | 1,321.2 | 3.72× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,918.4 | 1,321.2 | 3.72× faster |
| array equal | 3 elements | 795.4 | 213.6 | 3.72× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 3,401.9 | 912.8 | 3.73× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,656.2 | 712.5 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,620.6 | 2,848.3 | 3.73× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,935.8 | 1,322.9 | 3.73× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 3,460.9 | 926.9 | 3.73× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,927.1 | 1,319.4 | 3.73× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,928.8 | 1,319.4 | 3.74× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,384.2 | 370.3 | 3.74× faster |
| Contour: multiply row | 47 × 2, float64 | 747.9 | 200.0 | 3.74× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,431.3 | 382.3 | 3.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,844.7 | 759.4 | 3.75× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 6,143.9 | 1,640.2 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,562.5 | 417.0 | 3.75× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.6 | 588.4 | 3.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,458.0 | 3,583.0 | 3.76× faster |
| Contour: multiply row | 48 × 2, float64 | 747.9 | 198.8 | 3.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,726.9 | 724.0 | 3.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,625.0 | 3,083.5 | 3.77× faster |
| identity | 32 × 32 | 1,201.3 | 318.4 | 3.77× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,220.5 | 588.5 | 3.77× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,555.6 | 676.9 | 3.78× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 18,076.5 | 4,784.8 | 3.78× faster |
| diff | 3 elements | 1,139.2 | 301.5 | 3.78× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,083.3 | 4,784.7 | 3.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 792.0 | 3.79× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,125.0 | 4,784.7 | 3.79× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,132.0 | 4,784.8 | 3.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,584.0 | 1,208.5 | 3.79× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,125.0 | 4,777.8 | 3.79× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 18,076.5 | 4,764.0 | 3.79× faster |
| Output reuse: copysign | 512 × 3, float64 | 935.6 | 246.6 | 3.79× faster |
| mean: empty rows | 10,000 elements | 6,199.2 | 1,633.4 | 3.80× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,750.0 | 987.5 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.5 | 417.0 | 3.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,292.0 | 3,500.0 | 3.80× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 3,464.1 | 911.5 | 3.80× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,941.7 | 1,300.0 | 3.80× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,138.8 | 4,770.8 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,437.5 | 1,166.9 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,760.4 | 987.5 | 3.81× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,152.8 | 4,763.8 | 3.81× faster |
| Arguments: full array fill | 512 × 3, float64 | 2,831.2 | 741.7 | 3.82× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 3,403.2 | 891.0 | 3.82× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,210.8 | 1,622.5 | 3.83× faster |
| Array method: sum | 3 elements | 382.1 | 99.8 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 750.1 | 3.83× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 814.5 | 212.5 | 3.83× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,037.4 | 792.1 | 3.83× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 991.7 | 258.4 | 3.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,041.9 | 792.0 | 3.84× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,562.1 | 666.7 | 3.84× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 13,100.0 | 3,408.3 | 3.84× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,783.7 | 4,365.4 | 3.84× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,333.3 | 5,022.9 | 3.85× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,348.4 | 610.0 | 3.85× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,343.1 | 5,022.7 | 3.85× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 645.5 | 3.87× faster |
| logical not | 1,024 elements | 637.8 | 164.5 | 3.88× faster |
| full | 3 elements | 498.9 | 128.6 | 3.88× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 9,255.9 | 2,386.9 | 3.88× faster |
| array equal | 1,024 elements | 1,247.3 | 321.6 | 3.88× faster |
| Output reuse: prod | 512 × 3, float64 | 3,693.4 | 952.1 | 3.88× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 9,065.5 | 2,335.3 | 3.88× faster |
| Output reuse: nanmin | 512 × 3, float64 | 6,943.6 | 1,786.9 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 750.1 | 3.89× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,901.0 | 744.8 | 3.90× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,645.9 | 679.1 | 3.90× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 9,146.8 | 2,347.2 | 3.90× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,906.3 | 745.7 | 3.90× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,904.5 | 744.8 | 3.90× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,212.1 | 567.2 | 3.90× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 823.7 | 211.1 | 3.90× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,901.0 | 743.1 | 3.90× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,905.4 | 743.9 | 3.91× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,899.3 | 742.2 | 3.91× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,899.3 | 742.2 | 3.91× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,904.5 | 743.1 | 3.91× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 9,065.5 | 2,317.5 | 3.91× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,057.8 | 1,292.4 | 3.91× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,154.2 | 1,060.5 | 3.92× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 9,164.7 | 2,339.3 | 3.92× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,063.6 | 1,290.9 | 3.92× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,626.3 | 1,178.7 | 3.92× faster |
| Arguments: argsort axis | 512 × 3, float64 | 38,216.6 | 9,733.3 | 3.93× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 843.1 | 214.7 | 3.93× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 9,234.1 | 2,349.2 | 3.93× faster |
| Output reuse: not equal | 512 × 3, float64 | 905.0 | 230.2 | 3.93× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 9,138.9 | 2,319.4 | 3.94× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,650.0 | 1,178.4 | 3.95× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 807.2 | 204.4 | 3.95× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 850.3 | 214.8 | 3.96× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 850.9 | 214.8 | 3.96× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,798.7 | 453.8 | 3.96× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 9,178.6 | 2,311.5 | 3.97× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,005.1 | 252.8 | 3.98× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 871.3 | 218.7 | 3.98× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 6,544.4 | 1,642.9 | 3.98× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,166.6 | 6,802.1 | 3.99× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,543.1 | 636.7 | 3.99× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,151.0 | 6,796.9 | 3.99× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,428.4 | 357.5 | 4.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,161.3 | 540.5 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,328.5 | 331.9 | 4.00× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 601.6 | 150.1 | 4.01× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,165.4 | 540.2 | 4.01× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,163.2 | 539.4 | 4.01× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,784.2 | 444.6 | 4.01× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 3,234.4 | 805.5 | 4.02× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,929.1 | 729.2 | 4.02× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,217.9 | 5,527.9 | 4.02× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,788.8 | 445.0 | 4.02× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,044.6 | 1,254.4 | 4.02× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,441.9 | 358.5 | 4.02× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 27,651.1 | 6,875.0 | 4.02× faster |
| vecdot | 3 elements | 499.1 | 124.1 | 4.02× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,946,583.4 | 483,600.0 | 4.03× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,545.3 | 632.3 | 4.03× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,786.7 | 443.8 | 4.03× faster |
| interp.unordered | 3 elements | 527.4 | 130.6 | 4.04× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 969,233.4 | 239,808.2 | 4.04× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,465.1 | 362.3 | 4.04× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 885.1 | 218.7 | 4.05× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 188,491.6 | 46,558.4 | 4.05× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 3,986.0 | 984.5 | 4.05× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 188,825.0 | 46,583.4 | 4.05× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 406.7 | 100.3 | 4.05× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,954.0 | 481.8 | 4.06× faster |
| Arguments: full like dtype | 8 × 3, int64 | 809.5 | 199.2 | 4.06× faster |
| interp | 3 elements | 530.4 | 130.4 | 4.07× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,348,916.6 | 331,600.0 | 4.07× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,619.9 | 398.1 | 4.07× faster |
| Output reuse: amax | 512 × 3, float64 | 6,442.1 | 1,581.0 | 4.07× faster |
| Arguments: index range | 8 × 3, float64 | 1,255.2 | 307.9 | 4.08× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,864.7 | 6,832.3 | 4.08× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,609.8 | 1,130.0 | 4.08× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 500.0 | 4.08× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 192,416.8 | 47,083.2 | 4.09× faster |
| 2D vector cross product | pre-existing rows | 299.8 | 73.3 | 4.09× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 450,150.0 | 110,000.0 | 4.09× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,184.6 | 11,038.4 | 4.09× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,108.6 | 270.8 | 4.09× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,600.0 | 1,366.6 | 4.10× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,135.4 | 520.8 | 4.10× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,573.4 | 871.0 | 4.10× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 775.6 | 189.0 | 4.10× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 193,550.0 | 47,108.4 | 4.11× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,118.2 | 6,113.5 | 4.11× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,290.8 | 314.0 | 4.11× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 760.3 | 184.9 | 4.11× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 761.4 | 184.7 | 4.12× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,453.1 | 9,286.5 | 4.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,208.4 | 533.3 | 4.14× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,510.4 | 9,296.9 | 4.14× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,052.8 | 254.1 | 4.14× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,713.6 | 9,333.2 | 4.15× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 27,645.9 | 6,661.4 | 4.15× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,127.0 | 512.5 | 4.15× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,688.9 | 1,128.9 | 4.15× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,291.7 | 9,447.9 | 4.16× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 6,818.5 | 1,635.0 | 4.17× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 3,867.1 | 927.1 | 4.17× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,034.3 | 1,206.1 | 4.17× faster |
| Output reuse: right shift | 8 × 3, int64 | 427.0 | 102.3 | 4.17× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 427.2 | 102.3 | 4.18× faster |
| Arguments: ones like shape | 8 × 3, float64 | 797.5 | 190.4 | 4.19× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,644.2 | 4,686.2 | 4.19× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 427.9 | 101.8 | 4.20× faster |
| Output reuse: left shift | 8 × 3, int64 | 428.0 | 101.8 | 4.21× faster |
| full like | 3 elements | 604.2 | 143.6 | 4.21× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,535.4 | 1,790.6 | 4.21× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 429.1 | 101.9 | 4.21× faster |
| cumsum | 1,024 elements | 4,400.0 | 1,043.2 | 4.22× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,200.0 | 520.9 | 4.22× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,021.5 | 241.8 | 4.22× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 792.0 | 187.5 | 4.22× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 276,816.6 | 65,500.0 | 4.23× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 276,458.4 | 65,383.2 | 4.23× faster |
| Output reuse: round | 8 × 3, float64 | 551.6 | 130.4 | 4.23× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 170,558.2 | 40,300.0 | 4.23× faster |
| Output reuse: greater | 512 × 3, float64 | 907.5 | 214.4 | 4.23× faster |
| Output reuse: less equal | 512 × 3, float64 | 905.8 | 213.5 | 4.24× faster |
| Output reuse: equal | 512 × 3, float64 | 906.0 | 213.3 | 4.25× faster |
| Output reuse: greater equal | 512 × 3, float64 | 907.9 | 213.6 | 4.25× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 169,775.0 | 39,941.8 | 4.25× faster |
| argwhere | 1,024 elements | 3,750.9 | 879.2 | 4.27× faster |
| Output reuse: nanmax | 512 × 3, float64 | 6,959.3 | 1,631.0 | 4.27× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 7,379.1 | 1,729.2 | 4.27× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,815.0 | 425.0 | 4.27× faster |
| Output reuse: less | 512 × 3, float64 | 910.5 | 213.1 | 4.27× faster |
| Output reuse: not equal | 8 × 3, float64 | 366.0 | 85.5 | 4.28× faster |
| Arguments: full like shape | 8 × 3, float64 | 804.6 | 187.9 | 4.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,371.0 | 320.2 | 4.28× faster |
| Array protocol: iter | 1,024 int64 elements | 19,875.4 | 4,636.1 | 4.29× faster |
| Output reuse: less equal | 8 × 3, float64 | 366.2 | 85.4 | 4.29× faster |
| Output reuse: greater equal | 8 × 3, float64 | 367.0 | 85.5 | 4.29× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 435,483.4 | 101,450.0 | 4.29× faster |
| Arguments: searchsorted right | 8 elements | 637.2 | 148.4 | 4.29× faster |
| argsort | 3 elements, non-monotonic | 738.3 | 172.0 | 4.29× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 175,047.9 | 40,766.7 | 4.29× faster |
| Output reuse: equal | 8 × 3, float64 | 365.0 | 85.0 | 4.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,802.7 | 652.7 | 4.29× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,390.8 | 1,487.9 | 4.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,791.5 | 417.0 | 4.30× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,808.4 | 420.8 | 4.30× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,789.2 | 416.2 | 4.30× faster |
| hstack | 3 elements | 828.2 | 192.6 | 4.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,803.7 | 651.2 | 4.31× faster |
| Output reuse: greater | 8 × 3, float64 | 367.8 | 85.4 | 4.31× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,647.9 | 847.1 | 4.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,477.4 | 806.4 | 4.31× faster |
| Output reuse: less | 8 × 3, float64 | 367.3 | 85.0 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,476.6 | 802.0 | 4.33× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,775.8 | 409.6 | 4.34× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,806.3 | 416.2 | 4.34× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 3,802.1 | 875.6 | 4.34× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,299.7 | 299.1 | 4.35× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,375.4 | 315.8 | 4.35× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 883,700.0 | 201,883.4 | 4.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,487.2 | 796.2 | 4.38× faster |
| identity | 2 × 2 | 909.3 | 207.6 | 4.38× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,380.8 | 315.0 | 4.38× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 283,966.8 | 64,766.6 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,833.1 | 417.0 | 4.40× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 917.0 | 208.5 | 4.40× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 851,091.6 | 193,500.0 | 4.40× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 851,208.4 | 193,475.0 | 4.40× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,858.3 | 1,100.0 | 4.42× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,088,416.8 | 246,000.0 | 4.42× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,088,900.0 | 245,991.6 | 4.43× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,713,125.0 | 386,908.4 | 4.43× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,713,191.6 | 386,791.6 | 4.43× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,375.0 | 310.4 | 4.43× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,180,400.0 | 491,633.4 | 4.44× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,181,425.0 | 491,850.0 | 4.44× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,387.9 | 8,200.6 | 4.44× faster |
| indices | 32 × 32 | 2,096.5 | 470.5 | 4.46× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 458.1 | 4.46× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,387.5 | 311.3 | 4.46× faster |
| ones like | 1,024 elements | 889.5 | 199.1 | 4.47× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,660.2 | 8,201.0 | 4.47× faster |
| stack | 3 elements | 1,233.7 | 276.0 | 4.47× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,658.3 | 370.9 | 4.47× faster |
| meshgrid | two 32-element vectors | 6,378.0 | 1,425.7 | 4.47× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 8,082.5 | 1,805.6 | 4.48× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,185.4 | 4,504.1 | 4.48× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 750.1 | 167.0 | 4.49× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,612.9 | 358.8 | 4.50× faster |
| take | 3 elements | 608.4 | 135.3 | 4.50× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 283,744.1 | 63,095.2 | 4.50× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 283,543.6 | 63,010.1 | 4.50× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 7,350.0 | 1,629.2 | 4.51× faster |
| ptp | 3 elements | 1,356.7 | 300.3 | 4.52× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,376,408.4 | 304,233.4 | 4.52× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 563,456.2 | 124,384.6 | 4.53× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,135.4 | 1,133.3 | 4.53× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,122.2 | 247.2 | 4.54× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 458.1 | 4.55× faster |
| Output reuse: amin | 512 × 3, float64 | 6,458.9 | 1,420.4 | 4.55× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 458.0 | 4.55× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 458.0 | 4.55× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,384,508.2 | 304,116.6 | 4.55× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,161.6 | 254.9 | 4.56× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,683.9 | 808.1 | 4.56× faster |
| interp.unordered | 1,024 elements | 53,186.0 | 11,663.7 | 4.56× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,692.6 | 809.6 | 4.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,691.6 | 370.8 | 4.56× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,021.8 | 442.5 | 4.57× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,166.8 | 911.9 | 4.57× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,432.7 | 6,433.1 | 4.58× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,446.9 | 971.9 | 4.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,020.8 | 441.7 | 4.58× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 54,222.3 | 11,847.4 | 4.58× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 54,166.7 | 11,833.3 | 4.58× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,450.2 | 6,433.3 | 4.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,829.9 | 836.3 | 4.58× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 54,264.0 | 11,847.0 | 4.58× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,913.5 | 1,727.1 | 4.58× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 54,180.7 | 11,819.6 | 4.58× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 285,706.5 | 62,249.5 | 4.59× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 54,250.0 | 11,819.3 | 4.59× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 54,194.7 | 11,805.6 | 4.59× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,798.0 | 391.6 | 4.59× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,881.2 | 627.4 | 4.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 417.0 | 4.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,884.4 | 627.0 | 4.60× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 54,152.7 | 11,763.7 | 4.60× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 54,222.3 | 11,777.7 | 4.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 479.5 | 4.60× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 286,915.4 | 62,287.9 | 4.61× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,486.3 | 973.4 | 4.61× faster |
| Arguments: ones dtype | 8 × 3, int64 | 622.9 | 135.1 | 4.61× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,066.7 | 447.9 | 4.61× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,357.1 | 4,191.7 | 4.62× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,895.5 | 626.6 | 4.62× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,400.0 | 4,191.7 | 4.63× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,698.0 | 366.6 | 4.63× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 321,636.0 | 69,103.7 | 4.65× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,488.0 | 319.5 | 4.66× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,494.1 | 535.2 | 4.66× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,108.4 | 237.5 | 4.67× faster |
| vector norm: ord=1, axis=0 | 8 elements | 956.3 | 204.2 | 4.68× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,270.5 | 1,124.9 | 4.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,125.0 | 666.9 | 4.69× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,761.4 | 1,867.5 | 4.69× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 284,425.0 | 60,575.0 | 4.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 417.0 | 4.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,058.3 | 437.5 | 4.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,008.6 | 426.1 | 4.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,520.5 | 958.5 | 4.72× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,036.5 | 855.5 | 4.72× faster |
| Output reuse: stack | 8 × 3, float64 | 1,455.7 | 308.4 | 4.72× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,493.7 | 527.8 | 4.72× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,417.5 | 3,474.8 | 4.72× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,776.5 | 1,856.1 | 4.73× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 791.0 | 167.1 | 4.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,541.0 | 959.0 | 4.74× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 52,861.3 | 11,152.7 | 4.74× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,127.9 | 1,081.9 | 4.74× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 792.0 | 167.1 | 4.74× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 791.5 | 166.9 | 4.74× faster |
| Output reuse: argmax | 8 × 3, float64 | 559.6 | 118.0 | 4.74× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,491.0 | 525.4 | 4.74× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,494.1 | 525.7 | 4.74× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 281,000.0 | 59,225.0 | 4.74× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,625.0 | 6,241.6 | 4.75× faster |
| Output reuse: argmin | 8 × 3, float64 | 558.8 | 117.5 | 4.76× faster |
| around | 3 elements | 614.8 | 129.3 | 4.76× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 288,308.4 | 60,575.0 | 4.76× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,323.5 | 907.9 | 4.76× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 17,904.0 | 3,752.9 | 4.77× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,144.7 | 1,078.2 | 4.77× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 53,416.7 | 11,194.3 | 4.77× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,187.6 | 458.0 | 4.78× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,666.9 | 767.5 | 4.78× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,303.3 | 900.6 | 4.78× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,843.7 | 3,307.3 | 4.79× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,630.6 | 3,258.1 | 4.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,678.1 | 766.2 | 4.80× faster |
| moveaxis | 16 × 64 | 1,571.9 | 327.4 | 4.80× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,089.2 | 1,058.5 | 4.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,208.1 | 666.9 | 4.81× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,090.7 | 1,057.8 | 4.81× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,265.8 | 678.1 | 4.82× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,108.3 | 437.5 | 4.82× faster |
| moveaxis | 1 × 3 | 1,578.9 | 327.5 | 4.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,209.0 | 458.0 | 4.82× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,449.8 | 1,337.3 | 4.82× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,293.4 | 268.0 | 4.83× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,251.3 | 673.8 | 4.83× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 35,510.0 | 7,354.6 | 4.83× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,463.0 | 923.1 | 4.83× faster |
| integer divide | 3 elements, int64 | 531.0 | 109.8 | 4.84× faster |
| tile | 1,024 elements | 1,906.1 | 393.9 | 4.84× faster |
| Arguments: fromiter count | 512 Python integers | 6,100.0 | 1,258.4 | 4.85× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 287,316.6 | 59,216.6 | 4.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,065.8 | 630.5 | 4.86× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,091.4 | 1,046.1 | 4.87× faster |
| integer true divide | 3 elements, int64 | 534.8 | 109.8 | 4.87× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 38,767.1 | 7,961.7 | 4.87× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 398,630.9 | 81,846.7 | 4.87× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,100.1 | 1,046.8 | 4.87× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,435.5 | 910.3 | 4.87× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,054.1 | 1,036.5 | 4.88× faster |
| broadcast shapes | 1,024 elements | 785.3 | 160.9 | 4.88× faster |
| rad2deg | 1,024 elements | 1,272.7 | 260.7 | 4.88× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,500.5 | 921.9 | 4.88× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,054.1 | 1,035.1 | 4.88× faster |
| degrees | 1,024 elements | 1,272.5 | 260.6 | 4.88× faster |
| radians | 1,024 elements | 1,270.6 | 259.6 | 4.89× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,632.1 | 333.3 | 4.90× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,225.0 | 250.0 | 4.90× faster |
| broadcast shapes | 3 elements | 788.4 | 160.5 | 4.91× faster |
| deg2rad | 1,024 elements | 1,271.4 | 258.7 | 4.92× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 8,962.3 | 1,819.4 | 4.93× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,643.2 | 738.0 | 4.94× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 8,974.2 | 1,817.5 | 4.94× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,644.9 | 737.6 | 4.94× faster |
| dot | 3 elements | 363.4 | 73.5 | 4.94× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 92,222.3 | 18,652.6 | 4.94× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,475.9 | 905.1 | 4.95× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 46,403.0 | 9,375.0 | 4.95× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,258.3 | 254.1 | 4.95× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,645.0 | 736.0 | 4.95× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,986.7 | 804.9 | 4.95× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 46,389.0 | 9,361.0 | 4.96× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 46,319.7 | 9,347.0 | 4.96× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 46,333.3 | 9,347.0 | 4.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,604.5 | 2,541.9 | 4.96× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,033.4 | 208.4 | 4.96× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,271.0 | 458.0 | 4.96× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 47,528.0 | 9,583.3 | 4.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,644.8 | 734.8 | 4.96× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 92,250.0 | 18,597.3 | 4.96× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 92,319.7 | 18,611.0 | 4.96× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 579.8 | 116.9 | 4.96× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 47,513.7 | 9,569.6 | 4.97× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,698.1 | 744.6 | 4.97× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 92,264.0 | 18,569.3 | 4.97× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 8,952.4 | 1,801.6 | 4.97× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,702.9 | 745.1 | 4.97× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 92,305.3 | 18,569.7 | 4.97× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 47,569.4 | 9,569.3 | 4.97× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 92,263.6 | 18,555.7 | 4.97× faster |
| 3D vector dot product | pre-existing rows | 365.8 | 73.6 | 4.97× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,295.9 | 6,091.7 | 4.97× faster |
| fromiter | 1,024 elements | 11,798.1 | 2,372.0 | 4.97× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 47,500.0 | 9,541.7 | 4.98× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 47,444.4 | 9,528.0 | 4.98× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 46,278.0 | 9,291.7 | 4.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,562.4 | 916.0 | 4.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,875.0 | 2,584.0 | 4.98× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 46,444.3 | 9,319.7 | 4.98× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 46,444.3 | 9,319.4 | 4.98× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 46,402.6 | 9,305.7 | 4.99× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 47,458.3 | 9,513.7 | 4.99× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 8,980.2 | 1,799.6 | 4.99× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 47,486.0 | 9,514.0 | 4.99× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 759,291.7 | 152,097.3 | 4.99× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,702.1 | 6,550.0 | 4.99× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 47,514.0 | 9,514.0 | 4.99× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 758,361.3 | 151,819.7 | 5.00× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 92,319.3 | 18,472.3 | 5.00× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,219.0 | 844.2 | 5.00× faster |
| zeros like | 1,024 elements | 811.1 | 162.2 | 5.00× faster |
| 2D vector dot product | pre-existing rows | 366.1 | 73.2 | 5.00× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,170.4 | 1,831.7 | 5.01× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,493.8 | 497.4 | 5.01× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,253.1 | 848.0 | 5.02× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 757,138.7 | 150,958.3 | 5.02× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,496.3 | 497.4 | 5.02× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 92,291.7 | 18,389.0 | 5.02× faster |
| zeros like: dtype=float | 512 elements | 816.7 | 162.5 | 5.03× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 756,430.6 | 150,500.0 | 5.03× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,383,766.8 | 274,875.0 | 5.03× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,384,550.0 | 274,975.0 | 5.04× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 765,722.4 | 151,930.7 | 5.04× faster |
| integer true divide | 1,024 elements, int64 | 1,589.6 | 315.2 | 5.04× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,146.0 | 2,604.5 | 5.05× faster |
| zeros like: dtype=int | 512 elements | 820.9 | 162.5 | 5.05× faster |
| integer divide | 1,024 elements, int64 | 1,592.0 | 315.1 | 5.05× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,779,341.6 | 549,908.4 | 5.05× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,784.9 | 5,492.9 | 5.06× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,619.2 | 715.4 | 5.06× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,781,208.2 | 549,466.6 | 5.06× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 757,722.3 | 149,236.0 | 5.08× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 6,779.0 | 1,334.8 | 5.08× faster |
| Output reuse: sum | 512 × 3, float64 | 4,070.9 | 801.6 | 5.08× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,333.0 | 458.9 | 5.08× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,250.0 | 2,604.5 | 5.09× faster |
| clip | 3 elements | 1,146.2 | 225.1 | 5.09× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,060.3 | 797.1 | 5.09× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 765,305.3 | 150,236.0 | 5.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.1 | 458.0 | 5.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,124.9 | 417.0 | 5.10× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,334.0 | 458.0 | 5.10× faster |
| Array method: any | 3 elements | 748.6 | 146.7 | 5.10× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 6,446.7 | 1,262.9 | 5.10× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 3,433.3 | 672.4 | 5.11× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 764,194.3 | 149,638.7 | 5.11× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,053.2 | 792.8 | 5.11× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 187,444.7 | 36,597.3 | 5.12× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 373,889.0 | 72,986.3 | 5.12× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 187,500.0 | 36,597.0 | 5.12× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 6,478.3 | 1,264.2 | 5.12× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 373,791.7 | 72,916.7 | 5.13× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 373,736.0 | 72,903.0 | 5.13× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 373,680.3 | 72,875.0 | 5.13× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 187,527.7 | 36,569.7 | 5.13× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,371.2 | 851.2 | 5.14× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 208,141.6 | 40,516.6 | 5.14× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,342.2 | 845.2 | 5.14× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 187,972.3 | 36,583.4 | 5.14× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 373,541.7 | 72,639.0 | 5.14× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,770.8 | 1,316.6 | 5.14× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 187,389.0 | 36,430.4 | 5.14× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,265.7 | 829.3 | 5.14× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 373,514.0 | 72,611.3 | 5.14× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 373,639.0 | 72,597.3 | 5.15× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 187,514.0 | 36,430.4 | 5.15× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 187,458.3 | 36,416.7 | 5.15× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,353.6 | 845.7 | 5.15× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 373,694.7 | 72,583.3 | 5.15× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,367.7 | 847.7 | 5.15× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 204,833.4 | 39,733.2 | 5.16× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 11,206.9 | 2,173.2 | 5.16× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 187,944.3 | 36,416.7 | 5.16× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,291.0 | 249.9 | 5.17× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 207,516.6 | 40,116.6 | 5.17× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,501.9 | 676.9 | 5.17× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,122.7 | 603.1 | 5.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.1 | 917.0 | 5.18× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,604.4 | 309.4 | 5.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,833.0 | 1,124.9 | 5.19× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,877.1 | 4,604.1 | 5.19× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,185.5 | 806.9 | 5.19× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 21,402.7 | 4,125.0 | 5.19× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,401.7 | 847.9 | 5.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,167.0 | 417.0 | 5.20× faster |
| inner | 3 elements | 478.0 | 92.0 | 5.20× faster |
| integer operator.true divide | 3 elements, int64 | 544.2 | 104.7 | 5.20× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,883.3 | 4,591.7 | 5.20× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 207,933.4 | 39,966.8 | 5.20× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,404.1 | 846.1 | 5.20× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 46,810.4 | 8,976.9 | 5.21× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 46,853.3 | 8,975.0 | 5.22× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,483.3 | 1,050.0 | 5.22× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,192.7 | 802.3 | 5.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,198.6 | 802.5 | 5.23× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,533.3 | 675.0 | 5.23× faster |
| Array method: all | 1,024 elements | 1,058.3 | 201.9 | 5.24× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 109,666.6 | 20,903.0 | 5.25× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,687.3 | 702.7 | 5.25× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 109,778.0 | 20,889.0 | 5.26× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,727.1 | 328.5 | 5.26× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,614.7 | 687.2 | 5.26× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,494.7 | 853.6 | 5.27× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,691.1 | 700.4 | 5.27× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 109,708.3 | 20,791.7 | 5.28× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 109,875.0 | 20,819.4 | 5.28× faster |
| round | 3 elements | 596.1 | 112.7 | 5.29× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,356.7 | 1,201.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 417.0 | 5.30× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,425.0 | 646.8 | 5.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 291.0 | 5.30× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 6,725.4 | 1,267.7 | 5.31× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,642.7 | 685.4 | 5.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,427.0 | 4,595.8 | 5.32× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,421.5 | 1,018.9 | 5.32× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,500.0 | 4,604.2 | 5.32× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,462.5 | 1,025.0 | 5.33× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,068.6 | 7,697.9 | 5.34× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,487.0 | 652.6 | 5.34× faster |
| meshgrid | two 3-element vectors | 5,816.6 | 1,088.4 | 5.34× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,500.6 | 654.5 | 5.35× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 112,027.7 | 20,875.0 | 5.37× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 111,986.3 | 20,861.0 | 5.37× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 199,378.2 | 37,136.6 | 5.37× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 6,789.2 | 1,264.4 | 5.37× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,524.4 | 655.8 | 5.37× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,609.5 | 857.5 | 5.38× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,608.2 | 299.2 | 5.38× faster |
| zeros like: dtype=bool | 8 elements | 716.7 | 133.3 | 5.38× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 111,903.0 | 20,805.7 | 5.38× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 111,916.6 | 20,805.4 | 5.38× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,570.8 | 291.7 | 5.38× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 6,493.4 | 1,205.4 | 5.39× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 25,528.0 | 4,736.0 | 5.39× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 200,299.0 | 37,116.9 | 5.40× faster |
| Arguments: split axis | 8 × 3, float64 | 3,547.0 | 656.5 | 5.40× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 6,472.2 | 1,197.4 | 5.41× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 352,625.0 | 65,194.3 | 5.41× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,012.2 | 741.4 | 5.41× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,960.9 | 362.0 | 5.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,582.9 | 292.0 | 5.42× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 24,646.7 | 4,542.1 | 5.43× faster |
| Arguments: split axis | 512 × 3, float64 | 3,629.1 | 668.7 | 5.43× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,539.6 | 283.4 | 5.43× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,657.9 | 673.0 | 5.44× faster |
| searchsorted | 3 elements | 574.5 | 105.6 | 5.44× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 24,692.5 | 4,539.6 | 5.44× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,588.7 | 49,735.5 | 5.44× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,657.2 | 672.2 | 5.44× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,500.0 | 1,010.5 | 5.44× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,660.1 | 672.4 | 5.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,125.1 | 1,125.0 | 5.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,125.0 | 1,125.0 | 5.44× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,654.9 | 670.8 | 5.45× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,255.7 | 781.0 | 5.45× faster |
| Output reuse: clip | 8 × 3, float64 | 1,152.6 | 211.5 | 5.45× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,648.0 | 49,638.4 | 5.45× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 25,541.7 | 4,680.7 | 5.46× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,667.4 | 49,581.5 | 5.46× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,589.9 | 291.1 | 5.46× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,818.2 | 49,772.7 | 5.46× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 47,486.0 | 8,694.6 | 5.46× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,116.6 | 204.2 | 5.47× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,287.5 | 4,610.4 | 5.48× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,388.0 | 799.6 | 5.49× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,148.0 | 4,579.2 | 5.49× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 917.0 | 166.9 | 5.49× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,749.2 | 318.3 | 5.49× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,812.5 | 875.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,375.0 | 249.9 | 5.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 333.0 | 5.50× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,417.3 | 802.3 | 5.51× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,382.9 | 795.2 | 5.51× faster |
| broadcast to | 1,024 elements | 1,390.6 | 252.0 | 5.52× faster |
| random.randint | 1,024 elements | 8,599.1 | 1,557.6 | 5.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,399.7 | 796.7 | 5.52× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,510.4 | 4,612.5 | 5.53× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 22,819.3 | 4,125.0 | 5.53× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,559.5 | 281.8 | 5.53× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,370.8 | 4,583.3 | 5.54× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,748.3 | 315.8 | 5.54× faster |
| Array method: mean | 1,024 elements | 1,402.4 | 253.0 | 5.54× faster |
| broadcast to | 3 elements | 1,402.4 | 252.8 | 5.55× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,854.5 | 875.0 | 5.55× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,423.9 | 795.6 | 5.56× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 354,591.8 | 63,758.4 | 5.56× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 176,513.6 | 31,736.0 | 5.56× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,645.8 | 295.8 | 5.56× faster |
| linspace: dtype=int64 | 512 samples | 3,758.4 | 675.0 | 5.57× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 11,152.8 | 2,000.0 | 5.58× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,883.7 | 695.7 | 5.58× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,885.4 | 695.9 | 5.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,417.0 | 791.0 | 5.58× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 72,341.4 | 12,952.2 | 5.59× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,633.4 | 291.7 | 5.60× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 21,403.0 | 3,819.4 | 5.60× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 176,444.6 | 31,486.3 | 5.60× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 353,625.0 | 63,041.7 | 5.61× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,422.8 | 966.0 | 5.61× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 42,041.7 | 7,472.0 | 5.63× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,780.3 | 2,446.8 | 5.63× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 47,458.3 | 8,416.7 | 5.64× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,681.9 | 652.7 | 5.64× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 925.0 | 5.64× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 88,666.6 | 15,680.6 | 5.65× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,324.3 | 764.5 | 5.66× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,134.2 | 200.0 | 5.67× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 11,826.3 | 2,083.3 | 5.68× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,196.2 | 738.6 | 5.68× faster |
| zeros like: dtype=int | 8 elements | 710.4 | 125.0 | 5.68× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 4,037.7 | 710.3 | 5.68× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,752.1 | 660.0 | 5.68× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 22,796.9 | 4,005.2 | 5.69× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,212.9 | 739.9 | 5.69× faster |
| zeros like: dtype=bool | 512 elements | 760.4 | 133.4 | 5.70× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 23,234.4 | 4,072.9 | 5.70× faster |
| unique: return counts | 512 elements | 7,466.6 | 1,308.4 | 5.71× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,723.1 | 652.4 | 5.71× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 22,760.4 | 3,984.4 | 5.71× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 22,805.3 | 3,986.3 | 5.72× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 42,055.7 | 7,347.0 | 5.72× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,667.0 | 291.0 | 5.73× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,229.5 | 737.9 | 5.73× faster |
| zeros like: dtype=float | 8 elements | 716.7 | 125.0 | 5.73× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 38,119.7 | 6,640.6 | 5.74× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 23,208.3 | 4,041.8 | 5.74× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,026.1 | 875.0 | 5.74× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 88,652.6 | 15,430.3 | 5.75× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 37,427.1 | 6,510.4 | 5.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 249.9 | 5.75× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 553.6 | 96.2 | 5.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,562.5 | 792.0 | 5.76× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 199,884.6 | 34,604.1 | 5.78× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 269,239.0 | 46,524.5 | 5.79× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,906.5 | 1,017.4 | 5.81× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 229.5 | 5.81× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,127.6 | 538.4 | 5.81× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 271,006.8 | 46,634.3 | 5.81× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,593.3 | 46,483.0 | 5.82× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 267,361.3 | 45,921.2 | 5.82× faster |
| 3D vector squared length | pre-existing rows | 381.5 | 65.5 | 5.82× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.1 | 250.1 | 5.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 249.9 | 5.83× faster |
| squared length | 3 elements | 381.8 | 65.4 | 5.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.1 | 249.9 | 5.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.9 | 249.9 | 5.84× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,726.6 | 467.1 | 5.84× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 249.9 | 5.84× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 249.9 | 5.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,662.8 | 626.6 | 5.85× faster |
| 2D vector squared length | pre-existing rows | 381.1 | 65.1 | 5.86× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,446.7 | 246.9 | 5.86× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,802.1 | 46,348.2 | 5.86× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 268,681.6 | 45,746.2 | 5.87× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 268,695.4 | 45,746.2 | 5.87× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 269,144.0 | 45,780.2 | 5.88× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 268,707.1 | 45,636.9 | 5.89× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 67,000.0 | 11,375.0 | 5.89× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,292.9 | 219.1 | 5.90× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 772.4 | 130.8 | 5.90× faster |
| Output reuse: mean | 512 × 3, float64 | 5,124.9 | 868.0 | 5.90× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,516.0 | 256.8 | 5.90× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 67,000.0 | 11,347.4 | 5.90× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,857.5 | 45,644.3 | 5.91× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 4,047.6 | 684.5 | 5.91× faster |
| argmax | 1,024 elements | 1,308.2 | 221.1 | 5.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.0 | 249.9 | 5.92× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 3,477.8 | 587.7 | 5.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 249.9 | 5.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 249.9 | 5.92× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,505.7 | 43,813.5 | 5.92× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,534.0 | 43,761.6 | 5.93× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,528.0 | 45,443.4 | 5.93× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,901.8 | 43,800.5 | 5.93× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 268,599.4 | 45,235.7 | 5.94× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 3,410.9 | 574.4 | 5.94× faster |
| array split | 1,024 elements | 3,488.9 | 587.2 | 5.94× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 308,091.6 | 51,833.4 | 5.94× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,169.0 | 43,764.3 | 5.94× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,571.8 | 264.0 | 5.95× faster |
| unique: return index | 512 elements | 13,668.8 | 2,295.8 | 5.95× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 691,382.5 | 116,120.9 | 5.95× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,689.5 | 283.4 | 5.96× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 11,180.5 | 1,875.0 | 5.96× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,294.7 | 216.9 | 5.97× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,258.6 | 545.2 | 5.98× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 209.0 | 5.98× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,573.4 | 597.2 | 5.98× faster |
| expand dims | 1,024 elements | 926.8 | 154.7 | 5.99× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,521.7 | 587.7 | 5.99× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 302,133.2 | 50,391.6 | 6.00× faster |
| fabs | 1,024 elements | 1,275.7 | 212.6 | 6.00× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 301,841.6 | 50,291.6 | 6.00× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 66,972.3 | 11,152.7 | 6.01× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 307,625.0 | 51,216.6 | 6.01× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 208.0 | 6.01× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,750.1 | 291.0 | 6.01× faster |
| expand dims | 3 elements | 928.4 | 154.4 | 6.01× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,513.2 | 417.4 | 6.02× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,287.6 | 545.9 | 6.02× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 67,041.6 | 11,125.0 | 6.03× faster |
| Arguments: flip axis | 512 × 3, float64 | 929.2 | 154.1 | 6.03× faster |
| split | 1,024 elements | 3,864.6 | 638.6 | 6.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,625.0 | 2,084.0 | 6.06× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,592.9 | 35,700.8 | 6.07× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 11,840.2 | 1,951.3 | 6.07× faster |
| sum | 1,024 elements | 1,042.6 | 171.8 | 6.07× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,471.8 | 35,637.4 | 6.07× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,496.0 | 35,584.2 | 6.08× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 22,819.3 | 3,750.0 | 6.09× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 6,194.4 | 1,017.3 | 6.09× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,611.3 | 35,564.4 | 6.09× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,333.5 | 875.0 | 6.10× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,832.0 | 791.6 | 6.10× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,619.6 | 755.1 | 6.12× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,832.5 | 789.8 | 6.12× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,923.4 | 965.7 | 6.13× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 25,569.7 | 4,166.7 | 6.14× faster |
| Output reuse: std | 512 × 3, float64 | 13,143.6 | 2,141.7 | 6.14× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,889.6 | 633.6 | 6.14× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,470.3 | 239.5 | 6.14× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 3,861.8 | 628.9 | 6.14× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 25,513.7 | 4,152.7 | 6.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,447.4 | 560.9 | 6.15× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 22,805.7 | 3,708.3 | 6.15× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,329.2 | 703.6 | 6.15× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,893.4 | 632.6 | 6.15× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 593,983.2 | 96,341.6 | 6.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.9 | 250.1 | 6.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 249.9 | 6.17× faster |
| Arguments: flip axis | 8 × 3, float64 | 903.7 | 146.5 | 6.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 229.6 | 6.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 229.5 | 6.17× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,875.0 | 2,084.1 | 6.18× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,291.0 | 209.0 | 6.18× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 209.0 | 6.18× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,619.9 | 262.2 | 6.18× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 209.0 | 6.18× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,793.1 | 451.8 | 6.18× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 209.0 | 6.18× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,058.8 | 494.6 | 6.18× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 176,527.7 | 28,528.0 | 6.19× faster |
| ones | 3 elements | 548.2 | 88.5 | 6.19× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,292.0 | 208.5 | 6.20× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,394.6 | 1,193.1 | 6.20× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,477.7 | 238.1 | 6.21× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,291.0 | 208.0 | 6.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,812.5 | 292.0 | 6.21× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 6,162.9 | 992.5 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 208.0 | 6.21× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,292.0 | 208.0 | 6.21× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,292.1 | 208.0 | 6.21× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 47,472.0 | 7,639.0 | 6.21× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 6,507.3 | 1,046.8 | 6.22× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,496.4 | 562.3 | 6.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,958.5 | 2,083.0 | 6.22× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,281.7 | 527.4 | 6.22× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 6,512.4 | 1,046.1 | 6.23× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 3,414.1 | 548.1 | 6.23× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,812.5 | 290.9 | 6.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,979.5 | 2,083.0 | 6.23× faster |
| integer operator.matmul | 3 elements, int64 | 496.4 | 79.6 | 6.24× faster |
| linspace: dtype=bool | 512 samples | 3,406.3 | 545.9 | 6.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,046.6 | 808.6 | 6.24× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 6,532.2 | 1,046.1 | 6.24× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 6,532.9 | 1,046.1 | 6.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,604.5 | 417.0 | 6.25× faster |
| Arguments: sort axis | 512 × 3, float64 | 54,166.7 | 8,666.7 | 6.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,556.8 | 568.8 | 6.25× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 88,666.6 | 14,180.4 | 6.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,049.4 | 806.7 | 6.26× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,479.0 | 875.0 | 6.26× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,437.5 | 229.5 | 6.26× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 352,264.0 | 56,222.4 | 6.27× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,687.6 | 747.6 | 6.27× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,312.5 | 209.1 | 6.28× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,833.5 | 292.0 | 6.28× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,312.5 | 209.0 | 6.28× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,884.0 | 33,870.4 | 6.29× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,397.0 | 1,017.4 | 6.29× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 88,639.0 | 14,097.4 | 6.29× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,620.5 | 257.7 | 6.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,458.5 | 709.0 | 6.29× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,849.8 | 33,845.6 | 6.29× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,348.0 | 373.0 | 6.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,312.5 | 208.5 | 6.30× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 47,486.0 | 7,541.7 | 6.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,667.5 | 264.6 | 6.30× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 8,942.7 | 1,416.7 | 6.31× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 258,789.9 | 40,995.4 | 6.31× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.5 | 266.0 | 6.32× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,741.6 | 750.0 | 6.32× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 7,633.0 | 1,206.9 | 6.32× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,674.0 | 264.6 | 6.33× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,349.9 | 529.6 | 6.33× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 258,912.7 | 40,919.7 | 6.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,375.0 | 375.0 | 6.33× faster |
| array split | 3 elements | 3,028.8 | 477.6 | 6.34× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,645.5 | 417.0 | 6.34× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,589.7 | 40,909.6 | 6.35× faster |
| linspace: dtype=int64 | 8 samples | 2,987.5 | 470.8 | 6.35× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,185.5 | 344.4 | 6.35× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,644.9 | 40,847.8 | 6.36× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,047,483.4 | 635,900.0 | 6.36× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,544.8 | 33,974.7 | 6.37× faster |
| split | 3 elements | 3,365.9 | 527.8 | 6.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,334.0 | 209.1 | 6.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 209.0 | 6.38× faster |
| Output reuse: var | 512 × 3, float64 | 12,648.5 | 1,981.8 | 6.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,334.0 | 209.0 | 6.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,334.0 | 209.0 | 6.38× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,627.2 | 33,925.9 | 6.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,233.4 | 33,233.6 | 6.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,395.6 | 375.0 | 6.39× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,379.7 | 528.8 | 6.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 257,898.6 | 40,345.3 | 6.39× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 208.5 | 6.39× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,188.3 | 185.9 | 6.39× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 258,878.3 | 40,480.0 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,666.0 | 729.5 | 6.40× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,960.9 | 306.4 | 6.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,403.8 | 531.6 | 6.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 208.0 | 6.41× faster |
| Output reuse: radians | 512 × 3, float64 | 1,681.1 | 262.3 | 6.41× faster |
| Output reuse: stack | 512 × 3, float64 | 5,981.6 | 933.2 | 6.41× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,333.5 | 208.0 | 6.41× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,333.5 | 208.0 | 6.41× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,333.9 | 208.0 | 6.41× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,334.0 | 208.0 | 6.41× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,176.5 | 33,062.5 | 6.42× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 258,997.2 | 40,350.3 | 6.42× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,717.3 | 423.2 | 6.42× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,616.9 | 33,270.3 | 6.42× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,667.1 | 33,271.9 | 6.42× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 258,735.5 | 40,287.6 | 6.42× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,032,616.6 | 316,300.0 | 6.43× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,412.0 | 530.9 | 6.43× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,776.1 | 33,254.0 | 6.43× faster |
| diagflat | 32 elements | 2,521.2 | 392.2 | 6.43× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,347.9 | 40,338.6 | 6.43× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 6,371.8 | 990.5 | 6.43× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,137.5 | 40,272.7 | 6.43× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 3,239.6 | 503.5 | 6.43× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 258,804.0 | 40,217.1 | 6.44× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,405.8 | 529.2 | 6.44× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,701.7 | 33,180.5 | 6.44× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,406.6 | 40,270.2 | 6.44× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 6,375.6 | 989.3 | 6.44× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 352,750.0 | 54,708.3 | 6.45× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,169.2 | 33,337.4 | 6.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 458.0 | 6.46× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,953.1 | 302.1 | 6.47× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,772.3 | 583.4 | 6.47× faster |
| isneginf | 1,024 elements | 1,156.1 | 178.7 | 6.47× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,412.5 | 2,070.8 | 6.48× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,179.5 | 33,214.4 | 6.48× faster |
| Arguments: std correction | 512 × 3, float64 | 13,497.9 | 2,083.4 | 6.48× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,415.3 | 990.1 | 6.48× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,354.0 | 209.0 | 6.48× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,604.2 | 2,097.9 | 6.48× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,327.4 | 975.5 | 6.49× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 328,633.4 | 50,587.1 | 6.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.1 | 500.0 | 6.50× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,502.8 | 692.7 | 6.50× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 328,781.9 | 50,531.6 | 6.51× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,565.5 | 547.6 | 6.51× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,354.5 | 208.0 | 6.51× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,444.5 | 989.5 | 6.51× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,210.9 | 185.9 | 6.51× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,704.1 | 1,950.0 | 6.51× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,895.5 | 290.9 | 6.52× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,358.2 | 975.1 | 6.52× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,827.1 | 433.4 | 6.52× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,837.5 | 740.9 | 6.53× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 229.5 | 6.54× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,139.7 | 633.2 | 6.54× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 6,174.2 | 943.2 | 6.55× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 305,741.6 | 46,633.4 | 6.56× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,398.7 | 975.2 | 6.56× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,406.9 | 975.7 | 6.57× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 310,750.0 | 47,300.0 | 6.57× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,872.3 | 741.4 | 6.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.1 | 209.0 | 6.58× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 195,112.7 | 29,624.0 | 6.59× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,375.1 | 208.5 | 6.60× faster |
| cross | 1,024 × 3 | 15,061.2 | 2,283.3 | 6.60× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 306,125.0 | 46,366.8 | 6.60× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 307,425.0 | 46,525.0 | 6.61× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| nanmax | 1,024 elements, finite/NaN | 1,684.7 | 254.8 | 6.61× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,761.3 | 416.9 | 6.62× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 8,974.0 | 1,354.1 | 6.63× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,404.0 | 965.9 | 6.63× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.9 | 458.0 | 6.64× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,339.9 | 802.5 | 6.65× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,515.4 | 377.9 | 6.66× faster |
| nanmin | 1,024 elements, finite/NaN | 1,693.8 | 254.4 | 6.66× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 176,472.3 | 26,500.0 | 6.66× faster |
| mean: empty rows | 576 elements | 3,432.4 | 515.3 | 6.66× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 6,180.5 | 927.1 | 6.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,422.5 | 512.5 | 6.68× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,632.8 | 244.2 | 6.69× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,322.6 | 197.8 | 6.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,427.1 | 512.0 | 6.69× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 10,859.6 | 1,622.5 | 6.69× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,395.5 | 208.5 | 6.69× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,569.8 | 682.7 | 6.69× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,576.1 | 682.9 | 6.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,395.5 | 208.0 | 6.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 208.0 | 6.71× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,969.2 | 442.3 | 6.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,136.6 | 616.1 | 6.71× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 459.0 | 6.72× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 198,972.7 | 29,620.6 | 6.72× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,468.4 | 516.3 | 6.72× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 229.5 | 6.72× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,207.7 | 179.7 | 6.72× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,535.1 | 228.0 | 6.73× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,291.6 | 1,820.8 | 6.75× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,116.6 | 1,941.6 | 6.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,104.6 | 459.0 | 6.76× faster |
| Arguments: var correction | 512 × 3, float64 | 13,002.1 | 1,920.8 | 6.77× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 209.0 | 6.77× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.1 | 209.0 | 6.77× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,197.6 | 176.8 | 6.78× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 209.0 | 6.78× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,416.0 | 209.0 | 6.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.1 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 209.0 | 6.78× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,213.7 | 179.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,113.4 | 311.5 | 6.78× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 3,239.6 | 477.4 | 6.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.5 | 208.5 | 6.79× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 208.5 | 6.79× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 208.5 | 6.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 208.5 | 6.80× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 208.5 | 6.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 208.5 | 6.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.5 | 6.80× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,975.0 | 1,908.3 | 6.80× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,535.1 | 225.7 | 6.80× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,964.2 | 5,576.9 | 6.81× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,545.8 | 520.8 | 6.81× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.9 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.9 | 208.0 | 6.81× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,693.0 | 395.2 | 6.81× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,284.9 | 188.5 | 6.81× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,690.1 | 394.7 | 6.82× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 11,833.3 | 1,736.2 | 6.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,305.5 | 484.7 | 6.82× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,289.3 | 189.0 | 6.82× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,614.6 | 5,072.1 | 6.82× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,514.6 | 1,833.3 | 6.83× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,788.4 | 408.1 | 6.83× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,133.6 | 604.5 | 6.84× faster |
| ones like | 3 elements | 730.0 | 106.7 | 6.84× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,195.6 | 174.3 | 6.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,145.5 | 458.0 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 291.0 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 291.0 | 6.87× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,112.1 | 9,757.7 | 6.88× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 11,812.5 | 1,715.2 | 6.89× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,437.5 | 208.5 | 6.89× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,625.0 | 1,250.0 | 6.90× faster |
| Arguments: index range | 512 × 3, float64 | 17,150.0 | 2,483.3 | 6.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.1 | 1,375.0 | 6.91× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,437.5 | 207.9 | 6.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,167.0 | 458.0 | 6.92× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,032.0 | 149.2 | 6.92× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,196.7 | 605.1 | 6.94× faster |
| argmin | 3 elements | 622.5 | 89.7 | 6.94× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,571.9 | 514.4 | 6.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,687.5 | 1,250.0 | 6.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,583.0 | 1,666.5 | 6.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,583.5 | 1,666.5 | 6.95× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,662.2 | 526.8 | 6.95× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,325.0 | 477.7 | 6.96× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 9,240.0 | 1,327.4 | 6.96× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,039.7 | 149.3 | 6.97× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,291.9 | 1,333.5 | 6.97× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 209.1 | 6.97× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 209.1 | 6.97× faster |
| matmul | 3 elements | 520.6 | 74.6 | 6.97× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,670.9 | 239.6 | 6.97× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,369.6 | 626.3 | 6.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,312.8 | 188.1 | 6.98× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.5 | 209.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 209.0 | 6.98× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 209.0 | 6.98× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.5 | 209.0 | 6.98× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,459.0 | 209.0 | 6.98× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 209.0 | 6.98× faster |
| Arguments: unique options | 512 elements | 20,310.4 | 2,908.4 | 6.98× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,917.0 | 417.0 | 7.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.9 | 208.5 | 7.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,667.0 | 1,667.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 208.0 | 7.01× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| argmax | 3 elements | 622.1 | 88.6 | 7.02× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,403.4 | 483.3 | 7.04× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 9,047.6 | 1,283.7 | 7.05× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 294,786.0 | 41,788.4 | 7.05× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 9,240.1 | 1,309.5 | 7.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,149.7 | 586.8 | 7.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.5 | 209.0 | 7.08× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 9,142.9 | 1,289.7 | 7.09× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,958.0 | 417.0 | 7.09× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 208.5 | 7.10× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,479.5 | 208.0 | 7.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,224.3 | 312.5 | 7.12× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 9,188.5 | 1,287.7 | 7.14× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,539,658.2 | 636,016.6 | 7.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,833.0 | 1,375.0 | 7.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,833.0 | 1,375.0 | 7.15× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,234.9 | 312.5 | 7.15× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,466.6 | 904.2 | 7.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,937.5 | 1,666.0 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 363,087.3 | 50,588.4 | 7.18× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,431.8 | 199.5 | 7.18× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 9,133.0 | 1,271.8 | 7.18× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 363,200.8 | 50,516.4 | 7.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,000.0 | 1,250.0 | 7.20× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 9,055.5 | 1,256.0 | 7.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,281,716.6 | 315,866.8 | 7.22× faster |
| linspace: endpoint=False | 512 samples | 2,650.0 | 366.7 | 7.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,514.8 | 486.3 | 7.23× faster |
| linspace | 1,024 elements | 2,972.0 | 410.9 | 7.23× faster |
| outer | 3 elements | 1,076.8 | 148.9 | 7.23× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 9,190.5 | 1,269.9 | 7.24× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,756.5 | 380.1 | 7.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,255.4 | 586.8 | 7.25× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,757.6 | 379.9 | 7.26× faster |
| linspace: retstep=True | 512 samples | 2,845.8 | 391.7 | 7.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,792.0 | 1,209.0 | 7.27× faster |
| linspace: dtype=bool | 8 samples | 2,758.4 | 379.2 | 7.27× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,545.8 | 212.5 | 7.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,463.4 | 476.1 | 7.27× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,046.9 | 830.2 | 7.28× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.0 | 417.0 | 7.29× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,148.6 | 568.5 | 7.30× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,031.1 | 141.0 | 7.31× faster |
| outer | 1,024 elements | 8,442.7 | 1,154.4 | 7.31× faster |
| logical and: int64 / float scalar | 576 elements | 1,026.4 | 140.2 | 7.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,291.5 | 1,541.0 | 7.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.1 | 249.9 | 7.33× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,644.9 | 1,584.7 | 7.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,502.4 | 476.6 | 7.35× faster |
| logical and: int64 / float scalar first | 576 elements | 1,029.4 | 139.9 | 7.36× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,500.0 | 1,562.5 | 7.36× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,577.3 | 484.4 | 7.39× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,293.5 | 175.1 | 7.39× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 208.5 | 7.39× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,530.9 | 477.2 | 7.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,993.8 | 539.7 | 7.40× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,850.0 | 250.0 | 7.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,508.3 | 473.6 | 7.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 208.0 | 7.41× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,502.1 | 741.7 | 7.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,029.8 | 543.1 | 7.42× faster |
| operator.matmul | 3 elements | 521.8 | 70.3 | 7.42× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,094.1 | 281.7 | 7.43× faster |
| Array method: all | 3 elements | 640.1 | 86.0 | 7.45× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,792.0 | 1,583.0 | 7.45× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,115.7 | 149.7 | 7.45× faster |
| coplanar: integer points | 10,000 elements | 83,787.7 | 11,214.0 | 7.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,562.5 | 209.0 | 7.48× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 200,069.3 | 26,736.2 | 7.48× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,046.2 | 540.4 | 7.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,874.9 | 1,583.9 | 7.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,510.6 | 468.1 | 7.50× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,383.6 | 451.1 | 7.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,683.3 | 224.3 | 7.51× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,119.2 | 149.1 | 7.51× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,254.1 | 300.0 | 7.51× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,180.6 | 5,075.0 | 7.52× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,094.2 | 145.3 | 7.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,996.7 | 529.3 | 7.55× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 6,184.1 | 816.0 | 7.58× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,727.2 | 29,646.5 | 7.58× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 8,963.5 | 1,182.2 | 7.58× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 195,822.1 | 25,778.5 | 7.60× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,821.9 | 29,539.9 | 7.61× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 66,902.6 | 8,777.7 | 7.62× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,776.0 | 363.6 | 7.63× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,437.5 | 450.0 | 7.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 66,944.3 | 8,763.7 | 7.64× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 67,194.3 | 8,791.7 | 7.64× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 67,152.7 | 8,777.6 | 7.65× faster |
| Array method: mean | 3 elements | 1,206.8 | 157.6 | 7.66× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 67,236.3 | 8,777.7 | 7.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,916.4 | 249.9 | 7.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 249.9 | 7.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,932.4 | 512.7 | 7.67× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,275.0 | 687.7 | 7.67× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 74,860.0 | 9,756.5 | 7.67× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 67,069.3 | 8,736.3 | 7.68× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 23,468.8 | 3,052.1 | 7.69× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,612.1 | 469.5 | 7.69× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,140.6 | 538.1 | 7.69× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,387.6 | 180.2 | 7.70× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 8,947.9 | 1,161.5 | 7.70× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,118.8 | 275.0 | 7.70× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 67,000.0 | 8,694.7 | 7.71× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 23,244.9 | 3,015.6 | 7.71× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 67,055.7 | 8,694.7 | 7.71× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 228,641.5 | 29,615.9 | 7.72× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 228,667.1 | 29,542.4 | 7.74× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 23,416.8 | 3,020.9 | 7.75× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 461,057.8 | 59,474.1 | 7.75× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 23,474.0 | 3,026.0 | 7.76× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,333.3 | 171.9 | 7.76× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 23,395.8 | 3,015.6 | 7.76× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 23,312.5 | 3,000.0 | 7.77× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,715.5 | 606.5 | 7.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 187.5 | 7.78× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 187.5 | 7.78× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,262.9 | 676.7 | 7.78× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,259.8 | 675.8 | 7.78× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,275.0 | 677.1 | 7.79× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 6,170.2 | 791.7 | 7.79× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 23,359.4 | 2,994.7 | 7.80× faster |
| Array protocol: contains | 1,024 int64 elements | 1,168.3 | 149.7 | 7.80× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,211.0 | 538.4 | 7.82× faster |
| all | 1,024 elements | 1,465.1 | 187.3 | 7.82× faster |
| logical and: int64 / int scalar | 576 elements | 1,104.2 | 140.9 | 7.83× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,734.5 | 476.6 | 7.84× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 49,998.0 | 6,366.7 | 7.85× faster |
| logical and: int64 / int scalar first | 576 elements | 1,103.7 | 140.5 | 7.85× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 23,401.0 | 2,979.1 | 7.85× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 397,513.1 | 50,560.7 | 7.86× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,341.7 | 425.0 | 7.86× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,719.2 | 218.5 | 7.87× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 397,567.6 | 50,497.3 | 7.87× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,234.7 | 4,218.6 | 7.88× faster |
| Array method: any | 1,024 elements | 1,144.5 | 145.2 | 7.88× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 293,969.7 | 37,195.9 | 7.90× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 200,792.0 | 25,388.0 | 7.91× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,198.0 | 2,677.1 | 7.92× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 197,649.2 | 24,938.8 | 7.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,934.2 | 496.1 | 7.93× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 295,270.1 | 37,206.4 | 7.94× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,794.1 | 477.8 | 7.94× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,861.0 | 485.7 | 7.95× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 197,764.4 | 24,872.5 | 7.95× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 295,189.5 | 37,117.3 | 7.95× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 295,921.5 | 37,176.6 | 7.96× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 199,011.9 | 24,988.1 | 7.96× faster |
| cumsum | 3 elements | 831.1 | 104.2 | 7.98× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,667.0 | 208.5 | 7.99× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 199,868.6 | 24,963.1 | 8.01× faster |
| argmin | 1,024 elements | 1,309.2 | 163.4 | 8.01× faster |
| linspace: endpoint=False | 8 samples | 2,216.7 | 275.0 | 8.06× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,001.8 | 494.8 | 8.09× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,010.4 | 494.8 | 8.11× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,668.7 | 945.8 | 8.11× faster |
| diagflat | 3 elements | 2,242.4 | 276.5 | 8.11× faster |
| Arguments: interp period | 8 elements | 5,407.8 | 666.0 | 8.12× faster |
| isneginf | 3 elements | 819.7 | 100.9 | 8.12× faster |
| sum | 16,384 values, packed bool | 4,789.6 | 588.7 | 8.14× faster |
| linspace: dtype=float64 | 512 samples | 3,018.7 | 370.9 | 8.14× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,235.1 | 18,693.5 | 8.14× faster |
| squared distance | 3 elements | 624.7 | 76.7 | 8.14× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,353.4 | 18,677.8 | 8.16× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 10,637.0 | 1,303.6 | 8.16× faster |
| 3D vector squared distance | pre-existing rows | 627.1 | 76.8 | 8.16× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,934.0 | 604.2 | 8.17× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,816.7 | 467.1 | 8.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 208.5 | 8.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,332.0 | 527.8 | 8.21× faster |
| random.uniform | 3 elements | 1,130.9 | 137.4 | 8.23× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,952.7 | 599.6 | 8.26× faster |
| linspace: retstep=True | 8 samples | 2,418.7 | 291.6 | 8.29× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,011.4 | 603.9 | 8.30× faster |
| Arguments: unique equal nan | 8 elements | 4,283.1 | 515.6 | 8.31× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,395.8 | 3,295.9 | 8.31× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,913.9 | 349.7 | 8.33× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,627.0 | 3,075.0 | 8.33× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 278,129.6 | 33,370.4 | 8.33× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 278,228.1 | 33,282.6 | 8.36× faster |
| mean | 1,024 elements | 1,552.8 | 185.5 | 8.37× faster |
| isposinf | 1,024 elements | 1,497.5 | 178.9 | 8.37× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,082.4 | 606.9 | 8.37× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,227.0 | 3,250.0 | 8.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,954.6 | 472.0 | 8.38× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 279,425.5 | 33,338.1 | 8.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 208.5 | 8.39× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,927.1 | 467.4 | 8.40× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 279,648.6 | 33,259.8 | 8.41× faster |
| 2D vector squared distance | pre-existing rows | 624.8 | 74.3 | 8.41× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 10,636.9 | 1,262.0 | 8.43× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,066.3 | 245.1 | 8.43× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,537.5 | 300.0 | 8.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 249.9 | 8.50× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,620.9 | 3,600.0 | 8.51× faster |
| Arguments: unique options | 8 elements | 7,537.8 | 885.6 | 8.51× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,012.5 | 3,054.2 | 8.52× faster |
| prod | 3 elements | 847.2 | 99.3 | 8.53× faster |
| unique: axis=0, return counts | 512 × 2 | 128,950.0 | 15,085.4 | 8.55× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,158.4 | 3,291.7 | 8.55× faster |
| Output reuse: all | 8 × 3, float64 | 1,090.0 | 127.2 | 8.57× faster |
| zeros like | 3 elements | 646.7 | 75.4 | 8.57× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,145.5 | 249.9 | 8.58× faster |
| roll | 1,024 elements | 3,489.5 | 406.3 | 8.59× faster |
| linalg.det | 3 × 3 | 1,397.4 | 162.5 | 8.60× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,677.9 | 659.8 | 8.61× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,372.9 | 3,058.3 | 8.62× faster |
| Output reuse: isneginf | 8 × 3, float64 | 762.9 | 88.4 | 8.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 332.9 | 8.63× faster |
| determinant | 3 × 3 | 1,404.2 | 162.6 | 8.64× faster |
| indices | 2 × 2 | 1,548.3 | 179.2 | 8.64× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,795.4 | 669.4 | 8.66× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 250.1 | 8.67× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,135.4 | 3,245.8 | 8.67× faster |
| Output reuse: any | 8 × 3, float64 | 1,099.8 | 126.8 | 8.68× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,623.3 | 186.9 | 8.69× faster |
| Output reuse: logical and | 8 × 3, float64 | 873.2 | 100.5 | 8.69× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,787.5 | 666.0 | 8.69× faster |
| Output reuse: prod | 8 × 3, float64 | 1,058.5 | 121.7 | 8.70× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,251.9 | 602.8 | 8.71× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,778.3 | 663.1 | 8.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,491.7 | 170.9 | 8.73× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,764.7 | 201.5 | 8.76× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,279.1 | 3,568.7 | 8.76× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,602.0 | 3,031.3 | 8.78× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 7,083.3 | 806.3 | 8.78× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,760.6 | 541.9 | 8.79× faster |
| interp.periodic | 3 elements | 5,424.5 | 617.4 | 8.79× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,400.0 | 272.9 | 8.79× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,937.6 | 446.0 | 8.83× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,978.3 | 337.1 | 8.84× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,410.6 | 499.0 | 8.84× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,479.0 | 959.0 | 8.84× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,411.6 | 498.7 | 8.85× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,048.1 | 231.5 | 8.85× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,753.9 | 197.9 | 8.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,854.5 | 209.0 | 8.87× faster |
| Output reuse: sum | 8 × 3, float64 | 1,089.9 | 122.7 | 8.88× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 6,535.6 | 735.2 | 8.89× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 6,560.4 | 737.1 | 8.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,854.0 | 208.0 | 8.91× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,193.7 | 245.8 | 8.92× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 171,437.7 | 19,145.8 | 8.95× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 208.0 | 9.01× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,963.5 | 217.8 | 9.01× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 1,894.8 | 210.0 | 9.02× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,852.2 | 536.9 | 9.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,666.0 | 958.0 | 9.05× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,468.0 | 603.0 | 9.07× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 334.0 | 9.11× faster |
| unique: axis=0, return index | 512 × 2 | 136,929.2 | 15,031.2 | 9.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,417.0 | 375.0 | 9.11× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,895.5 | 208.0 | 9.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,416.6 | 375.0 | 9.11× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,896.0 | 208.0 | 9.11× faster |
| Output reuse: logical xor | 8 × 3, float64 | 884.1 | 96.8 | 9.14× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,908.9 | 536.6 | 9.15× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,444.9 | 595.0 | 9.15× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,012.6 | 547.6 | 9.15× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,091.8 | 555.5 | 9.17× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 200,257.4 | 21,821.8 | 9.18× faster |
| tile | 3 elements | 1,649.5 | 179.3 | 9.20× faster |
| Output reuse: amax | 8 × 3, float64 | 1,150.4 | 124.4 | 9.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 332.9 | 9.26× faster |
| linspace: dtype=float64 | 8 samples | 2,587.5 | 279.1 | 9.27× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 6,787.9 | 731.7 | 9.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 291.5 | 9.29× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,056.8 | 757.5 | 9.32× faster |
| distance | 3 elements | 961.7 | 103.1 | 9.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,937.5 | 958.1 | 9.33× faster |
| cumprod | 3 elements | 813.2 | 87.1 | 9.34× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 6,867.5 | 734.6 | 9.35× faster |
| 3D vector distance | pre-existing rows | 966.0 | 103.2 | 9.36× faster |
| Output reuse: logical or | 8 × 3, float64 | 874.8 | 93.0 | 9.40× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 144,325.1 | 15,343.7 | 9.41× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 184,750.6 | 19,563.6 | 9.44× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,737.5 | 3,570.9 | 9.45× faster |
| Output reuse: amin | 8 × 3, float64 | 1,151.3 | 121.7 | 9.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,125.0 | 958.1 | 9.52× faster |
| amin | 3 elements | 826.2 | 86.7 | 9.53× faster |
| amax | 3 elements | 826.1 | 86.4 | 9.57× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,256.4 | 549.5 | 9.57× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 220,843.5 | 23,071.9 | 9.57× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,684.0 | 175.6 | 9.59× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,253.6 | 130.6 | 9.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,207.9 | 334.0 | 9.60× faster |
| 2D vector distance | pre-existing rows | 965.8 | 100.1 | 9.64× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 59,394.4 | 6,151.0 | 9.66× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 27,694.7 | 2,861.0 | 9.68× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 200,494.4 | 20,620.2 | 9.72× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 223,934.0 | 22,975.9 | 9.75× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 195,141.8 | 19,832.0 | 9.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,520.5 | 459.0 | 9.85× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,882.6 | 595.5 | 9.88× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,387.8 | 543.3 | 9.92× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,473.6 | 551.1 | 9.93× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,041.6 | 708.4 | 9.94× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,562.5 | 458.9 | 9.94× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 194,960.0 | 19,542.0 | 9.98× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,109.6 | 712.1 | 9.98× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 27,736.0 | 2,777.7 | 9.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 250.1 | 10.00× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,732.7 | 172.7 | 10.03× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 197,369.9 | 19,637.2 | 10.05× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,395.9 | 932.3 | 10.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,374.5 | 1,125.0 | 10.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,235.4 | 712.5 | 10.15× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,542.0 | 250.1 | 10.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,541.5 | 249.9 | 10.17× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,480.8 | 1,030.7 | 10.17× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,180.0 | 1,486.9 | 10.21× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,475.0 | 241.7 | 10.24× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,354.0 | 229.5 | 10.26× faster |
| sum | 3 elements | 857.8 | 83.6 | 10.26× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,000.0 | 292.0 | 10.28× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 283,716.6 | 27,466.6 | 10.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 250.1 | 10.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,584.1 | 250.1 | 10.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 249.9 | 10.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,667.0 | 1,125.0 | 10.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,666.9 | 1,124.9 | 10.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,457.9 | 1,104.5 | 10.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,041.5 | 292.0 | 10.42× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 2,987.5 | 285.5 | 10.47× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.0 | 270.5 | 10.47× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,624.9 | 250.1 | 10.50× faster |
| isposinf | 3 elements | 1,059.4 | 100.6 | 10.53× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 81,486.0 | 7,736.0 | 10.53× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 289,291.6 | 27,433.2 | 10.55× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,621.5 | 153.7 | 10.55× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 294,841.8 | 27,933.2 | 10.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,645.5 | 250.1 | 10.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,666.0 | 250.1 | 10.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,124.9 | 292.0 | 10.70× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,719.9 | 440.9 | 10.70× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,824.7 | 543.7 | 10.71× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 4,732.9 | 439.0 | 10.78× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 298,041.6 | 27,600.0 | 10.80× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,369.9 | 864.6 | 10.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,166.5 | 292.1 | 10.84× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,074.7 | 191.2 | 10.85× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 81,514.0 | 7,514.0 | 10.85× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 243,207.9 | 22,329.5 | 10.89× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 243,133.9 | 22,204.4 | 10.95× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 8,964.3 | 817.4 | 10.97× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,292.0 | 209.0 | 10.97× faster |
| linspace | 3 elements | 2,276.8 | 207.5 | 10.97× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,207.9 | 292.0 | 10.99× faster |
| argwhere | 3 elements | 1,260.8 | 114.5 | 11.01× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,312.5 | 209.0 | 11.07× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 105,189.0 | 9,499.0 | 11.07× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,839.6 | 256.3 | 11.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,166.5 | 375.0 | 11.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,016.7 | 1,345.8 | 11.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 209.0 | 11.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,334.0 | 209.1 | 11.16× faster |
| roll | 3 elements | 3,285.9 | 293.9 | 11.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,334.0 | 208.5 | 11.19× faster |
| Output reuse: isposinf | 8 × 3, float64 | 983.1 | 87.6 | 11.22× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 8,960.3 | 797.6 | 11.23× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,290.9 | 292.1 | 11.27× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,254.1 | 200.0 | 11.27× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,613.1 | 231.8 | 11.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,833.0 | 250.0 | 11.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 209.0 | 11.37× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,494.4 | 130.2 | 11.48× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 245,355.4 | 21,366.5 | 11.48× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 250.1 | 11.50× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 245,470.1 | 21,269.7 | 11.54× faster |
| 3D vector length (norm) | pre-existing rows | 675.6 | 58.5 | 11.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,375.0 | 292.0 | 11.56× faster |
| linalg.norm | 3 elements | 677.1 | 58.5 | 11.57× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,895.5 | 249.9 | 11.58× faster |
| Arguments: size axis | 512 × 3, float64 | 1,258.3 | 108.4 | 11.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,416.0 | 208.0 | 11.61× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 247,265.3 | 21,265.4 | 11.63× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,437.5 | 209.0 | 11.66× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 247,369.9 | 21,202.6 | 11.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,916.5 | 249.9 | 11.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 292.0 | 11.70× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,372.0 | 885.5 | 11.71× faster |
| 2D vector length (norm) | pre-existing rows | 674.9 | 57.6 | 11.73× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,307.0 | 962.0 | 11.75× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,289.8 | 12,884.1 | 11.82× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 212,494.9 | 17,945.7 | 11.84× faster |
| var | 1,024 elements | 5,225.9 | 438.4 | 11.92× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 214,048.8 | 17,912.5 | 11.95× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,499.9 | 209.0 | 11.96× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 209.0 | 11.96× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 209.0 | 11.96× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 292.0 | 11.99× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,038.0 | 12,676.8 | 11.99× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 208.0 | 12.02× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,163.1 | 12,648.9 | 12.03× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,197.1 | 12,648.4 | 12.03× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,150.6 | 12,642.9 | 12.03× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,310.3 | 12,604.0 | 12.08× faster |
| Arguments: size axis | 8 × 3, float64 | 1,269.1 | 104.9 | 12.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,042.0 | 334.0 | 12.10× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,542.0 | 208.0 | 12.22× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,563.1 | 209.0 | 12.27× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,194.9 | 97.4 | 12.27× faster |
| any | 3 elements | 1,105.0 | 89.2 | 12.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.0 | 208.0 | 12.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.0 | 208.0 | 12.42× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,487.5 | 200.0 | 12.44× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,064.7 | 85.1 | 12.51× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 209.0 | 12.56× faster |
| std | 1,024 elements | 5,517.9 | 438.4 | 12.59× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 208.5 | 12.59× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,073.6 | 85.2 | 12.60× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,043.2 | 161.7 | 12.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,645.5 | 209.0 | 12.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,166.5 | 250.1 | 12.66× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 40,375.0 | 3,166.7 | 12.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,666.0 | 208.0 | 12.82× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 40,305.4 | 3,111.0 | 12.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 250.0 | 13.00× faster |
| unique: return counts | 8 elements | 4,368.8 | 333.4 | 13.10× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,347.9 | 254.2 | 13.17× faster |
| linspace: subnormal scalar endpoints | 8 samples | 2,906.3 | 216.6 | 13.42× faster |
| random.randint | 3 elements | 2,238.0 | 166.4 | 13.45× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,375.0 | 250.1 | 13.50× faster |
| nansum | 1,024 elements, finite/NaN | 4,139.5 | 304.5 | 13.60× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 136,150.0 | 9,966.8 | 13.66× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 294,145.1 | 21,478.9 | 13.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,708.5 | 416.5 | 13.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 209.0 | 13.76× faster |
| mean | 3 elements | 1,360.8 | 98.9 | 13.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,750.0 | 416.0 | 13.82× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 295,839.5 | 21,315.7 | 13.88× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,700.6 | 11,743.4 | 13.94× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,773.3 | 11,700.2 | 14.00× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 297,381.1 | 21,216.4 | 14.02× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 407,291.8 | 29,016.6 | 14.04× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,291.0 | 375.1 | 14.11× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 299,655.2 | 21,162.3 | 14.16× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,195.8 | 295.6 | 14.19× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,375.0 | 3,568.8 | 14.40× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 309,455.2 | 21,403.0 | 14.46× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,717.8 | 187.5 | 14.49× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 308,361.7 | 21,203.3 | 14.54× faster |
| normalize | 3 elements | 1,079.5 | 74.2 | 14.55× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 311,640.7 | 21,331.2 | 14.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 375.0 | 14.67× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 310,031.7 | 21,108.0 | 14.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,125.1 | 417.0 | 14.69× faster |
| 3D vector normalization | pre-existing rows | 1,108.5 | 74.6 | 14.85× faster |
| Output reuse: var | 8 × 3, float64 | 4,997.9 | 335.5 | 14.90× faster |
| all | 3 elements | 1,055.4 | 70.7 | 14.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,229.5 | 417.0 | 14.94× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 310,961.0 | 20,806.0 | 14.95× faster |
| nanmin | 3 elements, finite/NaN | 1,589.6 | 106.4 | 14.95× faster |
| nanmax | 3 elements, finite/NaN | 1,595.2 | 105.9 | 15.06× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 320,416.7 | 21,250.9 | 15.08× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 313,102.9 | 20,750.6 | 15.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,667.0 | 375.0 | 15.11× faster |
| 2D vector normalization | pre-existing rows | 1,107.1 | 73.1 | 15.14× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 321,981.6 | 21,135.5 | 15.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,395.5 | 417.0 | 15.34× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 20,208.4 | 1,308.2 | 15.45× faster |
| Output reuse: std | 8 × 3, float64 | 5,260.6 | 335.2 | 15.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,896.0 | 375.0 | 15.72× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,447.2 | 91.5 | 15.82× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 335,368.6 | 21,190.2 | 15.83× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,120.1 | 323.4 | 15.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,291.4 | 333.5 | 15.86× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 336,897.4 | 21,170.7 | 15.91× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,781.3 | 425.0 | 15.96× faster |
| Arguments: var correction | 8 × 3, float64 | 5,089.8 | 315.0 | 16.16× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,729.0 | 354.5 | 16.16× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,082.9 | 375.1 | 16.22× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,083.5 | 375.0 | 16.22× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 57,525.0 | 3,541.6 | 16.24× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,416.0 | 333.1 | 16.26× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,696.2 | 165.6 | 16.28× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 336,856.6 | 20,664.7 | 16.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,125.0 | 375.0 | 16.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,125.0 | 375.0 | 16.33× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 28,126.5 | 1,717.8 | 16.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,458.9 | 333.1 | 16.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,459.1 | 332.9 | 16.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,479.6 | 333.1 | 16.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 333.1 | 16.51× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 341,164.4 | 20,607.3 | 16.56× faster |
| any | 1,024 elements | 1,474.0 | 88.7 | 16.61× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,250.0 | 375.0 | 16.67× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,441.6 | 324.7 | 16.76× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,014.5 | 298.6 | 16.79× faster |
| Arguments: std correction | 8 × 3, float64 | 5,346.9 | 316.7 | 16.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,625.0 | 333.1 | 16.89× faster |
| sum | 128 values, packed bool | 1,261.8 | 74.7 | 16.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,646.0 | 333.1 | 16.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,375.0 | 375.0 | 17.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,666.0 | 333.1 | 17.01× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 23,218.7 | 1,364.6 | 17.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,708.9 | 334.0 | 17.09× faster |
| unique: axis=0, return index | 8 × 2 | 12,754.2 | 741.7 | 17.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 333.1 | 17.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,479.5 | 375.0 | 17.28× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 23,197.9 | 1,333.2 | 17.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,812.5 | 334.0 | 17.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,541.6 | 375.0 | 17.45× faster |
| Output reuse: mean | 8 × 3, float64 | 2,016.0 | 114.6 | 17.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,875.0 | 333.1 | 17.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,875.0 | 333.1 | 17.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,916.5 | 333.1 | 17.76× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 366,613.9 | 20,635.4 | 17.77× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,332.3 | 300.1 | 17.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,937.5 | 333.0 | 17.83× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 370,695.4 | 20,625.2 | 17.97× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,041.5 | 333.1 | 18.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,084.0 | 334.0 | 18.22× faster |
| unique: axis=0, return counts | 8 × 2 | 14,508.3 | 795.8 | 18.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,104.1 | 332.9 | 18.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,187.5 | 332.9 | 18.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,229.5 | 334.0 | 18.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,229.5 | 332.9 | 18.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,250.0 | 333.1 | 18.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,250.0 | 333.1 | 18.77× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,589.6 | 716.6 | 18.96× faster |
| Array protocol: contains | 3 int64 elements | 964.1 | 50.8 | 18.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,375.0 | 334.0 | 19.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,395.5 | 333.1 | 19.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,437.5 | 334.0 | 19.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,562.0 | 333.1 | 19.70× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,635.3 | 783.7 | 19.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,833.0 | 292.0 | 19.97× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,020.9 | 900.0 | 20.02× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,485.1 | 122.0 | 20.37× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,235.7 | 205.2 | 20.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,084.0 | 292.1 | 20.83× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,239.3 | 105.3 | 21.26× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 67,000.0 | 3,111.0 | 21.54× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 28,308.4 | 1,308.4 | 21.64× faster |
| nansum | 3 elements, finite/NaN | 2,150.5 | 99.2 | 21.69× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 66,986.0 | 3,041.7 | 22.02× faster |
| unique | 3 elements | 3,582.9 | 140.3 | 25.54× faster |
| coplanar: integer points | 576 elements | 18,459.8 | 681.0 | 27.11× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 8,570.5 | 305.8 | 28.02× faster |
| Arguments: allclose atol | 8 × 3, float64 | 8,567.8 | 305.6 | 28.03× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 9,515.4 | 331.2 | 28.73× faster |
| var | 3 elements | 4,485.9 | 141.9 | 31.62× faster |
| allclose | 3 elements | 8,585.8 | 267.2 | 32.13× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 7,729.7 | 240.1 | 32.19× faster |
| Arguments: isclose atol | 8 × 3, float64 | 7,654.7 | 236.4 | 32.39× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 8,624.0 | 257.5 | 33.49× faster |
| std | 3 elements | 4,775.4 | 141.6 | 33.73× faster |
| isclose | 3 elements | 7,512.9 | 200.0 | 37.56× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 62,345.5 | 1,542.4 | 40.42× faster |
| 3D vector cross product | pre-existing rows | 9,487.1 | 105.5 | 89.94× faster |
| cross | 3 elements | 9,514.3 | 104.4 | 91.11× faster |
| Array protocol: repr | 3 int64 elements | 9,998.3 | 81.8 | 122.30× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 25,419.0 | 196.1 | 129.59× faster |
| coplanar | 4 points | 11,890.8 | 64.0 | 185.91× faster |
| coplanar | 1,024 points | 719,586.1 | 1,090.5 | 659.85× faster |
| get vector math | Python setting | — | 41.1 | — |
| set vector math | Python setting | — | 40.0 | — |
| vector math | Python setting | — | 748.2 | — |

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

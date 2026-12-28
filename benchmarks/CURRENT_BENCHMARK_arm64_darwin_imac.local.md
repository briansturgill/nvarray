# nvarray full benchmark (arm64, darwin)

**Run started** 2026-12-28 14:04 MST on **imac.local**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4801/5042**
Output reuse at or above 2.0× NumPy: **817/1372**
Median nvarray vs NumPy: **2.89× faster** · Average nvarray vs NumPy: **4.29× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 23,821.1 | 65,040.4 | 2.73× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,208.2 | 31,950.0 | 2.25× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,225.0 | 31,850.0 | 2.24× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 15,115.8 | 33,452.4 | 2.21× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,141.6 | 35,008.4 | 2.04× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,141.8 | 34,925.0 | 2.04× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,183.2 | 20,066.8 | 1.79× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 271.5 | 486.7 | 1.79× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 10,991.6 | 19,616.6 | 1.78× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,725.0 | 31,616.8 | 1.78× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,716.6 | 31,550.0 | 1.78× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,141.8 | 19,691.6 | 1.77× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,091.6 | 19,525.0 | 1.76× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 279.2 | 487.5 | 1.75× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,475.0 | 34,816.8 | 1.70× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,491.6 | 34,833.4 | 1.70× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,433.2 | 20,100.0 | 1.62× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,416.8 | 20,033.2 | 1.61× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,591.6 | 19,975.0 | 1.59× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,625.0 | 19,925.0 | 1.58× slower |
| interp **NumPy wins** | 1,024 elements | 4,872.9 | 7,499.8 | 1.54× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 5,556.6 | 8,512.3 | 1.53× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,025.0 | 22,533.4 | 1.50× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,008.4 | 22,500.0 | 1.50× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,566.9 | 2,311.5 | 1.48× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,950.0 | 25,608.4 | 1.43× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,983.4 | 25,541.8 | 1.42× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,533.2 | 22,850.0 | 1.38× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,241.8 | 22,416.8 | 1.38× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,533.2 | 19,433.4 | 1.34× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,533.4 | 19,366.8 | 1.33× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,683.2 | 19,441.6 | 1.32× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,633.2 | 19,208.4 | 1.31× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,604.0 | 4,629.4 | 1.28× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,775.0 | 22,825.0 | 1.28× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,758.2 | 22,775.0 | 1.28× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,941.8 | 22,916.6 | 1.28× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,933.2 | 22,900.0 | 1.28× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 2,347.9 | 2,985.4 | 1.27× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,350.0 | 24,483.2 | 1.27× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,375.0 | 24,483.4 | 1.26× slower |
| Typed indices: repeat **NumPy wins** | 1,024 indices, int64 vector, strided int64 counts | 2,503.9 | 3,122.0 | 1.25× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,966.8 | 19,833.4 | 1.24× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,983.4 | 19,800.0 | 1.24× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,075.0 | 19,750.0 | 1.23× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,116.6 | 19,791.6 | 1.23× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,500.0 | 22,300.0 | 1.21× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,900.0 | 25,116.6 | 1.20× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,175.0 | 13,425.0 | 1.20× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 2,591.6 | 3,112.5 | 1.20× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,183.4 | 13,416.6 | 1.20× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,575.0 | 22,191.8 | 1.19× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,091.6 | 25,175.0 | 1.19× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,041.6 | 13,150.0 | 1.19× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,258.4 | 13,391.6 | 1.19× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 49,041.7 | 57,680.7 | 1.18× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 49,124.9 | 57,764.0 | 1.18× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 49,208.4 | 57,861.1 | 1.18× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 49,041.7 | 57,583.4 | 1.17× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 49,041.7 | 57,444.4 | 1.17× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 49,111.0 | 57,402.7 | 1.17× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 49,208.4 | 57,319.6 | 1.16× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 49,277.7 | 57,152.6 | 1.16× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 16,833.3 | 19,444.3 | 1.16× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 16,819.3 | 19,402.9 | 1.15× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 12,523.0 | 14,363.8 | 1.15× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,375.1 | 6,084.1 | 1.13× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,683.4 | 22,258.2 | 1.13× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,783.2 | 22,266.8 | 1.13× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 391.9 | 440.6 | 1.12× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 16,902.7 | 18,958.3 | 1.12× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 16,916.7 | 18,958.3 | 1.12× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 16,874.9 | 18,902.7 | 1.12× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 457.1 | 510.2 | 1.12× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 16,986.0 | 18,958.3 | 1.12× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 16,930.7 | 18,847.3 | 1.11× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 460.4 | 512.5 | 1.11× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 392.1 | 436.3 | 1.11× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,097.0 | 18,986.3 | 1.11× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,013.6 | 18,875.0 | 1.11× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,069.3 | 18,930.4 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 48,972.4 | 54,291.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 48,902.7 | 54,152.6 | 1.11× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 395.4 | 437.1 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 16,958.4 | 18,722.0 | 1.10× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 395.6 | 435.8 | 1.10× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,041.7 | 18,736.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,055.4 | 18,708.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,027.7 | 18,625.1 | 1.09× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,026.0 | 6,573.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,097.3 | 18,611.0 | 1.09× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 | 6,041.6 | 6,567.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,152.6 | 18,625.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,305.7 | 18,778.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,236.1 | 18,652.7 | 1.08× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,594.2 | 3,880.7 | 1.08× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,596.6 | 3,882.0 | 1.08× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 52,650.0 | 56,700.0 | 1.08× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,608.3 | 3,880.9 | 1.08× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 40,555.7 | 43,597.0 | 1.07× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 52,816.8 | 56,658.4 | 1.07× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,652.6 | 43,555.3 | 1.07× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,430.7 | 43,264.0 | 1.07× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,458.4 | 43,291.7 | 1.07× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,383.2 | 13,233.2 | 1.07× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,400.0 | 13,241.6 | 1.07× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,666.6 | 13,525.0 | 1.07× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,791.6 | 24,333.2 | 1.07× slower |
| stack: rank 3, bool, inner step, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,597.4 | 43,305.7 | 1.07× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,597.4 | 43,277.9 | 1.07× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 40,847.0 | 43,541.7 | 1.07× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,283.2 | 22,683.2 | 1.07× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,450.0 | 13,266.6 | 1.07× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,791.8 | 24,275.0 | 1.07× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 5,556.7 | 5,916.7 | 1.06× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,639.0 | 43,250.0 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 16,875.0 | 17,944.3 | 1.06× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 43.3 | 46.1 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 16,875.0 | 17,916.6 | 1.06× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,383.4 | 22,683.2 | 1.06× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 392.5 | 416.2 | 1.06× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,291.6 | 22,575.0 | 1.06× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 393.3 | 416.7 | 1.06× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,383.4 | 22,650.0 | 1.06× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,805.3 | 43,222.4 | 1.06× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 393.3 | 415.8 | 1.06× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 393.5 | 416.0 | 1.06× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 43.4 | 45.7 | 1.05× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,991.1 | 6,317.2 | 1.05× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,525.0 | 13,183.4 | 1.05× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,533.4 | 13,183.2 | 1.05× slower |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,982.7 | 6,286.3 | 1.05× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,566.8 | 13,200.0 | 1.05× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,583.2 | 13,208.2 | 1.05× slower |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,992.0 | 6,283.5 | 1.05× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 6,013.4 | 6,297.2 | 1.05× slower |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,989.4 | 6,266.5 | 1.05× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,993.3 | 6,266.2 | 1.05× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,988.1 | 6,260.6 | 1.05× slower |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,995.1 | 6,266.6 | 1.05× slower |
| dot **NumPy wins** | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,029.6 | 112,837.0 | 1.04× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 394.2 | 411.5 | 1.04× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 393.1 | 410.2 | 1.04× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 393.1 | 410.2 | 1.04× slower |
| Column-major output: invert **NumPy wins** | 99 × 331, int64, transposed | 6,006.5 | 6,256.0 | 1.04× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 393.5 | 409.8 | 1.04× slower |
| inner **NumPy wins** | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,242.7 | 112,660.2 | 1.04× slower |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,019.3 | 6,264.4 | 1.04× slower |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 6,023.7 | 6,267.7 | 1.04× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 395.2 | 411.0 | 1.04× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 395.8 | 411.2 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 58.1 | 60.3 | 1.04× slower |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,114.6 | 6,343.8 | 1.04× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 393.5 | 407.9 | 1.04× slower |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,781.8 | 11,172.5 | 1.04× slower |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 104,722.0 | 108,458.3 | 1.04× slower |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 104,763.7 | 108,458.3 | 1.04× slower |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,795.1 | 11,174.1 | 1.04× slower |
| Column-major output: square **NumPy wins** | 99 × 331, float64, transposed | 6,085.4 | 6,292.6 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 58.2 | 60.2 | 1.03× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 398.3 | 411.5 | 1.03× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 6,121.5 | 6,305.5 | 1.03× slower |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,642.8 | 8,902.3 | 1.03× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,440.6 | 9,720.8 | 1.03× slower |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,741.6 | 8,990.8 | 1.03× slower |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,741.9 | 8,988.9 | 1.03× slower |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,756.5 | 9,003.2 | 1.03× slower |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,746.2 | 8,990.7 | 1.03× slower |
| determinant **NumPy wins** | 32 × 32 | 4,822.3 | 4,956.8 | 1.03× slower |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,763.9 | 9,006.0 | 1.03× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,765.7 | 9,004.3 | 1.03× slower |
| Column-major output: absolute **NumPy wins** | 99 × 331, float64, transposed | 5,983.9 | 6,145.6 | 1.03× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,745.3 | 8,980.3 | 1.03× slower |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,758.6 | 8,992.3 | 1.03× slower |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,764.5 | 8,997.6 | 1.03× slower |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,760.0 | 8,992.1 | 1.03× slower |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,718.9 | 8,948.7 | 1.03× slower |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,722.2 | 8,950.0 | 1.03× slower |
| Column-major output: floor **NumPy wins** | 99 × 331, float64, transposed | 5,974.6 | 6,130.2 | 1.03× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,770.1 | 8,995.6 | 1.03× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,718.4 | 8,939.9 | 1.03× slower |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,722.8 | 8,942.6 | 1.03× slower |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,771.8 | 8,991.7 | 1.03× slower |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,192.8 | 6,343.8 | 1.02× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,991.0 | 6,134.2 | 1.02× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 6,011.3 | 6,154.0 | 1.02× slower |
| Column-major output: sqrt **NumPy wins** | 99 × 331, float64, transposed | 10,704.1 | 10,956.4 | 1.02× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 8,756.5 | 8,961.4 | 1.02× slower |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 76,513.3 | 78,283.3 | 1.02× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 76,159.2 | 77,885.0 | 1.02× slower |
| linalg.det **NumPy wins** | 32 × 32 | 4,852.6 | 4,960.7 | 1.02× slower |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 106,250.0 | 108,528.0 | 1.02× slower |
| Column-major output: add **NumPy wins** | 99 × 331, float64, transposed | 8,782.1 | 8,970.2 | 1.02× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,736.6 | 10,963.2 | 1.02× slower |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 106,347.3 | 108,555.3 | 1.02× slower |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,229.1 | 6,354.2 | 1.02× slower |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 106,472.4 | 108,583.4 | 1.02× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 40,278.0 | 41,041.7 | 1.02× slower |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 106,513.7 | 108,514.0 | 1.02× slower |
| Column-major output: negative **NumPy wins** | 99 × 331, float64, transposed | 6,138.3 | 6,252.0 | 1.02× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 6,012.2 | 6,122.3 | 1.02× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 77,316.7 | 78,628.3 | 1.02× slower |
| Column-major output: bitwise xor **NumPy wins** | 99 × 331, int64, transposed | 8,828.7 | 8,966.5 | 1.02× slower |
| Column-major output: add **NumPy wins** | 99 × 331, int64, transposed | 8,836.6 | 8,972.6 | 1.02× slower |
| Column-major output: bitwise or **NumPy wins** | 99 × 331, int64, transposed | 8,833.3 | 8,967.5 | 1.02× slower |
| Column-major output: bitwise and **NumPy wins** | 128 × 256, int64, transposed | 8,670.8 | 8,802.4 | 1.02× slower |
| dot **NumPy wins** | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,865.7 | 14,072.8 | 1.01× slower |
| Column-major output: bitwise or **NumPy wins** | 128 × 256, int64, transposed | 8,796.1 | 8,916.5 | 1.01× slower |
| Column-major output: bitwise and **NumPy wins** | 99 × 331, int64, transposed | 8,833.9 | 8,945.2 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.1 | 58.9 | 1.01× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 18,550.0 | 18,775.0 | 1.01× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,755.5 | 8,859.4 | 1.01× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,869.3 | 8,973.8 | 1.01× slower |
| Column-major output: subtract **NumPy wins** | 99 × 331, float64, transposed | 8,872.2 | 8,970.7 | 1.01× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 6,065.8 | 6,131.1 | 1.01× slower |
| Column-major output: multiply **NumPy wins** | 99 × 331, float64, transposed | 8,878.8 | 8,972.0 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,041.7 | 7,113.0 | 1.01× slower |
| Temporary arrays: multiply **NumPy wins** | 35,937 elements, float64, vector/vector | 9,601.9 | 9,698.3 | 1.01× slower |
| Column-major output: divide **NumPy wins** | 99 × 331, float64, transposed | 8,884.0 | 8,971.9 | 1.01× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,870.0 | 8,953.7 | 1.01× slower |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,323.0 | 6,380.2 | 1.01× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 8,754.7 | 8,822.3 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,517.3 | 7,574.7 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,517.3 | 7,573.9 | 1.01× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,653.7 | 27,842.3 | 1.01× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 18,641.6 | 18,758.4 | 1.01× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 51,133.4 | 51,408.2 | 1.01× slower |
| inner **NumPy wins** | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,016.8 | 14,089.8 | 1.01× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 75,055.8 | 75,414.2 | 1.00× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 8,644.2 | 8,682.5 | 1.00× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 75,218.3 | 75,515.8 | 1.00× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 58.8 | 1.00× slower |
| Temporary arrays: add **NumPy wins** | 35,937 × 3, float64, matrix/matrix | 27,773.1 | 27,861.2 | 1.00× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 75,290.0 | 75,521.7 | 1.00× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 75,352.5 | 75,584.2 | 1.00× slower |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 | 6,114.5 | 6,130.1 | 1.00× slower |
| Column-major output: bitwise xor **NumPy wins** | 128 × 256, int64, transposed | 8,815.3 | 8,836.2 | 1.00× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 75,264.2 | 75,430.8 | 1.00× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 51,333.2 | 51,433.4 | 1.00× slower |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 8,658.3 | 8,661.7 | 1.00× slower |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,917.0 | 12,917.0 | same speed |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 7,113.1 | 7,113.0 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 37.3 | 37.3 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 37.3 | 37.3 | 1.00× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,166.7 | 40,153.0 | 1.00× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 131,896.8 | 131,766.9 | 1.00× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 75,656.7 | 75,554.2 | 1.00× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 75,416.7 | 75,290.0 | 1.00× faster |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 75,230.8 | 75,063.3 | 1.00× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 75,263.3 | 75,090.8 | 1.00× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 7,017.8 | 7,000.0 | 1.00× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 51,566.8 | 51,433.4 | 1.00× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 7,142.8 | 7,113.0 | 1.00× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 75,651.7 | 75,312.5 | 1.00× faster |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 75,456.7 | 75,085.8 | 1.00× faster |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 78,979.2 | 78,519.2 | 1.01× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 8,631.7 | 8,580.8 | 1.01× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 75,518.3 | 75,048.3 | 1.01× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 75,690.0 | 75,166.7 | 1.01× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 6,171.9 | 6,125.0 | 1.01× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 8,656.7 | 8,590.8 | 1.01× faster |
| arctan2 | 1,024 elements | 6,683.7 | 6,632.7 | 1.01× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 51,108.2 | 50,675.0 | 1.01× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 49,458.4 | 49,025.0 | 1.01× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 8,625.0 | 8,547.5 | 1.01× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 51,941.6 | 51,458.4 | 1.01× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 8,670.8 | 8,585.8 | 1.01× faster |
| subtract: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,018.3 | 1,007.5 | 1.01× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 8,643.3 | 8,550.0 | 1.01× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 6,197.9 | 6,130.1 | 1.01× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 6,952.5 | 6,875.0 | 1.01× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 8,630.8 | 8,532.5 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,582.9 | 21,334.0 | 1.01× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 49,583.4 | 49,000.0 | 1.01× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 8,660.8 | 8,555.8 | 1.01× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 8,670.0 | 8,560.8 | 1.01× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 51,266.6 | 50,616.8 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,042.0 | 12,875.1 | 1.01× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 8,679.2 | 8,566.7 | 1.01× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 8,650.8 | 8,538.3 | 1.01× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 6,270.9 | 6,187.5 | 1.01× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 7,089.3 | 6,994.0 | 1.01× faster |
| divide: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,225.8 | 1,209.2 | 1.01× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 15,525.0 | 15,308.4 | 1.01× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 8,644.2 | 8,523.3 | 1.01× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 76,525.8 | 75,444.2 | 1.01× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 8,708.3 | 8,584.2 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,583.1 | 11,417.1 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,564.2 | 6,469.1 | 1.01× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 49,441.8 | 48,716.6 | 1.01× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 8,647.5 | 8,520.0 | 1.01× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 15,175.0 | 14,950.0 | 1.02× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 76,725.0 | 75,560.0 | 1.02× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 6,976.3 | 6,869.1 | 1.02× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 7,244.0 | 7,130.9 | 1.02× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 8,707.5 | 8,566.7 | 1.02× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,390.3 | 10,220.5 | 1.02× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 15,183.4 | 14,933.4 | 1.02× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 49,800.0 | 48,966.6 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 49,550.0 | 48,700.0 | 1.02× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 8,683.3 | 8,533.3 | 1.02× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 8,661.7 | 8,511.7 | 1.02× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,592.5 | 9,425.8 | 1.02× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 49,883.2 | 49,000.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,770.5 | 21,375.0 | 1.02× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,375.0 | 15,083.4 | 1.02× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 7,142.8 | 7,005.8 | 1.02× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,125.0 | 14,833.2 | 1.02× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,587.9 | 9,402.9 | 1.02× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,433.2 | 15,133.4 | 1.02× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,133.4 | 14,833.2 | 1.02× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 29,308.4 | 28,716.8 | 1.02× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 29,316.6 | 28,716.8 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 11,799.7 | 11,555.6 | 1.02× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 26,516.6 | 25,966.6 | 1.02× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 26,541.6 | 25,983.4 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 9,875.0 | 9,666.9 | 1.02× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 51,750.0 | 50,641.6 | 1.02× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 26,508.4 | 25,925.0 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,258.2 | 20,783.2 | 1.02× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 51,908.4 | 50,741.6 | 1.02× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 26,550.0 | 25,933.4 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,125.1 | 11,833.9 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,475.0 | 6,319.2 | 1.02× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 49,658.4 | 48,450.0 | 1.02× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,332.6 | 1,299.9 | 1.03× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 29,483.2 | 28,758.4 | 1.03× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 7,226.3 | 7,047.6 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,043.2 | 5,893.1 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,166.1 | 12,832.9 | 1.03× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,075.0 | 17,616.8 | 1.03× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 29,475.0 | 28,725.0 | 1.03× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 29,475.0 | 28,725.0 | 1.03× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 49,733.4 | 48,433.4 | 1.03× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,685.0 | 9,430.0 | 1.03× faster |
| arcsinh | 1,024 elements | 7,124.9 | 6,936.5 | 1.03× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 32,433.2 | 31,575.0 | 1.03× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 27,158.2 | 26,433.2 | 1.03× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,075.0 | 17,591.6 | 1.03× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 29,508.4 | 28,716.8 | 1.03× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 79,919.2 | 77,771.7 | 1.03× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 32,466.6 | 31,583.2 | 1.03× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,088.1 | 18,567.5 | 1.03× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 32,466.8 | 31,575.0 | 1.03× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 26,658.4 | 25,925.0 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,763.2 | 9,491.0 | 1.03× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 440.0 | 427.7 | 1.03× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 26,700.0 | 25,950.0 | 1.03× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 26,691.6 | 25,941.6 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,270.6 | 12,895.6 | 1.03× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,711.7 | 9,436.7 | 1.03× faster |
| squared length | 16,384 values, stepped bool | 5,431.4 | 5,276.5 | 1.03× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 26,691.6 | 25,925.0 | 1.03× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 32,458.4 | 31,516.6 | 1.03× faster |
| multiply: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,023.3 | 993.3 | 1.03× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 26,691.6 | 25,908.2 | 1.03× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 15,325.0 | 14,875.0 | 1.03× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 32,525.0 | 31,566.6 | 1.03× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,728.3 | 9,440.8 | 1.03× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 26,758.2 | 25,958.4 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,811.2 | 7,574.8 | 1.03× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 440.2 | 426.9 | 1.03× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 15,333.2 | 14,866.6 | 1.03× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,308.4 | 14,841.6 | 1.03× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 441.0 | 427.5 | 1.03× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 29,658.2 | 28,741.6 | 1.03× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 26,750.0 | 25,916.8 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,832.9 | 11,459.0 | 1.03× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 9,724.2 | 9,415.8 | 1.03× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 9,276.0 | 8,979.1 | 1.03× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 15,550.0 | 15,050.0 | 1.03× faster |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 76,577.5 | 74,099.2 | 1.03× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,325.0 | 14,825.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 8,916.9 | 8,625.0 | 1.03× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 29,683.2 | 28,708.4 | 1.03× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,730.0 | 9,409.2 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,084.1 | 9,750.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,457.8 | 12,042.0 | 1.03× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 9,717.5 | 9,390.0 | 1.03× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,258.2 | 20,533.2 | 1.04× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 9,276.1 | 8,958.4 | 1.04× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,266.6 | 17,608.4 | 1.04× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 26,941.6 | 25,966.6 | 1.04× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 26,950.0 | 25,966.8 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,604.5 | 9,250.0 | 1.04× faster |
| add: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,036.7 | 998.3 | 1.04× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 443.3 | 426.9 | 1.04× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,266.6 | 17,583.2 | 1.04× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,350.0 | 20,550.0 | 1.04× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,008.4 | 25,991.6 | 1.04× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 21,533.4 | 20,716.6 | 1.04× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 26,991.8 | 25,966.8 | 1.04× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,766.6 | 20,925.0 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,125.1 | 9,729.5 | 1.04× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 5,311.2 | 5,101.6 | 1.04× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,255.3 | 8,885.4 | 1.04× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 33,058.4 | 31,733.4 | 1.04× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 21,175.0 | 20,325.0 | 1.04× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 45,875.0 | 44,027.7 | 1.04× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,824.2 | 9,427.5 | 1.04× faster |
| arcsin | 1,024 elements | 4,476.0 | 4,294.2 | 1.04× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,260.5 | 8,880.1 | 1.04× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,270.9 | 8,885.4 | 1.04× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,852.5 | 9,442.5 | 1.04× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,286.4 | 8,890.6 | 1.04× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 45,805.3 | 43,847.3 | 1.04× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 45,916.7 | 43,944.6 | 1.04× faster |
| minimum | 35,937 × 1, float64 | 9,737.4 | 9,317.6 | 1.05× faster |
| log1p | 1,024 elements | 4,508.6 | 4,310.2 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,416.1 | 9,000.1 | 1.05× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,296.9 | 8,885.5 | 1.05× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 33,033.4 | 31,566.8 | 1.05× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 21,700.0 | 20,733.4 | 1.05× faster |
| arccos | 1,024 elements | 4,085.3 | 3,901.4 | 1.05× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 33,041.8 | 31,541.6 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,166.5 | 8,750.0 | 1.05× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 21,691.8 | 20,700.0 | 1.05× faster |
| Array method: reshape | 1,024 elements | 141.7 | 135.2 | 1.05× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 45,944.3 | 43,819.7 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 214.1 | 204.1 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,415.9 | 8,959.1 | 1.05× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 46,028.0 | 43,778.0 | 1.05× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,978.5 | 7,577.7 | 1.05× faster |
| ravel multi index | 3 elements | 620.6 | 589.4 | 1.05× faster |
| divide: rank 1, same shape, in-place | 300,000, float64 | 82,796.7 | 78,570.8 | 1.05× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,663.1 | 5,372.2 | 1.05× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,437.5 | 4,209.1 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,000.1 | 7,584.0 | 1.05× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 82,507.5 | 78,187.5 | 1.06× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,847.0 | 43,444.3 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,145.5 | 8,666.0 | 1.06× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 45,778.0 | 43,361.0 | 1.06× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 9,166.7 | 8,680.8 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,479.5 | 7,082.9 | 1.06× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,819.7 | 43,389.0 | 1.06× faster |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 82,652.5 | 78,207.5 | 1.06× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 45,902.9 | 43,430.7 | 1.06× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 929.9 | 879.2 | 1.06× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 46,152.9 | 43,625.0 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,250.1 | 7,791.9 | 1.06× faster |
| fmin | 1,024 elements | 513.5 | 484.5 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,167.0 | 8,625.0 | 1.06× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 9,122.5 | 8,580.8 | 1.06× faster |
| fmin.different | 1,024 elements | 494.2 | 463.9 | 1.07× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 6,992.5 | 6,560.6 | 1.07× faster |
| in-place power | 1,024 elements | 666.8 | 625.2 | 1.07× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,808.4 | 17,616.6 | 1.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,491.5 | 2,331.2 | 1.07× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,800.0 | 17,583.4 | 1.07× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 5,125.1 | 4,792.0 | 1.07× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 9,188.3 | 8,586.7 | 1.07× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,037.9 | 6,568.2 | 1.07× faster |
| sinh | 1,024 elements | 3,432.7 | 3,200.5 | 1.07× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 17,236.3 | 16,055.7 | 1.07× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,034.1 | 6,549.2 | 1.07× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,666.6 | 8,994.7 | 1.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,507.6 | 2,330.6 | 1.08× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,383.9 | 4,073.6 | 1.08× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 9,273.3 | 8,615.8 | 1.08× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,908.2 | 17,550.0 | 1.08× faster |
| tan | 1,024 elements | 3,494.2 | 3,243.0 | 1.08× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 9,235.0 | 8,563.3 | 1.08× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 51,513.5 | 47,764.6 | 1.08× faster |
| arctan | 1,024 elements | 3,910.1 | 3,625.2 | 1.08× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,789.7 | 2,585.3 | 1.08× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 5,040.9 | 4,668.4 | 1.08× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,008.2 | 17,600.0 | 1.08× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 442.1 | 409.2 | 1.08× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 441.9 | 408.8 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,208.9 | 6,667.1 | 1.08× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,734.4 | 6,222.7 | 1.08× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 10,207.5 | 9,431.7 | 1.08× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 79,935.0 | 73,855.8 | 1.08× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 10,207.5 | 9,430.0 | 1.08× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 10,200.0 | 9,420.8 | 1.08× faster |
| divide: rank 3, same shape, in-place | 1,000 × 100 × 3, float64 | 77,549.2 | 71,607.5 | 1.08× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 10,215.0 | 9,430.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 80.7 | 74.5 | 1.08× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 10,205.0 | 9,420.0 | 1.08× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 10,217.5 | 9,427.5 | 1.08× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,375.1 | 4,957.9 | 1.08× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 442.1 | 407.7 | 1.08× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 811.8 | 748.6 | 1.08× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,166.6 | 8,447.9 | 1.09× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 442.9 | 408.1 | 1.09× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 441.9 | 407.1 | 1.09× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 441.9 | 406.3 | 1.09× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,602.5 | 4,230.8 | 1.09× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 7,287.7 | 6,694.0 | 1.09× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,561.6 | 4,189.9 | 1.09× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,836.7 | 3,521.7 | 1.09× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 2,801.6 | 2,571.4 | 1.09× faster |
| searchsorted | 1,024 elements | 7,974.0 | 7,314.2 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,415.9 | 8,625.0 | 1.09× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,317.5 | 9,439.2 | 1.09× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 442.5 | 404.6 | 1.09× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 442.3 | 404.4 | 1.09× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,318.3 | 9,433.3 | 1.09× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 10,308.3 | 9,415.8 | 1.09× faster |
| isclose | 128 × 128, strided int64, broadcast column | 53,983.9 | 49,273.9 | 1.10× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 17,722.4 | 16,166.7 | 1.10× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 10,321.7 | 9,414.2 | 1.10× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,816.7 | 8,041.2 | 1.10× faster |
| log10 | 1,024 elements | 3,508.1 | 3,199.5 | 1.10× faster |
| Contour: read-only buffer | 100 × 2, float64 | 329.2 | 300.2 | 1.10× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 329.0 | 300.0 | 1.10× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,564.3 | 4,162.0 | 1.10× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 10,311.7 | 9,399.2 | 1.10× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,350.0 | 9,433.3 | 1.10× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 9,401.7 | 8,565.8 | 1.10× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 10,329.2 | 9,409.2 | 1.10× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 10,339.2 | 9,409.2 | 1.10× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 443.1 | 403.1 | 1.10× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 10,352.5 | 9,411.7 | 1.10× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 443.5 | 402.7 | 1.10× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,514.2 | 46,746.9 | 1.10× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 445.4 | 404.0 | 1.10× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,973.4 | 6,321.9 | 1.10× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,420.0 | 9,445.8 | 1.10× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,676.3 | 2,426.0 | 1.10× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,037.8 | 6,371.3 | 1.10× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,992.4 | 6,329.5 | 1.10× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,026.6 | 6,356.1 | 1.11× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,007.5 | 6,333.4 | 1.11× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 446.0 | 402.9 | 1.11× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,003.8 | 6,325.7 | 1.11× faster |
| log2 | 1,024 elements | 3,241.2 | 2,926.1 | 1.11× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 10,415.8 | 9,401.7 | 1.11× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 10,427.5 | 9,410.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,767.5 | 10,612.5 | 1.11× faster |
| Array method: tolist | 3 elements | 108.7 | 97.8 | 1.11× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,801.5 | 135,734.2 | 1.11× faster |
| log | 1,024 elements | 3,191.9 | 2,870.0 | 1.11× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,915.1 | 135,669.5 | 1.11× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,192.7 | 8,244.8 | 1.11× faster |
| exp | 1,024 elements | 2,700.3 | 2,411.9 | 1.12× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 3,640.0 | 3,250.9 | 1.12× faster |
| Array method: transpose | 1,024 elements | 147.6 | 131.8 | 1.12× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 9,575.0 | 8,545.0 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,374.9 | 9,250.0 | 1.12× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,180.1 | 134,708.3 | 1.12× faster |
| expm1 | 1,024 elements | 3,242.1 | 2,885.0 | 1.12× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,311.2 | 134,633.8 | 1.12× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,557.4 | 4,939.3 | 1.13× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,954.9 | 7,950.4 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,255.4 | 46,315.5 | 1.13× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 303,324.4 | 268,758.2 | 1.13× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 303,354.6 | 268,697.9 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,226.0 | 58,594.9 | 1.13× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,516.8 | 12,841.6 | 1.13× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,500.0 | 12,825.0 | 1.13× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 413.7 | 365.0 | 1.13× faster |
| cos | 1,024 elements | 2,790.1 | 2,460.8 | 1.13× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 303,447.6 | 267,519.0 | 1.13× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 413.1 | 364.2 | 1.13× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 17,180.7 | 15,139.0 | 1.13× faster |
| Contour: minimum identical | 16,384 elements | 3,316.0 | 2,920.2 | 1.14× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 16,264.0 | 14,319.3 | 1.14× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 304,082.8 | 267,570.6 | 1.14× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 687.6 | 605.0 | 1.14× faster |
| Contour: minimum identical | 10,000 elements | 1,933.4 | 1,700.0 | 1.14× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 15,234.6 | 13,387.7 | 1.14× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 17,750.0 | 15,597.3 | 1.14× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 413.5 | 363.3 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 60,130.2 | 52,800.0 | 1.14× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 3,958.4 | 3,472.4 | 1.14× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 413.8 | 362.7 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 197.3 | 172.9 | 1.14× faster |
| sin | 1,024 elements | 2,714.1 | 2,377.5 | 1.14× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,333.9 | 6,417.0 | 1.14× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 656,158.4 | 574,016.6 | 1.14× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 14,666.6 | 12,808.2 | 1.15× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 758,066.6 | 661,866.8 | 1.15× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 14,691.6 | 12,808.2 | 1.15× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 49,819.7 | 43,416.6 | 1.15× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 49,819.3 | 43,402.7 | 1.15× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 49,764.0 | 43,319.7 | 1.15× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 49,972.4 | 43,472.0 | 1.15× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 82,738.3 | 71,760.8 | 1.15× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,755.9 | 2,385.0 | 1.16× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 9,874.2 | 8,540.0 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 916.9 | 792.0 | 1.16× faster |
| Array method: transpose | 3 elements | 154.6 | 133.4 | 1.16× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,754.0 | 2,375.0 | 1.16× faster |
| Contour: read-only buffer | 36 × 2, float64 | 328.7 | 283.1 | 1.16× faster |
| sin out **Below 2.0×** | 512 elements | 1,733.4 | 1,491.7 | 1.16× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,391.6 | 14,941.6 | 1.16× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 764,791.6 | 656,350.0 | 1.17× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,725.0 | 15,208.4 | 1.17× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,831.5 | 2,427.9 | 1.17× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 772,216.6 | 662,083.4 | 1.17× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.9 | 499.9 | 1.17× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,067.8 | 129,273.5 | 1.17× faster |
| Contour: read-only buffer | 12 × 2, float64 | 330.6 | 282.9 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,846.2 | 38,359.2 | 1.17× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 146,946.7 | 125,620.8 | 1.17× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,794.0 | 128,802.2 | 1.17× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,905.3 | 5,882.6 | 1.17× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 662,716.8 | 564,458.4 | 1.17× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 778,625.0 | 663,050.0 | 1.17× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,416.6 | 14,825.0 | 1.17× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 10,333.3 | 8,791.6 | 1.18× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,246.7 | 1,059.2 | 1.18× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 52,361.1 | 44,472.0 | 1.18× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 6,924.3 | 5,878.8 | 1.18× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,433.2 | 14,800.0 | 1.18× faster |
| operator.divmod | 1,024 elements | 2,200.8 | 1,867.5 | 1.18× faster |
| hypot | 1,024 elements | 2,228.8 | 1,891.2 | 1.18× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,850.0 | 15,141.6 | 1.18× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 52,583.4 | 44,597.3 | 1.18× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 52,458.4 | 44,486.3 | 1.18× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 10,369.9 | 8,791.6 | 1.18× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,422.2 | 128,333.6 | 1.18× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 10,101.7 | 8,560.0 | 1.18× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,550.0 | 14,866.6 | 1.18× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,322.9 | 8,734.4 | 1.18× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 52,722.4 | 44,597.0 | 1.18× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 666,541.6 | 563,558.2 | 1.18× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,140.5 | 127,767.9 | 1.18× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,411.5 | 8,791.7 | 1.18× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,256.7 | 1,060.8 | 1.18× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,385.5 | 8,765.6 | 1.18× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 7,734.8 | 6,526.5 | 1.19× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 192.0 | 162.0 | 1.19× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,268.3 | 1,070.0 | 1.19× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 17,616.6 | 14,858.2 | 1.19× faster |
| Contour: isfinite all | 16,384 elements | 2,743.1 | 2,312.5 | 1.19× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 17,616.6 | 14,816.6 | 1.19× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,056.4 | 888.1 | 1.19× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,583.1 | 6,375.0 | 1.19× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,059.1 | 889.9 | 1.19× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,675.0 | 14,850.0 | 1.19× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,073.2 | 901.1 | 1.19× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 3,265.9 | 2,741.7 | 1.19× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,062.6 | 891.9 | 1.19× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,608.6 | 126,262.6 | 1.19× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,359.4 | 8,682.4 | 1.19× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,070.0 | 896.8 | 1.19× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 150,710.5 | 126,302.2 | 1.19× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,752.2 | 126,284.0 | 1.19× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,354.1 | 8,671.9 | 1.19× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,982.4 | 12,547.6 | 1.19× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,751.5 | 126,239.3 | 1.19× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 7,791.6 | 6,522.7 | 1.19× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,348.9 | 8,661.5 | 1.19× faster |
| integer divmod | 1,024 elements, int64 | 2,189.5 | 1,832.3 | 1.19× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,675.0 | 14,791.6 | 1.19× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 7,784.1 | 6,503.8 | 1.20× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 16,049.6 | 13,393.7 | 1.20× faster |
| Arguments: asarray copy | 8 × 3, float64 | 98.1 | 81.9 | 1.20× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 7,837.1 | 6,537.9 | 1.20× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,067.0 | 890.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,252.6 | 1,044.1 | 1.20× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 667,316.6 | 555,591.6 | 1.20× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 7,791.7 | 6,481.1 | 1.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.1 | 416.0 | 1.20× faster |
| Arguments: tobytes order | 8 × 3, float64 | 238.1 | 197.8 | 1.20× faster |
| Arguments: tobytes order | 512 × 3, float64 | 879.2 | 729.2 | 1.21× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 3,643.2 | 3,020.1 | 1.21× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,991.8 | 124,876.1 | 1.21× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 7,852.3 | 6,492.5 | 1.21× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 17,850.0 | 14,758.2 | 1.21× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,109.1 | 124,922.7 | 1.21× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,197.4 | 124,958.3 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,439.8 | 2,015.3 | 1.21× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,123.3 | 124,750.8 | 1.21× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,820.7 | 3,150.8 | 1.21× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 8,866.2 | 7,305.2 | 1.21× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 17,941.6 | 14,766.6 | 1.22× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,598.6 | 7,887.0 | 1.22× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,003.8 | 6,575.7 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,762.2 | 1,445.3 | 1.22× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,575.8 | 6,185.5 | 1.22× faster |
| Arguments: identity dtype | 512 × 512, int64 | 19,745.8 | 16,116.7 | 1.23× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 15,318.1 | 12,469.1 | 1.23× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,959.4 | 4,027.4 | 1.23× faster |
| Arguments: array copy | 8 × 3, float64 | 99.8 | 81.0 | 1.23× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,996.8 | 4,055.9 | 1.23× faster |
| integer mod | 1,024 elements, int64 | 1,793.9 | 1,455.2 | 1.23× faster |
| integer remainder | 1,024 elements, int64 | 1,795.1 | 1,455.2 | 1.23× faster |
| Array method: reshape | 3 elements | 141.5 | 114.6 | 1.23× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,291.8 | 13,191.6 | 1.24× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,983.4 | 12,933.4 | 1.24× faster |
| Arguments: interp boundaries | 512 elements | 1,818.7 | 1,470.9 | 1.24× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 2,817.5 | 2,277.8 | 1.24× faster |
| argsort | 64 × 64, bool, strided axis 0 | 31,212.6 | 25,228.5 | 1.24× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 2,845.2 | 2,299.6 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 532,458.4 | 430,125.0 | 1.24× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 532,525.0 | 430,000.0 | 1.24× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 356.2 | 287.5 | 1.24× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 526,900.0 | 425,216.6 | 1.24× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,546.0 | 4,468.7 | 1.24× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,451.2 | 3,581.7 | 1.24× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,991.8 | 12,858.4 | 1.24× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 16,358.2 | 13,150.0 | 1.24× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 531,075.0 | 426,716.8 | 1.24× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,667.1 | 3,750.0 | 1.24× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,000.0 | 12,850.0 | 1.25× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,004.7 | 4,018.8 | 1.25× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,004.4 | 4,014.1 | 1.25× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,662.9 | 6,136.4 | 1.25× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,708.4 | 6,170.4 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 624.9 | 500.1 | 1.25× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 15,639.2 | 12,510.5 | 1.25× faster |
| integer floor divide | 1,024 elements, int64 | 1,570.0 | 1,255.1 | 1.25× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 2,843.3 | 2,271.8 | 1.25× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 2,884.9 | 2,303.6 | 1.25× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 16,116.8 | 12,866.6 | 1.25× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 79,458.3 | 63,361.0 | 1.25× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 79,458.3 | 63,333.3 | 1.25× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 79,458.3 | 63,305.3 | 1.26× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 4,916.6 | 3,916.9 | 1.26× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 79,611.0 | 63,347.0 | 1.26× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 79,444.3 | 63,166.6 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 79,527.7 | 63,208.4 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 79,388.7 | 63,097.3 | 1.26× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 16,175.0 | 12,850.0 | 1.26× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,250.0 | 3,375.1 | 1.26× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,803.1 | 6,189.4 | 1.26× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 16,200.0 | 12,841.6 | 1.26× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 79,722.0 | 63,194.4 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,590.0 | 5,221.7 | 1.26× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 499.9 | 395.5 | 1.26× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,813.2 | 1,434.3 | 1.26× faster |
| operator.floordiv | 1,024 elements | 1,579.0 | 1,248.0 | 1.27× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 2,882.9 | 2,277.8 | 1.27× faster |
| fmax | 1,024 elements | 512.1 | 404.5 | 1.27× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 462.1 | 364.8 | 1.27× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 27,111.0 | 21,361.0 | 1.27× faster |
| isclose | 128 × 128, strided float64, broadcast column | 51,714.8 | 40,733.2 | 1.27× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.0 | 458.9 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 27,083.3 | 21,305.6 | 1.27× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 2,924.6 | 2,299.6 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 27,097.3 | 21,305.3 | 1.27× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 79,125.0 | 62,111.3 | 1.27× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,104.0 | 7,927.1 | 1.27× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,121.7 | 7,940.6 | 1.27× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 2,940.5 | 2,305.5 | 1.28× faster |
| Array method: tolist.rows | 3 × 3 float64 | 174.0 | 136.4 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 27,236.0 | 21,347.0 | 1.28× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 79,236.0 | 62,097.3 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 79,250.0 | 62,097.3 | 1.28× faster |
| squared length | 16,384 values, packed bool | 753.6 | 590.1 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 79,166.6 | 61,986.0 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 27,125.0 | 21,236.0 | 1.28× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 27,180.6 | 21,278.0 | 1.28× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 27,152.6 | 21,250.0 | 1.28× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 79,403.0 | 62,139.0 | 1.28× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 79,222.3 | 61,986.3 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,129.0 | 4,794.8 | 1.28× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 20,916.7 | 16,361.3 | 1.28× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,024.3 | 3,145.8 | 1.28× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 461.9 | 361.0 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 79,305.7 | 61,986.0 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 2,906.8 | 2,271.8 | 1.28× faster |
| Contour: minimum identical | 4,096 elements | 947.9 | 740.5 | 1.28× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 79,375.0 | 62,000.0 | 1.28× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 2,944.4 | 2,299.6 | 1.28× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,038.2 | 3,152.8 | 1.28× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 11,895.8 | 9,286.4 | 1.28× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 3,848.5 | 3,003.8 | 1.28× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 2,918.7 | 2,277.8 | 1.28× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 11,911.5 | 9,291.7 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 27,263.7 | 21,250.0 | 1.28× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 3,848.4 | 2,996.3 | 1.28× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 461.7 | 359.4 | 1.28× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,033.0 | 3,138.9 | 1.28× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 26,986.0 | 20,999.9 | 1.29× faster |
| count nonzero | 16,384 values, packed bool | 752.6 | 584.8 | 1.29× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 462.5 | 359.2 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 27,055.7 | 20,972.3 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 26,986.0 | 20,916.7 | 1.29× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,052.1 | 3,140.6 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 27,125.0 | 20,999.9 | 1.29× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 11,291.6 | 8,739.6 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 2,938.5 | 2,273.8 | 1.29× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 11,916.6 | 9,218.8 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 27,208.4 | 21,041.7 | 1.29× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 11,916.6 | 9,213.5 | 1.29× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,039.9 | 3,123.3 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 27,055.3 | 20,916.7 | 1.29× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 10,619.0 | 8,208.3 | 1.29× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 2,980.1 | 2,303.6 | 1.29× faster |
| Contour: isfinite all | 10,000 elements | 1,531.2 | 1,183.3 | 1.29× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,045.1 | 3,121.5 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 130.8 | 100.9 | 1.30× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,048.6 | 3,123.3 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 541.1 | 417.0 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 27,125.0 | 20,903.0 | 1.30× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,059.0 | 3,125.0 | 1.30× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 11,286.5 | 8,682.3 | 1.30× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 27,236.1 | 20,944.7 | 1.30× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 696.4 | 534.2 | 1.30× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 11,380.2 | 8,718.8 | 1.31× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 21,398.0 | 16,387.5 | 1.31× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 10,714.3 | 8,202.4 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 10,648.9 | 8,148.7 | 1.31× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,015.9 | 2,307.6 | 1.31× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,045.7 | 2,327.4 | 1.31× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 16,365.7 | 12,503.9 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 114.6 | 87.5 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 10,750.0 | 8,208.4 | 1.31× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 363,012.3 | 277,094.5 | 1.31× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 11,359.4 | 8,656.2 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 10,672.6 | 8,131.0 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 10,678.6 | 8,131.0 | 1.31× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 10,827.4 | 8,244.0 | 1.31× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,025.8 | 2,301.6 | 1.31× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 10,732.1 | 8,160.7 | 1.32× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,073.4 | 2,333.3 | 1.32× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 10,761.8 | 8,160.7 | 1.32× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 562,608.4 | 426,558.4 | 1.32× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 10,738.1 | 8,131.0 | 1.32× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 10,738.1 | 8,125.0 | 1.32× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 10,833.3 | 8,196.4 | 1.32× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 563,641.8 | 426,325.0 | 1.32× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 515,129.1 | 389,354.5 | 1.32× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 1,392.5 | 1,052.5 | 1.32× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 310,008.4 | 234,175.0 | 1.32× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 365,906.8 | 276,121.1 | 1.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 366,164.0 | 275,612.4 | 1.33× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 10,803.6 | 8,131.0 | 1.33× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 10,803.6 | 8,125.0 | 1.33× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 515,457.0 | 387,537.3 | 1.33× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 10,875.0 | 8,172.6 | 1.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 366,180.4 | 275,143.9 | 1.33× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 10,869.0 | 8,160.7 | 1.33× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,508.6 | 1,883.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 499.9 | 375.1 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.1 | 375.1 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 499.9 | 374.9 | 1.33× faster |
| Array method: ravel | 3 elements | 95.2 | 71.4 | 1.33× faster |
| Array method: ravel | 1,024 elements | 95.2 | 71.4 | 1.33× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 515,997.6 | 386,669.4 | 1.33× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 824.9 | 617.7 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 106.5 | 79.6 | 1.34× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,517.7 | 1,881.0 | 1.34× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 515,183.7 | 384,805.3 | 1.34× faster |
| zeros | 1,024 elements | 228.1 | 169.9 | 1.34× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,618.7 | 7,890.8 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 833.0 | 1.35× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 8,928.0 | 6,609.9 | 1.35× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,875.0 | 6,568.2 | 1.35× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 8,943.2 | 6,617.4 | 1.35× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,447.1 | 1,068.6 | 1.35× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,397.7 | 6,193.2 | 1.36× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,683.7 | 7,876.7 | 1.36× faster |
| allclose | 128 × 128, strided float64, broadcast column | 52,704.8 | 38,768.2 | 1.36× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.2 | 3,051.1 | 1.36× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,394.0 | 6,170.5 | 1.36× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,830.6 | 7,223.0 | 1.36× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,155.1 | 3,052.4 | 1.36× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 8,454.5 | 6,208.3 | 1.36× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 158,598.3 | 116,230.8 | 1.36× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 8,465.9 | 6,193.2 | 1.37× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 3,991.3 | 2,918.4 | 1.37× faster |
| Arguments: ravel multi index modes | 8 elements | 621.6 | 453.3 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 334.0 | 1.37× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 26,650.0 | 19,425.0 | 1.37× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 26,666.8 | 19,425.0 | 1.37× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,604.8 | 6,994.2 | 1.37× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,344.2 | 1,705.3 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 332.9 | 1.38× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,024.3 | 2,920.2 | 1.38× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 656,883.4 | 475,633.2 | 1.38× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 160,010.8 | 115,659.2 | 1.38× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 63,388.7 | 45,777.6 | 1.38× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 63,500.0 | 45,833.3 | 1.39× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 14,968.0 | 10,797.9 | 1.39× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 63,403.0 | 45,708.3 | 1.39× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,842.0 | 2,769.5 | 1.39× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 63,680.7 | 45,805.6 | 1.39× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 354.1 | 254.1 | 1.39× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 763.4 | 547.3 | 1.39× faster |
| float64 | scalar 1,024 | 85.8 | 61.5 | 1.40× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 5,811.4 | 4,150.7 | 1.40× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 10,480.6 | 7,484.9 | 1.40× faster |
| float64 | scalar 3 | 85.9 | 61.4 | 1.40× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 61,805.7 | 44,125.0 | 1.40× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 58,180.7 | 41,514.0 | 1.40× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 5,828.3 | 4,157.2 | 1.40× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 61,736.1 | 44,027.7 | 1.40× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,287.5 | 6,623.1 | 1.40× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 58,305.3 | 41,555.7 | 1.40× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 61,778.0 | 44,000.0 | 1.40× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 58,139.1 | 41,389.1 | 1.40× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 58,236.3 | 41,458.3 | 1.40× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 62,055.7 | 44,055.7 | 1.41× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 5,822.0 | 4,132.3 | 1.41× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,984,041.6 | 2,820,408.2 | 1.41× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 5,834.1 | 4,124.0 | 1.41× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,995,558.2 | 1,409,708.4 | 1.42× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 632,557.8 | 446,806.5 | 1.42× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,260.8 | 6,536.5 | 1.42× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,604.8 | 1,836.0 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,059.1 | 2,154.1 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,062.2 | 2,154.0 | 1.42× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 916.9 | 644.4 | 1.42× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 632,928.7 | 444,546.0 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,477.4 | 1,739.3 | 1.42× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,615.0 | 1,835.8 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,477.9 | 1,738.6 | 1.43× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,512.4 | 1,762.8 | 1.43× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,516.4 | 1,765.5 | 1.43× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,212.5 | 850.0 | 1.43× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 635,666.3 | 445,462.5 | 1.43× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 633,507.9 | 443,398.9 | 1.43× faster |
| integer pow | 1,024 elements, int64 | 1,778.4 | 1,242.7 | 1.43× faster |
| integer power | 1,024 elements, int64 | 1,779.8 | 1,242.9 | 1.43× faster |
| integer operator.power | 1,024 elements, int64 | 1,790.7 | 1,250.4 | 1.43× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 340.4 | 237.6 | 1.43× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,189.2 | 2,921.9 | 1.43× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 392.9 | 273.7 | 1.44× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 392.9 | 273.3 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,013.9 | 2,791.7 | 1.44× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 392.7 | 273.1 | 1.44× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 4,194.4 | 2,916.7 | 1.44× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 393.1 | 273.3 | 1.44× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 392.7 | 272.9 | 1.44× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 393.3 | 273.3 | 1.44× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 393.1 | 273.1 | 1.44× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 393.5 | 273.3 | 1.44× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 394.0 | 273.5 | 1.44× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 356.6 | 247.4 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,067.5 | 2,821.4 | 1.44× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 393.8 | 273.1 | 1.44× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 394.4 | 273.5 | 1.44× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 394.2 | 273.3 | 1.44× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,009.0 | 6,939.8 | 1.44× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,208.3 | 2,916.7 | 1.44× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 394.2 | 273.1 | 1.44× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,378.2 | 1,647.7 | 1.44× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 4,204.9 | 2,913.2 | 1.44× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,372.4 | 1,642.8 | 1.44× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,210.0 | 837.5 | 1.44× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 395.6 | 273.5 | 1.45× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 395.2 | 273.1 | 1.45× faster |
| where | 1,024 elements | 1,024.0 | 707.3 | 1.45× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,378.3 | 1,642.0 | 1.45× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 396.2 | 273.5 | 1.45× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 396.2 | 273.5 | 1.45× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,708.1 | 3,249.9 | 1.45× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,389.6 | 1,649.1 | 1.45× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 396.3 | 273.3 | 1.45× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 399.4 | 275.4 | 1.45× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 399.4 | 275.4 | 1.45× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 396.5 | 273.1 | 1.45× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,212.5 | 835.0 | 1.45× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 397.1 | 273.3 | 1.45× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 397.3 | 273.1 | 1.45× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 66,262.7 | 45,532.9 | 1.46× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 304,974.5 | 209,510.1 | 1.46× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 398.5 | 273.3 | 1.46× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 398.8 | 273.3 | 1.46× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 399.0 | 273.3 | 1.46× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 46,055.4 | 31,514.0 | 1.46× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,213.3 | 830.0 | 1.46× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 46,027.7 | 31,472.3 | 1.46× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 46,055.4 | 31,486.3 | 1.46× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,089.3 | 2,795.7 | 1.46× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,544.1 | 6,511.1 | 1.47× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 916.1 | 624.9 | 1.47× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 46,166.7 | 31,486.3 | 1.47× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,129.0 | 2,815.5 | 1.47× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,293.4 | 2,923.6 | 1.47× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 381.2 | 259.6 | 1.47× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,665.0 | 3,173.6 | 1.47× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 133,324.2 | 90,685.8 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,156.8 | 2,823.4 | 1.47× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,298.6 | 2,918.4 | 1.47× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,265.6 | 2,890.6 | 1.48× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,513.8 | 6,445.3 | 1.48× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,123.1 | 2,789.7 | 1.48× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,276.0 | 2,890.6 | 1.48× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,358.3 | 918.0 | 1.48× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,538.7 | 6,440.2 | 1.48× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,625.0 | 3,119.8 | 1.48× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,588.2 | 6,465.7 | 1.48× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 1,356.0 | 914.0 | 1.48× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,200.4 | 2,829.4 | 1.48× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,303.8 | 2,892.4 | 1.49× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 962.1 | 646.5 | 1.49× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,557.9 | 5,744.1 | 1.49× faster |
| dot | 1,024 elements | 503.3 | 337.6 | 1.49× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,250.0 | 2,849.2 | 1.49× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 4,755.1 | 3,187.5 | 1.49× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 3,875.0 | 2,597.4 | 1.49× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 962.9 | 645.0 | 1.49× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 361.1 | 241.9 | 1.49× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,590.6 | 5,751.1 | 1.49× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,319.4 | 2,888.9 | 1.50× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,576.6 | 5,736.0 | 1.50× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 4,723.9 | 3,156.3 | 1.50× faster |
| Contour: bound column add | 1,000 × 2, float64 | 538.1 | 359.4 | 1.50× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 965.8 | 645.0 | 1.50× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,279.8 | 5,527.7 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,353.8 | 903.8 | 1.50× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,603.4 | 5,742.3 | 1.50× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,357.6 | 2,906.3 | 1.50× faster |
| divmod | 1,024 elements | 5,148.1 | 3,433.2 | 1.50× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,666.6 | 3,109.4 | 1.50× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 412.7 | 274.6 | 1.50× faster |
| nvarray | 1,024 elements | 233.1 | 154.8 | 1.51× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 413.1 | 274.4 | 1.51× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,360.6 | 5,531.7 | 1.51× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,385.4 | 2,899.3 | 1.51× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,261.4 | 6,780.3 | 1.51× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 3,889.0 | 2,569.4 | 1.51× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 4,750.0 | 3,135.4 | 1.51× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,710.4 | 22,895.0 | 1.52× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,015.9 | 2,648.8 | 1.52× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,609.4 | 1,720.2 | 1.52× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,859.6 | 6,499.8 | 1.52× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,625.1 | 3,708.1 | 1.52× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,051.6 | 2,670.6 | 1.52× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,609.9 | 1,715.4 | 1.52× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,854.2 | 6,475.6 | 1.52× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,437.7 | 1,601.5 | 1.52× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,287.8 | 6,757.7 | 1.52× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 315.8 | 207.0 | 1.53× faster |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 7,893.3 | 5,173.0 | 1.53× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,378.8 | 6,799.3 | 1.53× faster |
| Arguments: empty dtype | 8 × 3, int64 | 189.0 | 123.7 | 1.53× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,378.8 | 6,795.5 | 1.53× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 959.0 | 625.0 | 1.53× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.1 | 542.0 | 1.54× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 773,658.4 | 502,866.6 | 1.54× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 778,033.2 | 505,358.4 | 1.54× faster |
| Contour: minimum identical | 2,048 elements | 626.3 | 406.8 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,093.2 | 2,656.8 | 1.54× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,115.6 | 723.4 | 1.54× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 4,739.6 | 3,072.9 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,123.0 | 2,672.6 | 1.54× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,470.9 | 1,601.6 | 1.54× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 53,638.7 | 34,750.0 | 1.54× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,343.6 | 1,517.9 | 1.54× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,472.0 | 1,600.7 | 1.54× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 53,583.3 | 34,680.3 | 1.55× faster |
| Output reuse: matmul **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 935.8 | 605.5 | 1.55× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 110,870.0 | 71,726.7 | 1.55× faster |
| Arguments: unique equal nan | 512 elements | 7,420.8 | 4,800.0 | 1.55× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,961.5 | 3,205.9 | 1.55× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 53,805.7 | 34,750.0 | 1.55× faster |
| vecdot | 1,024 elements | 627.4 | 405.1 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,920.3 | 1,238.9 | 1.55× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 53,875.0 | 34,750.0 | 1.55× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 131,170.8 | 84,565.8 | 1.55× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,150.8 | 2,674.6 | 1.55× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 719,241.8 | 463,366.6 | 1.55× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 9,488.6 | 6,109.8 | 1.55× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 9,492.4 | 6,109.9 | 1.55× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,471.7 | 1,590.8 | 1.55× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,129.0 | 2,656.8 | 1.55× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,125.2 | 7,799.4 | 1.55× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,462.1 | 6,083.3 | 1.56× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 291.4 | 187.3 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 1,875.1 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 323.2 | 207.7 | 1.56× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,666.7 | 1,070.8 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 322.3 | 207.0 | 1.56× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,454.5 | 6,072.0 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,200.4 | 2,686.5 | 1.56× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 198.5 | 126.9 | 1.56× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,954.5 | 6,356.1 | 1.57× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,242.1 | 2,704.4 | 1.57× faster |
| where(condition): 2d | 8 × 2 | 425.0 | 270.8 | 1.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,918.0 | 1,221.7 | 1.57× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,155.1 | 3,283.5 | 1.57× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,010.0 | 642.7 | 1.57× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,432,416.6 | 2,820,025.0 | 1.57× faster |
| prod | 1,024 elements | 2,143.5 | 1,361.5 | 1.57× faster |
| sqrt | 1,024 elements | 615.0 | 390.5 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,915.5 | 1,216.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,875.0 | 1.58× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,011.7 | 640.6 | 1.58× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,010.8 | 639.4 | 1.58× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 214.4 | 135.5 | 1.58× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,016.5 | 641.7 | 1.58× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 10,041.7 | 6,337.1 | 1.58× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 5,052.1 | 3,184.0 | 1.59× faster |
| arange: integer step float dtype | 10,000 elements | 3,460.6 | 2,178.0 | 1.59× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 438,758.2 | 276,016.6 | 1.59× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 10,090.9 | 6,337.1 | 1.59× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,789.4 | 5,506.7 | 1.60× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 5,081.6 | 3,178.8 | 1.60× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,557.4 | 6,604.1 | 1.60× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 10,619.9 | 6,640.7 | 1.60× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 10,588.5 | 6,614.5 | 1.60× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 722.1 | 451.0 | 1.60× faster |
| iterable | 1,024 elements | 90.7 | 56.7 | 1.60× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,578.1 | 6,599.0 | 1.60× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,098.5 | 6,284.1 | 1.61× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,368.6 | 851.3 | 1.61× faster |
| iterable | 3 elements | 91.5 | 56.9 | 1.61× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 414.2 | 257.5 | 1.61× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,768.0 | 2,961.9 | 1.61× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 415.0 | 257.5 | 1.61× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 441,783.4 | 274,083.4 | 1.61× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 414.8 | 257.3 | 1.61× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 73,396.3 | 45,519.6 | 1.61× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 415.0 | 257.3 | 1.61× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 5,041.7 | 3,125.0 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 415.8 | 257.5 | 1.61× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 415.6 | 257.3 | 1.62× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 416.0 | 257.5 | 1.62× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 416.0 | 257.5 | 1.62× faster |
| arange: float stop | 10,000 elements | 3,459.3 | 2,140.7 | 1.62× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 416.0 | 257.3 | 1.62× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 867,725.0 | 536,425.0 | 1.62× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 416.3 | 257.3 | 1.62× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 416.5 | 257.3 | 1.62× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 416.9 | 257.5 | 1.62× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 416.9 | 257.3 | 1.62× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 417.3 | 257.5 | 1.62× faster |
| Contour: column slice add | 1,000 × 2, float64 | 767.9 | 473.7 | 1.62× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 292.9 | 180.5 | 1.62× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,960.4 | 5,517.1 | 1.62× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 417.9 | 257.3 | 1.62× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 417.9 | 257.3 | 1.62× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 812.5 | 499.9 | 1.63× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 418.8 | 257.5 | 1.63× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 418.5 | 257.3 | 1.63× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 418.5 | 257.3 | 1.63× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 418.7 | 257.3 | 1.63× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 19,322.2 | 11,868.0 | 1.63× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 419.0 | 257.3 | 1.63× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 717.2 | 440.4 | 1.63× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 419.2 | 257.3 | 1.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,954.4 | 1,199.5 | 1.63× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,541.7 | 7,079.2 | 1.63× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,548.0 | 7,080.1 | 1.63× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,537.5 | 941.7 | 1.63× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 816.7 | 500.0 | 1.63× faster |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,568.2 | 7,082.0 | 1.63× faster |
| unravel index | 1,024 elements | 1,880.7 | 1,151.2 | 1.63× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 420.4 | 257.3 | 1.63× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,562.7 | 7,076.2 | 1.63× faster |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,568.9 | 7,079.6 | 1.63× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 420.8 | 257.5 | 1.63× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,367.3 | 836.5 | 1.63× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,577.4 | 7,081.0 | 1.63× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 123,196.7 | 75,344.2 | 1.64× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,580.6 | 7,076.2 | 1.64× faster |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,556.9 | 7,061.1 | 1.64× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,598.0 | 7,085.8 | 1.64× faster |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,590.8 | 7,080.3 | 1.64× faster |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,562.8 | 7,062.0 | 1.64× faster |
| in-place true divide | 1,024 elements | 749.9 | 458.0 | 1.64× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 435,291.6 | 265,475.0 | 1.64× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,612.0 | 7,078.2 | 1.64× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,614.9 | 7,076.7 | 1.64× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 441.3 | 268.7 | 1.64× faster |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,593.5 | 7,057.7 | 1.64× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,626.0 | 7,075.8 | 1.64× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,639.8 | 7,081.1 | 1.64× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,637.6 | 7,079.1 | 1.64× faster |
| arange: fractional step | 10,000 elements | 3,511.7 | 2,136.0 | 1.64× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,628.9 | 7,073.3 | 1.64× faster |
| arange: descending float | 10,000 elements | 3,512.6 | 2,135.6 | 1.64× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 426.9 | 259.2 | 1.65× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 442.1 | 268.3 | 1.65× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 442.1 | 268.3 | 1.65× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 442.3 | 268.3 | 1.65× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 442.3 | 268.3 | 1.65× faster |
| where(condition): 1d | 8 elements | 254.2 | 154.2 | 1.65× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 442.1 | 268.1 | 1.65× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 293.5 | 178.0 | 1.65× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 442.5 | 268.3 | 1.65× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 442.9 | 268.5 | 1.65× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 442.7 | 268.3 | 1.65× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 442.5 | 268.1 | 1.65× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 442.5 | 268.1 | 1.65× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 442.5 | 268.1 | 1.65× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 442.9 | 268.3 | 1.65× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 442.7 | 268.1 | 1.65× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 428.1 | 259.2 | 1.65× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 444.4 | 268.5 | 1.65× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,837.2 | 5,943.2 | 1.66× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 11,730.3 | 7,086.8 | 1.66× faster |
| Column-major output: less | 99 × 331, float64, transposed | 11,732.2 | 7,084.1 | 1.66× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,844.7 | 5,943.2 | 1.66× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 447.5 | 270.0 | 1.66× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,948.7 | 22,894.4 | 1.66× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 11,748.6 | 7,086.3 | 1.66× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 444.6 | 268.1 | 1.66× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 11,703.5 | 7,057.7 | 1.66× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 445.0 | 268.3 | 1.66× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 445.4 | 268.5 | 1.66× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,840.9 | 5,931.8 | 1.66× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 11,709.3 | 7,056.6 | 1.66× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 12,132.9 | 7,310.8 | 1.66× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 445.2 | 268.1 | 1.66× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 445.6 | 268.3 | 1.66× faster |
| squared length | 1,024 elements | 518.5 | 312.2 | 1.66× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 449.0 | 270.2 | 1.66× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 445.6 | 268.1 | 1.66× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 446.0 | 268.3 | 1.66× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 446.3 | 268.3 | 1.66× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 446.3 | 268.3 | 1.66× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,859.8 | 5,928.1 | 1.66× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,619.0 | 3,377.0 | 1.66× faster |
| empty | 1,024 elements | 139.7 | 83.9 | 1.66× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.1 | 500.1 | 1.67× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 27,385.5 | 16,432.4 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,041.9 | 624.9 | 1.67× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 11,765.9 | 7,052.8 | 1.67× faster |
| arange: float dtype | 10,000 elements | 3,459.3 | 2,073.3 | 1.67× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 27,411.5 | 16,427.1 | 1.67× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 27,448.0 | 16,442.6 | 1.67× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,613.1 | 3,361.1 | 1.67× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 27,437.5 | 16,416.6 | 1.67× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,599.2 | 3,349.2 | 1.67× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 270.2 | 161.5 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,957.8 | 1,169.4 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,909.2 | 1,140.3 | 1.67× faster |
| arange: integer step float dtype | 576 elements | 477.2 | 285.0 | 1.67× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 760.2 | 453.5 | 1.68× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 713.5 | 425.5 | 1.68× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,647.7 | 5,155.3 | 1.68× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 452.3 | 269.6 | 1.68× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,617.1 | 3,347.2 | 1.68× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,433.3 | 853.8 | 1.68× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 453.1 | 269.6 | 1.68× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 435.0 | 258.7 | 1.68× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 271.1 | 161.3 | 1.68× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 434.4 | 258.1 | 1.68× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,582.6 | 1,532.9 | 1.68× faster |
| Contour: isfinite all | 4,096 elements | 996.5 | 590.3 | 1.69× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 449.0 | 265.6 | 1.69× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,674.2 | 5,125.0 | 1.69× faster |
| integer multiply | 1,024 elements, int64 | 706.6 | 417.1 | 1.69× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,890.2 | 4,651.4 | 1.70× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,897.7 | 4,655.3 | 1.70× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,969.7 | 4,697.0 | 1.70× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,981.1 | 4,700.8 | 1.70× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,666.7 | 2,159.1 | 1.70× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 8,712.1 | 5,128.7 | 1.70× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 1,848.5 | 1,088.1 | 1.70× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,937.5 | 1,728.9 | 1.70× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 279.4 | 164.4 | 1.70× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 416.5 | 1.70× faster |
| nvarray | 3 elements | 121.0 | 71.1 | 1.70× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 709.0 | 416.1 | 1.70× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,374.9 | 5,499.9 | 1.70× faster |
| Array protocol: unpickle | 1,024 int64 elements | 1,986.6 | 1,163.8 | 1.71× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.9 | 1,708.0 | 1.71× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,433.3 | 839.1 | 1.71× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 1,466.7 | 858.4 | 1.71× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 556.7 | 325.6 | 1.71× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,693.2 | 2,159.1 | 1.71× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,375.2 | 5,479.6 | 1.71× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 3,791.6 | 2,215.9 | 1.71× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,703.4 | 6,250.7 | 1.71× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,462.2 | 853.2 | 1.71× faster |
| empty | 3 elements | 114.9 | 67.1 | 1.71× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 1,867.5 | 1,089.0 | 1.71× faster |
| arcsinh | 3 elements | 251.2 | 146.5 | 1.72× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 1,517.3 | 884.0 | 1.72× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 3,784.1 | 2,204.5 | 1.72× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,937.6 | 1,708.0 | 1.72× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 8,806.8 | 5,117.4 | 1.72× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,616.9 | 1,520.5 | 1.72× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,745.9 | 1,593.7 | 1.72× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,010.6 | 585.6 | 1.73× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 710.6 | 411.5 | 1.73× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 377.1 | 218.3 | 1.73× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 372.4 | 215.4 | 1.73× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 357.4 | 206.4 | 1.73× faster |
| zeros | 3 elements | 122.2 | 70.5 | 1.73× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 143,657.5 | 82,869.2 | 1.73× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,305,616.6 | 2,482,383.4 | 1.73× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 264.4 | 152.4 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,958.8 | 1,128.6 | 1.74× faster |
| sin out **Below 2.0×** | 8 elements | 260.4 | 150.0 | 1.74× faster |
| Array method: copy | 1,024 elements | 328.9 | 189.4 | 1.74× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,459.6 | 839.8 | 1.74× faster |
| left shift | 1,024 elements | 448.9 | 258.1 | 1.74× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,158,733.4 | 1,240,816.6 | 1.74× faster |
| Array method: flatten | 1,024 elements | 333.8 | 191.8 | 1.74× faster |
| Arguments: empty dtype | 512 × 3, int64 | 225.0 | 129.2 | 1.74× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 239.5 | 137.5 | 1.74× faster |
| in-place power | 3 elements | 290.9 | 166.9 | 1.74× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 361.7 | 207.5 | 1.74× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 360.8 | 206.7 | 1.75× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,563.1 | 2,040.2 | 1.75× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 8, float64 | 144,483.3 | 82,659.2 | 1.75× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 374.9 | 214.5 | 1.75× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,571.1 | 2,041.8 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 729.5 | 417.0 | 1.75× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 115,700.0 | 66,135.8 | 1.75× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,559.2 | 7,170.6 | 1.75× faster |
| integer operator.multiply | 1,024 elements, int64 | 723.1 | 412.8 | 1.75× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,272.9 | 8,716.7 | 1.75× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 291.6 | 166.1 | 1.75× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 33,410.6 | 19,036.8 | 1.76× faster |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 17,088.1 | 9,733.1 | 1.76× faster |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 17,103.4 | 9,736.0 | 1.76× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 115,251.7 | 65,517.5 | 1.76× faster |
| frombuffer.writable | 3 elements | 146.9 | 83.4 | 1.76× faster |
| interp.periodic | 1,024 elements | 21,775.4 | 12,367.5 | 1.76× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,554.5 | 882.7 | 1.76× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 259.1 | 147.0 | 1.76× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 713.5 | 404.7 | 1.76× faster |
| square | 1,024 elements | 407.8 | 230.5 | 1.77× faster |
| sqrt out **Below 2.0×** | 512 elements | 450.0 | 254.2 | 1.77× faster |
| isinf | 1,024 elements | 385.7 | 217.8 | 1.77× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 363.3 | 205.0 | 1.77× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,750.0 | 5,499.9 | 1.77× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.1 | 374.9 | 1.78× faster |
| arcsin | 3 elements | 245.6 | 138.0 | 1.78× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 14,968.8 | 8,395.8 | 1.78× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 270.6 | 151.7 | 1.78× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 289.0 | 161.9 | 1.79× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,550.6 | 868.6 | 1.79× faster |
| integer power | 3 elements, int64 | 247.8 | 138.8 | 1.79× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,618.4 | 1,466.4 | 1.79× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,562.5 | 875.0 | 1.79× faster |
| integer pow | 3 elements, int64 | 247.9 | 138.8 | 1.79× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,617.7 | 1,464.2 | 1.79× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 16,348.5 | 9,143.9 | 1.79× faster |
| arange: integer step | 10,000 elements | 1,710.2 | 956.5 | 1.79× faster |
| count nonzero | 3 elements | 162.8 | 91.0 | 1.79× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 16,340.9 | 9,136.4 | 1.79× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 14,979.1 | 8,375.0 | 1.79× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 289.1 | 161.5 | 1.79× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 60,383.4 | 33,725.0 | 1.79× faster |
| Arguments: unravel index order | 8 coordinates, F order | 636.7 | 355.3 | 1.79× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,614.0 | 1,457.6 | 1.79× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,593.6 | 1,444.5 | 1.80× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,530,291.8 | 1,409,008.4 | 1.80× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,812.4 | 5,458.5 | 1.80× faster |
| variable-count repeat | 8 elements, float64, contiguous | 749.9 | 417.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 749.9 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 749.9 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 749.9 | 417.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,667.0 | 1.80× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,718.7 | 7,066.5 | 1.80× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,602.3 | 1,445.2 | 1.80× faster |
| concatenate | 1,024 elements | 693.6 | 385.1 | 1.80× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 288.5 | 160.0 | 1.80× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,996.4 | 2,215.5 | 1.80× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,535.1 | 1,405.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,458.9 | 1,916.9 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,707.8 | 1,499.9 | 1.81× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 5,273.4 | 2,920.6 | 1.81× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.5 | 1,499.9 | 1.81× faster |
| frombuffer.writable | 1,024 elements | 151.3 | 83.8 | 1.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 863.0 | 477.6 | 1.81× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 262.9 | 145.3 | 1.81× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 6,738.7 | 3,724.4 | 1.81× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 72,648.5 | 40,135.2 | 1.81× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 319.0 | 176.1 | 1.81× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 765.3 | 422.5 | 1.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 494.0 | 272.6 | 1.81× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 405.7 | 223.6 | 1.81× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,616.9 | 1,442.2 | 1.81× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 | 2,622.1 | 1,443.7 | 1.82× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 140,326.7 | 77,231.7 | 1.82× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 7, float64 | 139,590.0 | 76,777.5 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,916.5 | 1,053.4 | 1.82× faster |
| Array method: astype | 3 elements | 207.6 | 114.1 | 1.82× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 343.3 | 188.6 | 1.82× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,637.5 | 1,448.4 | 1.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 506.3 | 277.9 | 1.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,542.1 | 1,937.5 | 1.83× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 869.9 | 475.8 | 1.83× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,633.8 | 1,440.1 | 1.83× faster |
| Arguments: bincount minlength | 8 elements | 306.5 | 167.5 | 1.83× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 462.7 | 252.3 | 1.83× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 463.1 | 252.5 | 1.83× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 463.5 | 252.7 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,002.3 | 2,180.3 | 1.84× faster |
| isfinite | 1,024 elements | 372.6 | 202.9 | 1.84× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 463.3 | 252.3 | 1.84× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 463.3 | 252.3 | 1.84× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 464.2 | 252.7 | 1.84× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 463.5 | 252.3 | 1.84× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 464.0 | 252.5 | 1.84× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 464.4 | 252.7 | 1.84× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 266.7 | 145.1 | 1.84× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,958.2 | 1,065.5 | 1.84× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 464.2 | 252.5 | 1.84× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 465.0 | 252.9 | 1.84× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 464.0 | 252.3 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,009.9 | 2,180.2 | 1.84× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 464.8 | 252.5 | 1.84× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 464.6 | 252.3 | 1.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 880.3 | 477.6 | 1.84× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 465.6 | 252.5 | 1.84× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 465.8 | 252.5 | 1.84× faster |
| squared length | 128 values, stepped bool | 204.0 | 110.5 | 1.85× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,524.1 | 1,367.7 | 1.85× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 330.2 | 178.9 | 1.85× faster |
| right shift | 1,024 elements | 479.3 | 259.5 | 1.85× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 466.9 | 252.5 | 1.85× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 466.9 | 252.5 | 1.85× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 466.7 | 252.3 | 1.85× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 467.1 | 252.5 | 1.85× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 466.9 | 252.3 | 1.85× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 467.3 | 252.5 | 1.85× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 322.9 | 174.5 | 1.85× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 2,646.9 | 1,429.1 | 1.85× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 467.3 | 252.3 | 1.85× faster |
| arange: bool | 1 elements | 188.5 | 101.8 | 1.85× faster |
| sinh | 3 elements | 239.9 | 129.5 | 1.85× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 467.9 | 252.5 | 1.85× faster |
| inner | 1,024 elements | 626.3 | 337.9 | 1.85× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 251.2 | 135.5 | 1.85× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 2,645.5 | 1,426.9 | 1.85× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 527.8 | 284.4 | 1.86× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 21,125.0 | 11,375.0 | 1.86× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 820.8 | 441.7 | 1.86× faster |
| power | 3 elements | 265.0 | 142.5 | 1.86× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 318.6 | 171.2 | 1.86× faster |
| pow | 3 elements | 265.5 | 142.6 | 1.86× faster |
| true divide | 1,024 elements | 472.2 | 253.6 | 1.86× faster |
| operator.left shift | 1,024 elements | 465.2 | 249.7 | 1.86× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 40,611.0 | 21,791.6 | 1.86× faster |
| trunc | 1,024 elements | 414.3 | 222.3 | 1.86× faster |
| divide | 1,024 elements | 472.7 | 253.6 | 1.86× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 40,750.0 | 21,861.0 | 1.86× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,663.1 | 20,204.6 | 1.86× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,597.4 | 21,777.7 | 1.86× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 474.0 | 254.2 | 1.86× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 472.9 | 253.5 | 1.87× faster |
| minimum | 1,024 elements | 485.1 | 260.0 | 1.87× faster |
| squared distance | 1,024 elements | 948.4 | 507.8 | 1.87× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 775.4 | 415.0 | 1.87× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 320.5 | 171.6 | 1.87× faster |
| maximum | 1,024 elements | 485.3 | 259.6 | 1.87× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 473.7 | 253.3 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,951.7 | 1,043.6 | 1.87× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,625.0 | 21,722.0 | 1.87× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,107.8 | 52,366.1 | 1.87× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 16,352.3 | 8,719.7 | 1.88× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,983.9 | 15,979.2 | 1.88× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,240.5 | 52,345.9 | 1.88× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 16,329.5 | 8,700.7 | 1.88× faster |
| arange: float stop | 576 elements | 476.5 | 253.9 | 1.88× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 477.5 | 254.4 | 1.88× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 317.7 | 169.2 | 1.88× faster |
| integer operator.power | 3 elements, int64 | 261.0 | 139.0 | 1.88× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 322.0 | 171.4 | 1.88× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 138,329.2 | 73,505.8 | 1.88× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 322.7 | 171.5 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 391.3 | 207.7 | 1.88× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,041.9 | 1,083.6 | 1.88× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 479.2 | 254.2 | 1.89× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 371.4 | 197.0 | 1.89× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 391.6 | 207.7 | 1.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 1,833.1 | 1.89× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 319.8 | 169.5 | 1.89× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 707.9 | 375.1 | 1.89× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 130,035.0 | 68,892.5 | 1.89× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 138,275.0 | 73,250.0 | 1.89× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 325.8 | 172.6 | 1.89× faster |
| in-place multiply | 1,024 elements | 707.9 | 374.9 | 1.89× faster |
| log1p | 3 elements | 242.2 | 128.1 | 1.89× faster |
| exp | 3 elements | 237.5 | 125.6 | 1.89× faster |
| Array protocol: unpickle | 3 int64 elements | 1,874.3 | 990.9 | 1.89× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 6, float64 | 130,723.3 | 69,073.3 | 1.89× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 324.9 | 171.7 | 1.89× faster |
| Column-major output: square | 15 × 9, float64, transposed | 327.1 | 172.8 | 1.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 515.4 | 272.2 | 1.89× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 320.4 | 169.2 | 1.89× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 595.9 | 314.5 | 1.89× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 325.5 | 171.7 | 1.90× faster |
| log10 | 3 elements | 240.0 | 126.6 | 1.90× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 375.7 | 198.1 | 1.90× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 325.2 | 171.5 | 1.90× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.1 | 417.0 | 1.90× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 138,125.0 | 72,666.6 | 1.90× faster |
| arctan | 3 elements | 241.1 | 126.6 | 1.91× faster |
| column stack | 1,024 elements | 1,861.0 | 976.6 | 1.91× faster |
| arange: bool | 2 elements | 194.2 | 101.9 | 1.91× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 322.7 | 169.2 | 1.91× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 323.2 | 169.4 | 1.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,833.9 | 1.91× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 228,550.7 | 119,741.8 | 1.91× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 381.7 | 199.9 | 1.91× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 228,771.5 | 119,646.5 | 1.91× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 324.3 | 169.6 | 1.91× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 323.1 | 169.0 | 1.91× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 259.4 | 135.6 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,790.9 | 1,458.0 | 1.91× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 383.2 | 200.0 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 958.6 | 500.1 | 1.92× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 360.0 | 187.5 | 1.92× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 79,819.4 | 41,527.7 | 1.92× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 292,958.4 | 152,400.0 | 1.92× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 293,091.8 | 152,375.0 | 1.92× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 15,909.0 | 8,270.0 | 1.92× faster |
| expm1 | 3 elements | 239.3 | 124.4 | 1.92× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 334.5 | 173.9 | 1.92× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 629.6 | 327.1 | 1.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,729.5 | 1,417.0 | 1.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 79,736.3 | 41,361.0 | 1.93× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 760.9 | 394.7 | 1.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 79,764.0 | 41,277.7 | 1.93× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 381.9 | 197.6 | 1.93× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 360.8 | 186.7 | 1.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 79,819.6 | 41,291.7 | 1.93× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,658.6 | 1,375.0 | 1.93× faster |
| log2 | 3 elements | 239.5 | 123.9 | 1.93× faster |
| Arguments: divmod partial out **Below 2.0×** | 512 × 3, float64 | 7,841.7 | 4,054.2 | 1.93× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,645.5 | 1,367.7 | 1.93× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 27,111.0 | 14,014.0 | 1.93× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,644.7 | 1,367.0 | 1.93× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 27,069.3 | 13,986.4 | 1.94× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,664.5 | 1,375.0 | 1.94× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,561.3 | 6,480.8 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 27,111.3 | 13,986.4 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 3,968.2 | 2,045.7 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 3,968.2 | 2,045.6 | 1.94× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 669.3 | 344.9 | 1.94× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 10,601.1 | 5,458.3 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 27,180.7 | 13,986.0 | 1.94× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 545.0 | 280.4 | 1.94× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 713.9 | 367.2 | 1.94× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 10,601.1 | 5,452.4 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 3,956.4 | 2,033.7 | 1.95× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 687.5 | 353.4 | 1.95× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 10,601.1 | 5,446.4 | 1.95× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,269.6 | 2,707.3 | 1.95× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 357.1 | 183.4 | 1.95× faster |
| size | 3 elements | 141.4 | 72.6 | 1.95× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 10,607.2 | 5,446.4 | 1.95× faster |
| log | 3 elements | 240.9 | 123.6 | 1.95× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,679.1 | 1,374.3 | 1.95× faster |
| Arguments: bincount weights | 8 elements | 329.5 | 169.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,124.3 | 1,088.9 | 1.95× faster |
| operator.right shift | 1,024 elements | 493.0 | 252.6 | 1.95× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 3,966.2 | 2,031.8 | 1.95× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 688.8 | 352.5 | 1.95× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,644.0 | 1,353.1 | 1.95× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,640.3 | 1,350.9 | 1.95× faster |
| size | 1,024 elements | 141.4 | 72.3 | 1.96× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,526.0 | 780.4 | 1.96× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,644.7 | 1,351.6 | 1.96× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,345.4 | 3,753.5 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 718.3 | 366.9 | 1.96× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 356.4 | 181.9 | 1.96× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,697.4 | 1,376.5 | 1.96× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 537.5 | 274.3 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 668.0 | 340.7 | 1.96× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 386.7 | 197.1 | 1.96× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 384.9 | 196.1 | 1.96× faster |
| Output reuse: 2D minimum with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 246,460.7 | 125,578.7 | 1.96× faster |
| rint | 1,024 elements | 408.0 | 207.8 | 1.96× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,655.7 | 1,352.3 | 1.96× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 223.5 | 113.8 | 1.96× faster |
| Column-major output: square | 16 × 8, float64, transposed | 327.4 | 166.7 | 1.96× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 550.5 | 280.2 | 1.96× faster |
| Column-major output: add | 15 × 9, int64, transposed | 356.7 | 181.5 | 1.97× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 576 × 3 | 2,658.6 | 1,352.3 | 1.97× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 152,346.7 | 77,473.3 | 1.97× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 152,224.2 | 77,380.0 | 1.97× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,366.7 | 3,744.6 | 1.97× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 289.1 | 146.9 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,924.5 | 977.7 | 1.97× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,108.9 | 125,533.2 | 1.97× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,724.7 | 6,460.0 | 1.97× faster |
| Output reuse: 2D maximum with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 247,151.9 | 125,444.4 | 1.97× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 199,614.6 | 101,250.0 | 1.97× faster |
| Contour: same column | 10,000 × 2, float64 | 152.1 | 77.1 | 1.97× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 365.0 | 185.0 | 1.97× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,678.3 | 125,477.5 | 1.97× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 672.0 | 340.3 | 1.97× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 360.6 | 182.6 | 1.97× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 286.5 | 145.0 | 1.98× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 199,801.7 | 101,122.6 | 1.98× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 359.0 | 181.6 | 1.98× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 199,375.1 | 100,841.1 | 1.98× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 582.5 | 294.5 | 1.98× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 546.1 | 276.0 | 1.98× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 680.8 | 344.1 | 1.98× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 360.1 | 182.0 | 1.98× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 153,368.3 | 77,476.7 | 1.98× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 199,459.2 | 100,746.7 | 1.98× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,934.0 | 2,994.6 | 1.98× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 283.4 | 143.0 | 1.98× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 145,609.2 | 73,439.2 | 1.98× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 361.5 | 182.3 | 1.98× faster |
| ndim | 3 elements | 117.4 | 59.2 | 1.98× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 47,708.3 | 24,027.7 | 1.99× faster |
| ndim | 1,024 elements | 117.7 | 59.3 | 1.99× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 470.8 | 237.1 | 1.99× faster |
| Column-major output: add | 15 × 9, float64, transposed | 354.1 | 178.1 | 1.99× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 354.9 | 178.5 | 1.99× faster |
| bitwise and | 1,024 elements | 434.6 | 218.6 | 1.99× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 487.9 | 245.3 | 1.99× faster |
| bitwise or | 1,024 elements | 434.5 | 218.4 | 1.99× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 291.3 | 146.4 | 1.99× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 576 × 3 | 2,684.2 | 1,348.7 | 1.99× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 307,125.0 | 154,225.0 | 1.99× faster |
| integer subtract | 1,024 elements, int64 | 437.2 | 219.4 | 1.99× faster |
| arange: integer step | 576 elements | 399.5 | 200.3 | 1.99× faster |
| Contour: same column | 1,000 × 2, float64 | 145.8 | 73.1 | 1.99× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 351.7 | 176.2 | 2.00× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 280,048.4 | 140,177.9 | 2.00× faster |
| integer add | 1,024 elements, int64 | 436.7 | 218.6 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.1 | 333.9 | 2.00× faster |
| Contour: same column | 40 × 2, float64 | 145.8 | 72.9 | 2.00× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 289.4 | 144.7 | 2.00× faster |
| bitwise xor | 1,024 elements | 437.3 | 218.6 | 2.00× faster |
| squared length | 128 values, packed bool | 154.8 | 77.3 | 2.00× faster |
| Arguments: empty like shape | 8 × 3, float64 | 262.5 | 131.0 | 2.00× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,044.5 | 46,876.9 | 2.01× faster |
| Output reuse: absolute | 15 × 9, float64, column-major input and output | 291.1 | 145.1 | 2.01× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,034.1 | 46,864.2 | 2.01× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 4,089.9 | 2,037.8 | 2.01× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 659,058.4 | 328,308.2 | 2.01× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 361.3 | 179.8 | 2.01× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 232.7 | 115.7 | 2.01× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,858.9 | 1,918.1 | 2.01× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,112.7 | 46,752.0 | 2.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,159.2 | 1,072.6 | 2.01× faster |
| integer operator.matmul | 1,024 elements, int64 | 825.1 | 409.8 | 2.01× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 308,525.0 | 153,225.0 | 2.01× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,102.9 | 46,732.5 | 2.01× faster |
| Column-major output: add | 16 × 8, int64, transposed | 353.4 | 175.4 | 2.01× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 308,800.0 | 153,233.2 | 2.02× faster |
| where(condition): 1d | 512 elements | 1,066.7 | 529.2 | 2.02× faster |
| add | 1,024 elements | 442.3 | 219.2 | 2.02× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 310,075.0 | 153,675.0 | 2.02× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 611.4 | 302.8 | 2.02× faster |
| Output reuse: assign bool to float | 576 elements | 321.7 | 159.3 | 2.02× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 362.0 | 179.2 | 2.02× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,432.3 | 4,666.8 | 2.02× faster |
| subtract | 1,024 elements | 443.7 | 219.4 | 2.02× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 379.4 | 187.4 | 2.02× faster |
| matmul | 1,024 elements | 644.8 | 318.5 | 2.02× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,432.4 | 4,656.2 | 2.03× faster |
| signbit | 1,024 elements | 354.6 | 175.0 | 2.03× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,331,316.8 | 656,358.4 | 2.03× faster |
| multiply | 1,024 elements | 443.6 | 218.7 | 2.03× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 390.8 | 192.5 | 2.03× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 290.0 | 142.8 | 2.03× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 290.4 | 142.9 | 2.03× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 357.9 | 176.0 | 2.03× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 364.4 | 179.2 | 2.03× faster |
| Column-major output: add | 16 × 8, float64, transposed | 357.6 | 175.6 | 2.04× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,494.9 | 4,661.5 | 2.04× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 47,722.1 | 23,416.7 | 2.04× faster |
| Arguments: sort axis | 8 × 3, float64 | 755.0 | 370.3 | 2.04× faster |
| arctan2 | 3 elements | 256.9 | 126.0 | 2.04× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 366.2 | 179.4 | 2.04× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 104,611.4 | 51,222.4 | 2.04× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,536.5 | 4,666.6 | 2.04× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 104,666.7 | 51,180.7 | 2.05× faster |
| Arguments: ravel multi index modes | 512 elements | 2,106.2 | 1,029.1 | 2.05× faster |
| floor | 1,024 elements | 392.8 | 191.9 | 2.05× faster |
| frombuffer | 1,024 elements | 165.1 | 80.6 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 707.8 | 345.1 | 2.05× faster |
| Array method: flatten | 3 elements | 171.1 | 83.4 | 2.05× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 150,629.2 | 73,379.2 | 2.05× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,113.6 | 116,882.6 | 2.05× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,142.5 | 1,042.6 | 2.05× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,345.0 | 116,957.6 | 2.05× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 339.2 | 165.0 | 2.06× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 72,458.3 | 35,234.2 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 286.4 | 139.2 | 2.06× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 378.9 | 184.1 | 2.06× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.4 | 1,415.8 | 2.06× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,923.5 | 116,951.7 | 2.06× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,856.1 | 1,871.6 | 2.06× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 241,046.4 | 116,969.2 | 2.06× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 241,415.8 | 116,911.5 | 2.06× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 568.9 | 275.4 | 2.07× faster |
| operator.matmul | 1,024 elements | 646.9 | 313.1 | 2.07× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 160,198.3 | 77,516.7 | 2.07× faster |
| Output reuse: assign int to float | 576 elements | 325.2 | 157.3 | 2.07× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 322.1 | 155.7 | 2.07× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.4 | 150.0 | 2.07× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 47,653.1 | 23,027.7 | 2.07× faster |
| Array method: copy | 3 elements | 166.6 | 80.5 | 2.07× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 608.1 | 293.6 | 2.07× faster |
| unique | 1,024 elements | 13,328.8 | 6,434.3 | 2.07× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 11,997.4 | 5,787.8 | 2.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 242,364.5 | 116,886.5 | 2.07× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,083.3 | 1,004.2 | 2.07× faster |
| frombuffer | 3 elements | 166.2 | 80.1 | 2.08× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,122.1 | 540.4 | 2.08× faster |
| arange: fractional step | 576 elements | 518.0 | 249.5 | 2.08× faster |
| arange: descending float | 576 elements | 518.2 | 249.5 | 2.08× faster |
| bincount | 3 elements | 245.4 | 118.1 | 2.08× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 6,181.1 | 2,974.9 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 645.0 | 310.4 | 2.08× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 613.0 | 294.9 | 2.08× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 242,901.5 | 116,842.5 | 2.08× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,963.4 | 116,828.1 | 2.08× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 325.3 | 156.0 | 2.08× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 587.2 | 281.6 | 2.09× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 47,652.7 | 22,847.3 | 2.09× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,957.9 | 1,417.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.6 | 1,416.8 | 2.09× faster |
| Output reuse: logical xor: rank 2, same shape, left | 2,048 × 3, bool | 431.7 | 206.7 | 2.09× faster |
| Output reuse: logical xor: rank 2, same shape, right | 2,048 × 3, bool | 431.7 | 206.7 | 2.09× faster |
| Output reuse: assign bool to int | 576 elements | 318.4 | 152.3 | 2.09× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,737.8 | 118,457.3 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 683.6 | 326.8 | 2.09× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,910.7 | 5,694.4 | 2.09× faster |
| Output reuse: assign int to int | 576 elements | 312.9 | 149.6 | 2.09× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,097.9 | 1,002.1 | 2.09× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 255,516.7 | 122,041.7 | 2.09× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 372.1 | 177.7 | 2.09× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,919.8 | 5,691.5 | 2.09× faster |
| integer negative | 1,024 elements, int64 | 392.7 | 187.5 | 2.09× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 105,272.5 | 50,244.2 | 2.10× faster |
| bitwise not | 1,024 elements | 399.2 | 190.5 | 2.10× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 255,815.8 | 122,056.7 | 2.10× faster |
| bitwise invert | 1,024 elements | 395.3 | 188.4 | 2.10× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 248,231.1 | 118,275.9 | 2.10× faster |
| Output reuse: assign float to float | 576 elements | 309.7 | 147.4 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 583.8 | 277.6 | 2.10× faster |
| negative | 1,024 elements | 408.0 | 193.9 | 2.10× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 163,018.3 | 77,415.8 | 2.11× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 249,224.9 | 118,295.6 | 2.11× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 255,453.3 | 121,150.0 | 2.11× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 370.2 | 175.5 | 2.11× faster |
| absolute | 1,024 elements | 400.3 | 189.7 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 584.2 | 276.8 | 2.11× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 255,744.2 | 121,156.7 | 2.11× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 249,758.0 | 118,296.8 | 2.11× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 23,798.7 | 11,263.8 | 2.11× faster |
| invert | 1,024 elements | 399.4 | 189.0 | 2.11× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 329.5 | 155.7 | 2.12× faster |
| ceil | 1,024 elements | 392.7 | 185.6 | 2.12× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,999.8 | 1,417.0 | 2.12× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 324.3 | 152.9 | 2.12× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.4 | 1,375.1 | 2.12× faster |
| Output reuse: logical xor: rank 2, same shape, separate | 2,048 × 3, bool | 435.0 | 205.0 | 2.12× faster |
| integer operator.subtract | 1,024 elements, int64 | 448.8 | 211.3 | 2.12× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,099.1 | 44,238.5 | 2.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,097.2 | 2,395.2 | 2.13× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,680.2 | 2,668.8 | 2.13× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,923.8 | 44,069.6 | 2.13× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 456.0 | 213.8 | 2.13× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,187.3 | 44,130.2 | 2.13× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 323.1 | 151.1 | 2.14× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 92,272.5 | 43,160.8 | 2.14× faster |
| operator.xor | 1,024 elements | 455.2 | 212.8 | 2.14× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 395.6 | 184.8 | 2.14× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 401.9 | 187.7 | 2.14× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 94,736.0 | 44,236.0 | 2.14× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,019.6 | 43,901.0 | 2.14× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 453.2 | 211.5 | 2.14× faster |
| integer operator.add | 1,024 elements, int64 | 455.1 | 212.4 | 2.14× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,195.9 | 1,958.2 | 2.14× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 95,055.6 | 44,361.4 | 2.14× faster |
| Output reuse: assign float to int | 576 elements | 323.2 | 150.8 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,531.9 | 1,181.3 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,532.1 | 1,181.0 | 2.14× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 330.2 | 154.0 | 2.14× faster |
| variable-count repeat | 8 elements, int64, reversed | 895.5 | 417.0 | 2.15× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,327.8 | 1,549.7 | 2.15× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,066.1 | 43,785.1 | 2.15× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,208.3 | 1,958.0 | 2.15× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,960.5 | 43,713.8 | 2.15× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 94,680.3 | 44,041.6 | 2.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,395.5 | 2.15× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 94,847.1 | 44,110.9 | 2.15× faster |
| arccos | 3 elements | 229.9 | 106.9 | 2.15× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,911.0 | 43,658.6 | 2.15× faster |
| reshape | 1,024 elements | 413.0 | 192.0 | 2.15× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,993.4 | 43,688.7 | 2.15× faster |
| Arguments: repeat counts | 512 × 3, float64 | 2,958.4 | 1,375.0 | 2.15× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,969.4 | 43,651.4 | 2.15× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,322.9 | 1,543.0 | 2.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,155.6 | 2,393.9 | 2.15× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 603.2 | 280.0 | 2.15× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,137.6 | 43,690.4 | 2.15× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,965.3 | 43,602.6 | 2.16× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,011.0 | 43,604.9 | 2.16× faster |
| unravel index | 3 elements | 473.2 | 219.5 | 2.16× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 94,069.3 | 43,624.9 | 2.16× faster |
| Array protocol: pickle | 1,024 int64 elements | 2,998.5 | 1,390.4 | 2.16× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 94,027.6 | 43,597.0 | 2.16× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 94,138.7 | 43,611.0 | 2.16× faster |
| tan | 3 elements | 230.4 | 106.7 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,574.9 | 1,191.9 | 2.16× faster |
| count nonzero | 128 values, packed bool | 153.5 | 70.9 | 2.16× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 72,851.7 | 33,657.5 | 2.16× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 24,284.7 | 11,215.3 | 2.17× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,261.9 | 10,723.3 | 2.17× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,174.8 | 4,227.9 | 2.17× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 94,889.0 | 43,708.3 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 378.9 | 174.5 | 2.17× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 363.6 | 167.4 | 2.17× faster |
| Arguments: transpose axes | 8 × 3, float64 | 309.6 | 142.5 | 2.17× faster |
| integer positive | 1,024 elements, int64 | 392.1 | 180.4 | 2.17× faster |
| integer absolute | 1,024 elements, int64 | 395.4 | 181.8 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,583.5 | 728.2 | 2.17× faster |
| isnan | 1,024 elements | 386.4 | 177.5 | 2.18× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,289.8 | 1,511.0 | 2.18× faster |
| Arguments: transpose axes | 512 × 3, float64 | 327.1 | 150.0 | 2.18× faster |
| cos | 3 elements | 230.4 | 105.5 | 2.18× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 329.4 | 150.8 | 2.18× faster |
| empty like | 3 elements | 182.3 | 83.4 | 2.18× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,366.5 | 2,455.2 | 2.19× faster |
| count nonzero | 1,024 elements | 501.9 | 229.4 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,592.9 | 727.9 | 2.19× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 408.0 | 186.4 | 2.19× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 153,593.3 | 70,100.0 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,539.2 | 702.5 | 2.19× faster |
| sin | 3 elements | 229.3 | 104.6 | 2.19× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,688.0 | 1,225.6 | 2.19× faster |
| sqrt out | 8 elements | 237.5 | 108.3 | 2.19× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,384.6 | 2,454.8 | 2.19× faster |
| squeeze | 1 × 16 × 64 | 201.4 | 91.8 | 2.19× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 331.0 | 150.7 | 2.20× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.7 | 417.0 | 2.20× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,294.4 | 1,498.3 | 2.20× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 315.6 | 143.5 | 2.20× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 337.4 | 153.4 | 2.20× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 4,642.4 | 2,110.4 | 2.20× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 72,965.8 | 33,149.2 | 2.20× faster |
| Arguments: bincount minlength | 512 elements | 954.1 | 433.3 | 2.20× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 340.4 | 154.6 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 519.0 | 235.6 | 2.20× faster |
| Contour: isfinite all | 2,048 elements | 838.1 | 380.2 | 2.20× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,607.9 | 1,182.0 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,607.3 | 1,181.6 | 2.21× faster |
| integer less | 1,024 elements, int64 | 420.3 | 190.4 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,594.4 | 1,175.5 | 2.21× faster |
| integer equal | 1,024 elements, int64 | 420.4 | 190.4 | 2.21× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 415.8 | 188.3 | 2.21× faster |
| integer greater | 1,024 elements, int64 | 421.9 | 191.0 | 2.21× faster |
| integer less equal | 1,024 elements, int64 | 420.7 | 190.4 | 2.21× faster |
| abs | 1,024 elements | 401.3 | 181.6 | 2.21× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 283.5 | 128.2 | 2.21× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 404.5 | 182.9 | 2.21× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 9,871.8 | 4,457.5 | 2.21× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 135.4 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 382.5 | 172.7 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.3 | 1,172.5 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 382.5 | 172.5 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.8 | 1,172.5 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,551.6 | 1,150.6 | 2.22× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 95,916.6 | 43,236.0 | 2.22× faster |
| integer abs | 1,024 elements, int64 | 399.4 | 180.0 | 2.22× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 834,069.7 | 375,764.0 | 2.22× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 92,500.0 | 41,666.7 | 2.22× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 95,972.3 | 43,222.4 | 2.22× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 833.1 | 375.1 | 2.22× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 833.1 | 375.1 | 2.22× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 95,847.4 | 43,152.6 | 2.22× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 92,500.0 | 41,639.0 | 2.22× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 92,416.7 | 41,597.4 | 2.22× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 833.5 | 375.1 | 2.22× faster |
| integer operator.negative | 1,024 elements, int64 | 412.0 | 185.4 | 2.22× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 95,916.7 | 43,153.0 | 2.22× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 837,264.0 | 376,680.3 | 2.22× faster |
| array | 3 elements | 217.9 | 98.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 2,986.3 | 1,342.8 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,707.0 | 1,216.8 | 2.22× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 92,514.0 | 41,569.4 | 2.23× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 46,388.6 | 20,833.4 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,650.4 | 1,190.3 | 2.23× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,395.8 | 10,506.8 | 2.23× faster |
| integer greater equal | 1,024 elements, int64 | 424.2 | 190.4 | 2.23× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,409.7 | 10,507.0 | 2.23× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 389.7 | 174.9 | 2.23× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,258.2 | 1,910.8 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,651.4 | 1,189.6 | 2.23× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,402.7 | 10,500.0 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,611.2 | 722.8 | 2.23× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 582.8 | 261.4 | 2.23× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 46,430.7 | 20,819.3 | 2.23× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 46,402.7 | 20,805.7 | 2.23× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 16,098.5 | 7,215.9 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 525.6 | 235.5 | 2.23× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,402.9 | 10,486.0 | 2.23× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 16,098.5 | 7,212.1 | 2.23× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 46,389.0 | 20,778.0 | 2.23× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 24,291.7 | 10,868.0 | 2.24× faster |
| round.decimals | 1,024 elements | 2,023.3 | 904.5 | 2.24× faster |
| around.decimals | 1,024 elements | 2,029.6 | 906.2 | 2.24× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 584.3 | 260.9 | 2.24× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,279.8 | 1,910.9 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,538.7 | 1,131.2 | 2.24× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 24,305.7 | 10,819.3 | 2.25× faster |
| integer maximum | 1,024 elements, int64 | 496.6 | 221.0 | 2.25× faster |
| integer minimum | 1,024 elements, int64 | 496.4 | 220.9 | 2.25× faster |
| square | 3 elements | 237.9 | 105.8 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,025.7 | 1,345.7 | 2.25× faster |
| integer not equal | 1,024 elements, int64 | 428.7 | 190.6 | 2.25× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,392.2 | 119,744.2 | 2.25× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,437.8 | 119,705.1 | 2.25× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 388.3 | 172.5 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,626.0 | 722.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,542.8 | 1,129.1 | 2.25× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,569.2 | 3,360.7 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 534.5 | 237.3 | 2.25× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 361.7 | 160.5 | 2.25× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 335.6 | 149.0 | 2.25× faster |
| Output reuse: concatenate | 8 × 3, float64 | 541.0 | 240.1 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 2,989.7 | 1,326.3 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,543.6 | 1,128.1 | 2.25× faster |
| copy | 1,024 elements | 440.9 | 195.5 | 2.26× faster |
| Output reuse: sign | 512 × 3, float64 | 966.0 | 428.0 | 2.26× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 400.2 | 177.3 | 2.26× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 14,511.4 | 6,424.3 | 2.26× faster |
| Arguments: array dtype | 512 × 3, int64 | 80,714.6 | 35,718.8 | 2.26× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 847.0 | 374.7 | 2.26× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 603.0 | 266.8 | 2.26× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 358.0 | 158.3 | 2.26× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 5,524.2 | 2,442.5 | 2.26× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 242.5 | 107.2 | 2.26× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 14,564.4 | 6,435.7 | 2.26× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,595.7 | 1,146.8 | 2.26× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 330.1 | 145.8 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,624.9 | 2,042.2 | 2.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,542.6 | 681.0 | 2.27× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 14,545.4 | 6,420.5 | 2.27× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 373,819.3 | 164,944.4 | 2.27× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 187,069.3 | 82,486.0 | 2.27× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 186,736.0 | 82,333.3 | 2.27× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 370.9 | 163.5 | 2.27× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 578.4 | 254.9 | 2.27× faster |
| signbit | 3 elements | 231.4 | 101.9 | 2.27× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 253.1 | 111.5 | 2.27× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 186,666.7 | 82,194.3 | 2.27× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 422.3 | 185.9 | 2.27× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,826.2 | 2,123.0 | 2.27× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 14,519.0 | 6,386.4 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 354.5 | 155.9 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 535.6 | 235.4 | 2.28× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 367.2 | 161.4 | 2.28× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 328.1 | 144.2 | 2.28× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 275.0 | 120.8 | 2.28× faster |
| integer operator.positive | 1,024 elements, int64 | 405.9 | 178.2 | 2.28× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 396.6 | 174.1 | 2.28× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,860.7 | 3,888.9 | 2.28× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 187,250.0 | 82,166.7 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 354.7 | 155.6 | 2.28× faster |
| shape | 1,024 elements | 132.1 | 57.9 | 2.28× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 14,784.1 | 6,477.3 | 2.28× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 14,856.0 | 6,507.6 | 2.28× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 14,856.1 | 6,503.8 | 2.28× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 379,236.0 | 165,944.6 | 2.29× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,204.9 | 1,839.2 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,038.1 | 1,328.8 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 680.7 | 297.5 | 2.29× faster |
| shape | 3 elements | 132.3 | 57.8 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,597.8 | 1,135.1 | 2.29× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 14,780.3 | 6,454.6 | 2.29× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 370.0 | 161.6 | 2.29× faster |
| Arguments: argsort axis | 8 × 3, float64 | 916.9 | 400.3 | 2.29× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 371.1 | 162.0 | 2.29× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 371.5 | 162.1 | 2.29× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 378,527.7 | 165,152.7 | 2.29× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 1,765.2 | 768.9 | 2.30× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 367.5 | 159.9 | 2.30× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 379,250.0 | 164,944.4 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 350.4 | 152.3 | 2.30× faster |
| integer operator.absolute | 1,024 elements, int64 | 409.0 | 177.7 | 2.30× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 106,972.3 | 46,486.3 | 2.30× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 379.2 | 164.7 | 2.30× faster |
| atleast 1d | 3 elements | 159.2 | 69.1 | 2.30× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 367.8 | 159.6 | 2.30× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,235.3 | 1,837.4 | 2.31× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 372.1 | 161.4 | 2.31× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 379.5 | 164.5 | 2.31× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 375.0 | 162.5 | 2.31× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 368.5 | 159.7 | 2.31× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 372.0 | 161.1 | 2.31× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 301,891.6 | 130,725.0 | 2.31× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 301,608.2 | 130,541.8 | 2.31× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 93,615.0 | 40,497.5 | 2.31× faster |
| Arguments: reshape copy | 512 × 3, float64 | 895.8 | 387.5 | 2.31× faster |
| bincount | 1,024 elements | 1,531.6 | 662.5 | 2.31× faster |
| Output reuse: assign float to bool | 576 elements | 275.3 | 119.1 | 2.31× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 379.1 | 163.9 | 2.31× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,592.5 | 5,441.7 | 2.31× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 5,397.5 | 2,330.0 | 2.32× faster |
| minimum | 512 × 1, float64 | 418.0 | 180.4 | 2.32× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,292.2 | 557.5 | 2.32× faster |
| integer operator.invert | 1,024 elements, int64 | 407.7 | 175.8 | 2.32× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 367.7 | 158.5 | 2.32× faster |
| fabs | 3 elements | 236.9 | 102.1 | 2.32× faster |
| rint | 3 elements | 235.8 | 101.6 | 2.32× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 380.2 | 163.5 | 2.32× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 368.1 | 158.3 | 2.32× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 108,000.0 | 46,444.4 | 2.33× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 339.2 | 145.8 | 2.33× faster |
| remainder | 3 elements | 261.9 | 112.6 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,708.1 | 2,020.5 | 2.33× faster |
| atleast 1d | 1,024 elements | 160.2 | 68.8 | 2.33× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 108,166.7 | 46,416.7 | 2.33× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 108,111.0 | 46,388.9 | 2.33× faster |
| mod | 3 elements | 261.7 | 112.3 | 2.33× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 93,795.0 | 40,235.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 250.1 | 2.33× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 375.1 | 2.33× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 374.9 | 2.33× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 875.0 | 374.9 | 2.33× faster |
| Column-major output: less | 16 × 8, float64, transposed | 376.1 | 161.1 | 2.33× faster |
| Column-major output: less | 15 × 9, float64, transposed | 381.9 | 163.5 | 2.34× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 583.9 | 250.1 | 2.34× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 377.1 | 161.5 | 2.34× faster |
| Output reuse: assign int to bool | 576 elements | 280.3 | 120.0 | 2.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 901.9 | 386.1 | 2.34× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,463.2 | 1,910.0 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,632.8 | 1,125.7 | 2.34× faster |
| integer operator.less | 1,024 elements, int64 | 437.3 | 186.6 | 2.34× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,878.7 | 1,228.0 | 2.34× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 107,723.3 | 45,942.5 | 2.34× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,230.9 | 951.4 | 2.34× faster |
| floor divide | 3 elements | 261.4 | 111.4 | 2.35× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 379.6 | 161.8 | 2.35× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,232.6 | 951.4 | 2.35× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 305,650.0 | 130,225.0 | 2.35× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 378.0 | 161.0 | 2.35× faster |
| integer operator.equal | 1,024 elements, int64 | 439.8 | 187.2 | 2.35× faster |
| integer operator.less equal | 1,024 elements, int64 | 438.2 | 186.5 | 2.35× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 306,325.0 | 130,341.8 | 2.35× faster |
| Output reuse: assign bool to bool | 576 elements | 276.8 | 117.7 | 2.35× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,846.8 | 784.9 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,649.4 | 1,125.7 | 2.35× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,695.1 | 1,145.0 | 2.35× faster |
| ravel multi index | 1,024 elements | 3,620.8 | 1,537.1 | 2.36× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,850.0 | 785.0 | 2.36× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 265,373.3 | 112,540.0 | 2.36× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,050.7 | 1,716.7 | 2.36× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,241.3 | 949.7 | 2.36× faster |
| integer operator.greater equal | 1,024 elements, int64 | 440.2 | 186.5 | 2.36× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 5,296.5 | 2,243.5 | 2.36× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,456.5 | 1,887.2 | 2.36× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 265,770.8 | 112,521.7 | 2.36× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 265,400.8 | 112,357.5 | 2.36× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 265,815.0 | 112,500.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,660.5 | 1,126.0 | 2.36× faster |
| nonzero | 3 elements | 339.0 | 143.4 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,661.9 | 1,126.0 | 2.36× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,302.7 | 2,242.7 | 2.36× faster |
| integer operator.greater | 1,024 elements, int64 | 441.0 | 186.5 | 2.36× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 252.1 | 106.6 | 2.37× faster |
| random.rand | 1,024 elements | 3,762.1 | 1,589.2 | 2.37× faster |
| Arguments: tile reps | 512 × 3, float64 | 13,554.1 | 5,725.0 | 2.37× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,057.2 | 1,713.2 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,661.0 | 1,123.4 | 2.37× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,063.5 | 1,714.9 | 2.37× faster |
| concatenate | 3 elements | 395.1 | 166.6 | 2.37× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,066.5 | 1,713.8 | 2.37× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,287.9 | 119,362.4 | 2.37× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 104,111.0 | 43,861.3 | 2.37× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 104,305.6 | 43,930.7 | 2.37× faster |
| isfinite | 3 elements | 239.7 | 100.9 | 2.37× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 104,319.3 | 43,916.7 | 2.38× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 108,314.2 | 45,597.5 | 2.38× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,535.3 | 119,322.2 | 2.38× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 104,333.3 | 43,889.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,280.4 | 2,219.7 | 2.38× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,260.9 | 1,790.3 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,011.7 | 1,264.5 | 2.38× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,250.0 | 944.5 | 2.38× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 460.8 | 193.3 | 2.38× faster |
| isnan | 3 elements | 239.0 | 100.2 | 2.38× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 1,802.1 | 755.1 | 2.39× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,519.9 | 8,178.9 | 2.39× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,684.6 | 1,124.7 | 2.39× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,276.7 | 1,791.3 | 2.39× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 254.1 | 106.4 | 2.39× faster |
| isinf | 3 elements | 239.6 | 100.2 | 2.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,030.8 | 1,267.6 | 2.39× faster |
| integer floor divide | 3 elements, int64 | 247.7 | 103.6 | 2.39× faster |
| Array protocol: pickle | 3 int64 elements | 2,697.6 | 1,127.7 | 2.39× faster |
| Arguments: fromiter count | 8 Python integers | 419.3 | 175.2 | 2.39× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,685.2 | 1,121.1 | 2.40× faster |
| trunc | 3 elements | 241.9 | 100.9 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,787.8 | 1,163.1 | 2.40× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,733,350.0 | 1,556,925.0 | 2.40× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,871,900.0 | 780,458.4 | 2.40× faster |
| integer operator.not equal | 1,024 elements, int64 | 447.7 | 186.7 | 2.40× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 14,909.1 | 6,212.2 | 2.40× faster |
| integer mod | 3 elements, int64 | 247.4 | 103.0 | 2.40× faster |
| fromiter | 3 elements | 363.6 | 151.1 | 2.41× faster |
| integer remainder | 3 elements, int64 | 247.7 | 102.9 | 2.41× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,684.6 | 1,114.7 | 2.41× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 15,735.9 | 6,533.9 | 2.41× faster |
| Output reuse: vecdot | 8 × 3, float64 | 528.1 | 219.3 | 2.41× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,315.6 | 546.0 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,715.5 | 1,127.0 | 2.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 593.7 | 245.6 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 592.3 | 245.0 | 2.42× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,208.4 | 2,977.3 | 2.42× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,468.7 | 1,845.5 | 2.42× faster |
| arange | 1,024 elements | 417.4 | 172.3 | 2.42× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 62,569.7 | 25,833.3 | 2.42× faster |
| Arguments: astype dtype | 8 × 3, float64 | 231.7 | 95.6 | 2.42× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 14,962.1 | 6,174.3 | 2.42× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 15,695.5 | 6,475.5 | 2.42× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 14,878.8 | 6,136.4 | 2.42× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 5,553.3 | 2,290.0 | 2.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.0 | 292.0 | 2.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 292.0 | 2.43× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,348.0 | 2,203.9 | 2.43× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 62,597.4 | 25,791.7 | 2.43× faster |
| distance | 1,024 elements | 1,293.0 | 532.7 | 2.43× faster |
| copysign | 3 elements | 264.5 | 109.0 | 2.43× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,838.3 | 2,405.2 | 2.43× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 62,722.0 | 25,833.3 | 2.43× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,717.5 | 1,119.1 | 2.43× faster |
| arange: float dtype | 576 elements | 466.5 | 192.1 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,655.4 | 1,093.1 | 2.43× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,081.9 | 4,150.1 | 2.43× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,069.9 | 4,143.8 | 2.43× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 62,722.0 | 25,791.7 | 2.43× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 15,007.6 | 6,170.5 | 2.43× faster |
| Output reuse: add | 512 × 3, float64 | 547.1 | 224.9 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,721.0 | 1,118.5 | 2.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,039.6 | 1,249.4 | 2.43× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,491.3 | 1,845.5 | 2.43× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,726.7 | 1,120.1 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 424.2 | 174.2 | 2.44× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,322,658.2 | 542,233.2 | 2.44× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,861.2 | 2,402.7 | 2.44× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,832.6 | 750.7 | 2.44× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 415.0 | 170.0 | 2.44× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 5,515.0 | 2,259.2 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,992.8 | 1,225.3 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,051.6 | 1,249.2 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,671.7 | 1,092.1 | 2.45× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,310.8 | 944.5 | 2.45× faster |
| Output reuse: subtract | 512 × 3, float64 | 551.3 | 225.2 | 2.45× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 914,861.3 | 373,736.0 | 2.45× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,725.4 | 1,112.3 | 2.45× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 587.1 | 239.6 | 2.45× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,026.0 | 2,050.3 | 2.45× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,545.2 | 1,854.2 | 2.45× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,671.7 | 1,905.1 | 2.45× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,449.5 | 3,444.3 | 2.45× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,836.9 | 748.8 | 2.45× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,746.1 | 1,119.3 | 2.45× faster |
| Arguments: full array fill | 8 × 3, float64 | 485.4 | 197.8 | 2.45× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,665.4 | 3,122.3 | 2.46× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 915,639.0 | 372,903.0 | 2.46× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,062.3 | 6,540.3 | 2.46× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,328.1 | 947.9 | 2.46× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,276.6 | 2,962.1 | 2.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 937.3 | 381.2 | 2.46× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,926.7 | 4,847.2 | 2.46× faster |
| hypot | 3 elements | 250.1 | 101.6 | 2.46× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,324.7 | 944.5 | 2.46× faster |
| Output reuse: multiply | 512 × 3, float64 | 554.5 | 225.2 | 2.46× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 16,185.6 | 6,571.9 | 2.46× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,884.8 | 6,449.1 | 2.46× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 16,181.8 | 6,568.2 | 2.46× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 15,909.1 | 6,454.6 | 2.46× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,155.4 | 2,901.5 | 2.47× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 62,577.1 | 25,354.6 | 2.47× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 443,916.6 | 179,550.0 | 2.47× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 15,958.4 | 6,454.6 | 2.47× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 15,969.7 | 6,458.4 | 2.47× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,170.4 | 2,897.7 | 2.47× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,127.4 | 1,667.7 | 2.47× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,132.1 | 1,669.6 | 2.47× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,146.7 | 1,673.6 | 2.48× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 8,592.8 | 3,468.1 | 2.48× faster |
| Arguments: eye dtype | 512 × 3, int64 | 929.2 | 375.0 | 2.48× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 929.2 | 375.0 | 2.48× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,354.2 | 949.6 | 2.48× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 409.2 | 165.0 | 2.48× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,572.9 | 1,840.2 | 2.48× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,143.7 | 1,666.6 | 2.49× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 15,878.8 | 6,382.5 | 2.49× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 430.7 | 173.1 | 2.49× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,047.7 | 1,222.7 | 2.49× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,689.5 | 3,885.3 | 2.49× faster |
| fmax | 3 elements | 274.7 | 110.1 | 2.49× faster |
| fmin | 3 elements | 274.7 | 110.0 | 2.50× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 624.9 | 250.1 | 2.50× faster |
| transpose | 16 × 64 | 244.4 | 97.7 | 2.50× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,643.6 | 1,856.2 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.4 | 224.0 | 2.50× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,008.7 | 2,001.7 | 2.50× faster |
| reshape | 3 elements | 427.8 | 170.8 | 2.50× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 637.0 | 254.2 | 2.51× faster |
| deg2rad | 3 elements | 223.5 | 89.1 | 2.51× faster |
| transpose | 1 × 3 | 244.5 | 97.4 | 2.51× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 658.7 | 262.4 | 2.51× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 663.6 | 264.0 | 2.51× faster |
| radians | 3 elements | 224.1 | 89.1 | 2.52× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,830.6 | 727.6 | 2.52× faster |
| degrees | 3 elements | 224.3 | 89.1 | 2.52× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 32,101.3 | 12,747.5 | 2.52× faster |
| rad2deg | 3 elements | 224.3 | 89.1 | 2.52× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,654.8 | 3,434.7 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,126.5 | 1,240.6 | 2.52× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 16,291.6 | 6,463.5 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,128.1 | 1,240.9 | 2.52× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 663.7 | 263.0 | 2.52× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 563.6 | 223.3 | 2.52× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.2 | 222.3 | 2.53× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 16,286.4 | 6,437.5 | 2.53× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,784.1 | 704.8 | 2.53× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,833.6 | 724.4 | 2.53× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 564.1 | 222.8 | 2.53× faster |
| empty like | 1,024 elements | 208.9 | 82.4 | 2.53× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,711.6 | 3,436.2 | 2.54× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 8,796.2 | 3,463.2 | 2.54× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 558.9 | 220.1 | 2.54× faster |
| where(condition): 2d | 512 × 2 | 4,350.0 | 1,712.5 | 2.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 943.7 | 371.1 | 2.54× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,889.6 | 2,705.2 | 2.55× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 28,950.0 | 11,366.8 | 2.55× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,784.1 | 700.3 | 2.55× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,784.0 | 700.1 | 2.55× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,896.0 | 2,706.0 | 2.55× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 559.7 | 219.6 | 2.55× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 566.9 | 222.3 | 2.55× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,786.9 | 699.5 | 2.55× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 8,855.3 | 3,462.6 | 2.56× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 440,000.0 | 171,733.4 | 2.56× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 435,800.0 | 169,900.0 | 2.57× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 60,754.5 | 23,660.1 | 2.57× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 266,091.6 | 103,558.4 | 2.57× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 266,433.4 | 103,608.4 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 573.7 | 223.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,145.5 | 833.1 | 2.58× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 437,408.4 | 169,825.0 | 2.58× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.9 | 218.1 | 2.58× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 266,991.6 | 103,641.6 | 2.58× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 266,908.2 | 103,575.0 | 2.58× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,595.1 | 90,631.2 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 699.4 | 271.2 | 2.58× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 394,733.4 | 152,883.2 | 2.58× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 489.2 | 189.2 | 2.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 574.5 | 222.2 | 2.59× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 567.1 | 219.2 | 2.59× faster |
| atleast 2d | 1,024 elements | 307.6 | 118.9 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 682.9 | 263.7 | 2.59× faster |
| Arguments: index tuple | 8 × 3, float64 | 930.3 | 359.2 | 2.59× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 5,710.4 | 2,203.8 | 2.59× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 395,241.6 | 152,375.0 | 2.59× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 395,333.4 | 152,391.6 | 2.59× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,364,966.8 | 525,966.6 | 2.60× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,200.7 | 90,618.1 | 2.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 947.8 | 365.1 | 2.60× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 9,375.0 | 3,611.1 | 2.60× faster |
| Output reuse: left shift | 512 × 3, int64 | 589.1 | 226.9 | 2.60× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,724.8 | 2,204.2 | 2.60× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 395,775.0 | 152,375.0 | 2.60× faster |
| atleast 2d | 3 elements | 309.3 | 119.1 | 2.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 834.0 | 2.60× faster |
| Arguments: index tuple | 512 × 3, float64 | 964.5 | 370.9 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 568.2 | 218.4 | 2.60× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,375.3 | 90,420.3 | 2.60× faster |
| sqrt | 3 elements | 221.1 | 84.9 | 2.60× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,369,683.4 | 525,716.8 | 2.61× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,384.2 | 90,317.7 | 2.61× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,569.4 | 3,663.3 | 2.61× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,033.5 | 1,161.0 | 2.61× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 570.0 | 218.1 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 705.9 | 270.0 | 2.61× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 27,380.2 | 10,468.7 | 2.62× faster |
| Output reuse: right shift | 512 × 3, int64 | 588.1 | 224.8 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 688.2 | 262.7 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 699.7 | 266.9 | 2.62× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 27,395.8 | 10,448.0 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 681.2 | 259.8 | 2.62× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 452.6 | 172.5 | 2.62× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 875.0 | 332.9 | 2.63× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 179.7 | 68.4 | 2.63× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,816.8 | 691.1 | 2.63× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 574.9 | 218.3 | 2.63× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,280.0 | 485.4 | 2.64× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 587.0 | 222.5 | 2.64× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 587.8 | 222.6 | 2.64× faster |
| integer operator.remainder | 3 elements, int64 | 258.5 | 97.9 | 2.64× faster |
| isscalar | 3 elements | 466.7 | 176.6 | 2.64× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,819.2 | 687.9 | 2.64× faster |
| result type | 3 elements | 132.1 | 49.9 | 2.65× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 591.1 | 223.1 | 2.65× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 714.1 | 269.5 | 2.65× faster |
| result type | 1,024 elements | 132.2 | 49.9 | 2.65× faster |
| integer positive | 3 elements, int64 | 224.6 | 84.7 | 2.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,216.5 | 3,475.3 | 2.65× faster |
| integer negative | 3 elements, int64 | 222.3 | 83.8 | 2.65× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 721.6 | 271.7 | 2.66× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 728,950.0 | 274,191.8 | 2.66× faster |
| arange | 3 elements | 254.8 | 95.7 | 2.66× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 238,533.2 | 89,566.6 | 2.66× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 726,058.4 | 272,483.4 | 2.66× faster |
| Array method: readonly_view | 1,024 elements | 170.5 | 64.0 | 2.67× faster |
| isscalar | 1,024 elements | 466.1 | 174.8 | 2.67× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,295.2 | 485.6 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 724.1 | 271.3 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 721.5 | 269.9 | 2.67× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 9,340.3 | 3,493.1 | 2.67× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 18,823.0 | 7,027.9 | 2.68× faster |
| positive | 3 elements | 232.6 | 86.7 | 2.68× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,559.1 | 3,562.5 | 2.68× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 9,326.4 | 3,475.7 | 2.68× faster |
| Contour: fill rows | 40 × 2, float64 | 510.4 | 190.2 | 2.68× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,563.9 | 2,817.9 | 2.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,092.1 | 1,151.2 | 2.69× faster |
| Contour: readonly view | 100 × 2, float64 | 172.1 | 64.0 | 2.69× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 182.3 | 67.7 | 2.69× faster |
| Contour: readonly view | 36 × 2, float64 | 172.3 | 64.0 | 2.69× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,479,208.2 | 549,008.2 | 2.69× faster |
| Output reuse: minimum | 512 × 3, float64 | 909.2 | 337.4 | 2.69× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,874.1 | 1,437.1 | 2.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 909.1 | 337.2 | 2.70× faster |
| floor | 3 elements | 227.7 | 84.5 | 2.70× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 1,811.4 | 671.8 | 2.70× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 465.8 | 172.5 | 2.70× faster |
| invert | 3 elements | 226.5 | 83.8 | 2.70× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 98,316,715.2 | 36,398,868.0 | 2.70× faster |
| Array method: readonly_view | 3 elements | 170.8 | 63.2 | 2.70× faster |
| Contour: readonly view | 1,000 × 2, float64 | 172.3 | 63.8 | 2.70× faster |
| bitwise not | 3 elements | 226.5 | 83.8 | 2.70× faster |
| bitwise invert | 3 elements | 226.6 | 83.8 | 2.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 672.4 | 248.7 | 2.70× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 16,317.6 | 6,020.9 | 2.71× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 16,307.3 | 6,015.6 | 2.71× faster |
| operator.floordiv | 3 elements | 267.9 | 98.7 | 2.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.3 | 210.8 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 729.3 | 268.6 | 2.72× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 671.8 | 247.3 | 2.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,922.2 | 2,180.0 | 2.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,922.5 | 2,179.7 | 2.72× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,490,608.4 | 548,583.4 | 2.72× faster |
| logical not | 3 elements | 228.5 | 84.1 | 2.72× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 1,818.7 | 668.1 | 2.72× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,081.3 | 2,600.4 | 2.72× faster |
| nonzero | 1,024 elements | 2,347.5 | 862.0 | 2.72× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,802.1 | 661.5 | 2.72× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 675.3 | 247.7 | 2.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,334.8 | 1,223.3 | 2.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,421.2 | 3,455.7 | 2.73× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,768.4 | 648.5 | 2.73× faster |
| Arguments: interp boundaries | 8 elements | 911.6 | 334.3 | 2.73× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 563.0 | 206.4 | 2.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,427.4 | 3,455.2 | 2.73× faster |
| negative | 3 elements | 232.7 | 85.3 | 2.73× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.5 | 210.4 | 2.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,090.2 | 1,131.8 | 2.73× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,925.2 | 1,437.2 | 2.73× faster |
| ceil | 3 elements | 229.0 | 83.8 | 2.73× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 225,189.1 | 82,435.0 | 2.73× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 713.7 | 261.2 | 2.73× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.2 | 210.1 | 2.73× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 680.2 | 248.9 | 2.73× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,102.1 | 2,598.3 | 2.73× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,293.7 | 2,667.9 | 2.73× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 201.2 | 73.6 | 2.73× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.5 | 210.8 | 2.74× faster |
| Output reuse: square | 8 × 3, float64 | 204.2 | 74.6 | 2.74× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,299.0 | 2,664.2 | 2.74× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 199.9 | 72.9 | 2.74× faster |
| integer absolute | 3 elements, int64 | 224.9 | 82.0 | 2.74× faster |
| absolute | 3 elements | 228.7 | 83.4 | 2.74× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.0 | 210.3 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 676.3 | 246.4 | 2.74× faster |
| Arguments: eye dtype | 8 × 3, int64 | 689.0 | 251.0 | 2.74× faster |
| Contour: readonly view | 12 × 2, float64 | 175.0 | 63.8 | 2.75× faster |
| 3D vector absolute value | pre-existing rows | 229.1 | 83.5 | 2.75× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 273,841.8 | 99,725.0 | 2.75× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 717.4 | 261.2 | 2.75× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 273,683.4 | 99,650.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,290.2 | 1,197.3 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 568.4 | 206.7 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,290.4 | 1,196.6 | 2.75× faster |
| sign | 3 elements | 230.9 | 83.9 | 2.75× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 225,947.8 | 82,058.5 | 2.75× faster |
| integer abs | 3 elements, int64 | 225.9 | 82.0 | 2.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 717.1 | 260.4 | 2.75× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 27,437.5 | 9,953.1 | 2.76× faster |
| abs | 3 elements | 230.0 | 83.4 | 2.76× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 27,432.3 | 9,948.0 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 684.1 | 248.0 | 2.76× faster |
| diag | 32 elements | 900.4 | 326.5 | 2.76× faster |
| divide | 3 elements | 244.2 | 88.5 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.4 | 210.3 | 2.76× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 930.9 | 337.1 | 2.76× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,991.3 | 1,807.3 | 2.76× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,755.3 | 635.5 | 2.76× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 571.0 | 206.7 | 2.76× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 571.0 | 206.7 | 2.76× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 569.3 | 206.1 | 2.76× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.7 | 210.4 | 2.76× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,682.0 | 608.2 | 2.77× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,770.2 | 640.1 | 2.77× faster |
| take | 1,024 elements | 2,907.7 | 1,051.4 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 582.2 | 210.4 | 2.77× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 564.5 | 203.9 | 2.77× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 26,897,215.2 | 9,713,680.6 | 2.77× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.9 | 210.1 | 2.77× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,279.5 | 82,068.5 | 2.77× faster |
| left shift | 3 elements | 246.4 | 89.0 | 2.77× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 563.1 | 203.3 | 2.77× faster |
| true divide | 3 elements | 245.1 | 88.5 | 2.77× faster |
| integer maximum | 3 elements, int64 | 246.4 | 88.9 | 2.77× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 571.4 | 206.2 | 2.77× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,112.3 | 8,338.7 | 2.77× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 231,487.4 | 83,517.5 | 2.77× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,763.8 | 636.2 | 2.77× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,851.9 | 4,630.9 | 2.78× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,861.8 | 1,391.4 | 2.78× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 574.1 | 206.7 | 2.78× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,772.6 | 637.3 | 2.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 563.5 | 202.5 | 2.78× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,783.9 | 640.9 | 2.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 608.1 | 218.4 | 2.78× faster |
| ix | 1,024 elements | 1,267.4 | 455.0 | 2.79× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 9,347.3 | 3,354.2 | 2.79× faster |
| integer minimum | 3 elements, int64 | 247.2 | 88.7 | 2.79× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 202.5 | 72.6 | 2.79× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 608.7 | 218.1 | 2.79× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,120.3 | 82,090.6 | 2.79× faster |
| Arguments: reshape copy | 8 × 3, float64 | 665.3 | 238.2 | 2.79× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,308.9 | 82,105.8 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,957.9 | 1,417.0 | 2.79× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,024.3 | 1,798.6 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 709.8 | 253.9 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 702.6 | 251.3 | 2.80× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,564.3 | 81,705.0 | 2.80× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 13,645.9 | 4,875.0 | 2.80× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 13,661.5 | 4,880.1 | 2.80× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 13,671.9 | 4,880.2 | 2.80× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 853,408.4 | 304,616.8 | 2.80× faster |
| integer subtract | 3 elements, int64 | 246.4 | 87.9 | 2.80× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,151.3 | 81,754.4 | 2.80× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 233,227.5 | 83,181.4 | 2.80× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 204.4 | 72.9 | 2.80× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,713,875.0 | 611,141.6 | 2.80× faster |
| subtract | 3 elements | 249.3 | 88.9 | 2.81× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 571.9 | 203.8 | 2.81× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 13,625.0 | 4,854.3 | 2.81× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 13,614.6 | 4,849.0 | 2.81× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 855,400.0 | 304,650.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,979.0 | 1,417.0 | 2.81× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 13,666.6 | 4,864.6 | 2.81× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,773.7 | 631.3 | 2.81× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,939.2 | 1,046.0 | 2.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 698.9 | 248.7 | 2.81× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,435.9 | 1,222.3 | 2.81× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,913.1 | 1,392.1 | 2.81× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,895.1 | 81,724.9 | 2.81× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 615.4 | 218.7 | 2.81× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 13,651.0 | 4,849.0 | 2.82× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 13,656.2 | 4,849.0 | 2.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 616.5 | 218.7 | 2.82× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 876.0 | 310.7 | 2.82× faster |
| fmin.different | 3 elements | 255.5 | 90.6 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 231.1 | 81.9 | 2.82× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 573.2 | 203.0 | 2.82× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 6,978.1 | 2,470.4 | 2.82× faster |
| right shift | 3 elements | 247.0 | 87.4 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 584.3 | 206.4 | 2.83× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,706.0 | 82,861.4 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 724.0 | 255.5 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 599.9 | 211.8 | 2.83× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 445,491.8 | 157,200.0 | 2.83× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,726.9 | 83,169.1 | 2.83× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 50,267.7 | 17,727.6 | 2.84× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 585.9 | 206.5 | 2.84× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 6,998.7 | 2,466.3 | 2.84× faster |
| Arguments: diag offset | 8 × 3, float64 | 578.3 | 203.8 | 2.84× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 1,991.7 | 701.7 | 2.84× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,792.1 | 631.3 | 2.84× faster |
| Arguments: diag offset | 512 × 3, float64 | 591.7 | 208.4 | 2.84× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 24,988.3 | 8,797.3 | 2.84× faster |
| integer add | 3 elements, int64 | 247.6 | 87.1 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 710.6 | 250.0 | 2.84× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,704,833.4 | 599,566.8 | 2.84× faster |
| bitwise and | 3 elements | 248.5 | 87.4 | 2.84× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 580.4 | 204.1 | 2.84× faster |
| integer multiply | 3 elements, int64 | 247.9 | 87.1 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,051.8 | 721.2 | 2.84× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,788.7 | 627.9 | 2.85× faster |
| Array method: prod | 3 elements | 450.2 | 158.0 | 2.85× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 626.3 | 219.7 | 2.85× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,790.4 | 627.5 | 2.85× faster |
| flip | 1,024 elements | 271.1 | 95.0 | 2.85× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 444,966.6 | 155,858.4 | 2.85× faster |
| bitwise xor | 3 elements | 248.8 | 87.1 | 2.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 834.0 | 292.1 | 2.86× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,788.3 | 626.2 | 2.86× faster |
| bitwise or | 3 elements | 248.8 | 87.1 | 2.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,493.0 | 1,223.0 | 2.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,476.4 | 1,217.1 | 2.86× faster |
| add | 3 elements | 249.8 | 87.5 | 2.86× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 456,775.0 | 159,866.6 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 722.3 | 252.8 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 734.1 | 256.8 | 2.86× faster |
| flip | 3 elements | 270.9 | 94.8 | 2.86× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,687.1 | 4,082.9 | 2.86× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 25,180.6 | 8,784.0 | 2.87× faster |
| logical xor | 3 elements | 249.2 | 86.9 | 2.87× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.7 | 247.1 | 2.87× faster |
| Arguments: randint dtype | 512 Boolean elements | 2,785.4 | 970.9 | 2.87× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 444,866.8 | 154,941.8 | 2.87× faster |
| squeeze | 1 × 3 | 195.6 | 68.1 | 2.87× faster |
| maximum | 3 elements | 253.7 | 88.3 | 2.87× faster |
| minimum | 3 elements | 253.8 | 88.3 | 2.87× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 582.7 | 202.8 | 2.87× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,334.6 | 812.1 | 2.87× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 456,808.4 | 158,775.0 | 2.88× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,783.8 | 619.6 | 2.88× faster |
| multiply | 3 elements | 251.5 | 87.2 | 2.88× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,304.4 | 451.8 | 2.89× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,397.9 | 7,752.9 | 2.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 711.9 | 246.4 | 2.89× faster |
| Arguments: bincount weights | 512 elements | 1,631.2 | 564.6 | 2.89× faster |
| operator.divmod | 3 elements | 605.4 | 209.5 | 2.89× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 27,317.6 | 9,453.1 | 2.89× faster |
| sign | 1,024 elements | 957.1 | 331.2 | 2.89× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,435.2 | 7,762.5 | 2.89× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,368.0 | 1,165.2 | 2.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 711.4 | 246.1 | 2.89× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 446,525.0 | 154,416.6 | 2.89× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,796.7 | 621.3 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,373.4 | 1,166.0 | 2.89× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,035.2 | 41,139.4 | 2.89× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,872.0 | 1,335.9 | 2.90× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,101.0 | 41,087.0 | 2.90× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,798.7 | 620.4 | 2.90× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 12,147.9 | 4,187.5 | 2.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 760.7 | 261.4 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 745.6 | 256.2 | 2.91× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 56,553.6 | 19,428.3 | 2.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,281.7 | 1,127.0 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 723.3 | 248.4 | 2.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 761.7 | 261.6 | 2.91× faster |
| ix | 3 elements | 1,267.2 | 434.6 | 2.92× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,802.9 | 618.3 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 747.1 | 256.2 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,389.2 | 476.4 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 712.1 | 244.1 | 2.92× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 127,458.3 | 43,694.4 | 2.92× faster |
| logical or | 3 elements | 256.1 | 87.8 | 2.92× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,894.8 | 1,334.9 | 2.92× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 761.7 | 260.7 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,296.1 | 1,128.3 | 2.92× faster |
| logical and | 3 elements | 256.6 | 87.8 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,388.5 | 474.6 | 2.93× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 382.2 | 130.6 | 2.93× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 27,343.7 | 9,343.8 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,571.8 | 1,220.1 | 2.93× faster |
| Output reuse: take | 512 × 3, float64 | 3,825.4 | 1,306.3 | 2.93× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 9,569.4 | 3,267.4 | 2.93× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 653.3 | 223.0 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,371.3 | 1,149.4 | 2.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,520.4 | 1,541.0 | 2.93× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 127,583.4 | 43,472.4 | 2.93× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 9,305.5 | 3,170.1 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,307.5 | 1,126.6 | 2.94× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 730.0 | 248.5 | 2.94× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,592.1 | 1,223.0 | 2.94× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,507.3 | 4,257.9 | 2.94× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 654.9 | 222.8 | 2.94× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 263,208.4 | 89,525.0 | 2.94× faster |
| Arguments: full dtype | 512 × 3, int64 | 833.3 | 283.4 | 2.94× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 383.2 | 130.3 | 2.94× faster |
| normalize | 1,024 elements | 1,441.0 | 489.8 | 2.94× faster |
| floor divide | 1,024 elements | 5,051.2 | 1,715.2 | 2.94× faster |
| flatnonzero | 1,024 elements | 2,581.5 | 876.0 | 2.95× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 9,340.3 | 3,166.7 | 2.95× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 654.9 | 222.0 | 2.95× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 9,322.9 | 3,159.7 | 2.95× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 28,756.9 | 9,744.4 | 2.95× faster |
| copysign | 1,024 elements | 708.9 | 240.0 | 2.95× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 9,347.2 | 3,163.2 | 2.96× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 656.6 | 222.2 | 2.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 736.0 | 249.0 | 2.96× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,680.8 | 4,628.5 | 2.96× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 598.6 | 202.5 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,370.6 | 1,139.6 | 2.96× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,608.3 | 1,895.9 | 2.96× faster |
| fliplr | 3 elements | 231.1 | 78.1 | 2.96× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,312.2 | 1,119.5 | 2.96× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,927.1 | 988.7 | 2.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,377.4 | 1,140.6 | 2.96× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 691.9 | 233.6 | 2.96× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,175.4 | 4,446.0 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,132.7 | 719.1 | 2.97× faster |
| Array method: astype | 1,024 elements | 639.4 | 215.6 | 2.97× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,092.3 | 9,807.3 | 2.97× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 826.3 | 278.2 | 2.97× faster |
| Array method: max | 1,024 elements | 457.2 | 153.9 | 2.97× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 581.2 | 195.6 | 2.97× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 686.4 | 231.0 | 2.97× faster |
| Array method: min | 1,024 elements | 463.2 | 155.9 | 2.97× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,582.9 | 1,542.0 | 2.97× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,795.0 | 603.3 | 2.98× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 652.3 | 219.2 | 2.98× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,210.2 | 4,435.8 | 2.98× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 564.9 | 189.5 | 2.98× faster |
| divmod | 3 elements | 599.1 | 200.9 | 2.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 761.6 | 255.2 | 2.98× faster |
| Output reuse: sqrt | 8 × 3, float64 | 198.3 | 66.5 | 2.98× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 651.9 | 218.4 | 2.98× faster |
| Output reuse: signbit | 8 × 3, float64 | 199.9 | 67.0 | 2.98× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 581.2 | 194.7 | 2.99× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 602.7 | 201.8 | 2.99× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 27,380.2 | 9,156.2 | 2.99× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 570.1 | 190.4 | 2.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 659.8 | 220.4 | 2.99× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 759.3 | 253.6 | 2.99× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,174.3 | 6,401.4 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 624.9 | 208.5 | 3.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,237.5 | 412.5 | 3.00× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,805.0 | 601.7 | 3.00× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,481.5 | 1,826.9 | 3.00× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,810.4 | 603.3 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 703.8 | 234.5 | 3.00× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,779.2 | 592.8 | 3.00× faster |
| fliplr | 1,024 elements | 232.3 | 77.4 | 3.00× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,445.5 | 814.8 | 3.00× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 27,505.1 | 9,161.4 | 3.00× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 249.3 | 83.0 | 3.00× faster |
| in-place add | 1,024 elements | 625.0 | 208.2 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 625.2 | 208.2 | 3.00× faster |
| in-place left shift | 1,024 elements | 625.2 | 208.2 | 3.00× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 27,406.3 | 9,125.0 | 3.00× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,660.0 | 2,550.4 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.1 | 206.1 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 625.2 | 208.0 | 3.01× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,872.9 | 1,288.8 | 3.01× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,708.6 | 3,895.5 | 3.01× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,044.5 | 347.5 | 3.01× faster |
| in-place subtract | 1,024 elements | 625.0 | 207.9 | 3.01× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 27,453.1 | 9,130.2 | 3.01× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 608.9 | 202.5 | 3.01× faster |
| integer operator.negative | 3 elements, int64 | 235.1 | 78.2 | 3.01× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 581.5 | 193.4 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 709.0 | 235.7 | 3.01× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 620.4 | 206.2 | 3.01× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 589.2 | 195.8 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 715.2 | 237.6 | 3.01× faster |
| remainder | 1,024 elements | 5,142.7 | 1,708.7 | 3.01× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.4 | 210.8 | 3.01× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 583.0 | 193.7 | 3.01× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.5 | 210.1 | 3.01× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,132.6 | 6,356.0 | 3.01× faster |
| Array method: sum | 1,024 elements | 561.0 | 186.3 | 3.01× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,522.3 | 36,031.6 | 3.01× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.3 | 210.8 | 3.01× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 442.5 | 146.8 | 3.01× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,810.4 | 600.4 | 3.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,445.2 | 1,142.3 | 3.02× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 9,763.9 | 3,236.2 | 3.02× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,553.3 | 35,974.4 | 3.02× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,812.5 | 600.0 | 3.02× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,784.4 | 590.6 | 3.02× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 79,625.1 | 26,347.0 | 3.02× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.5 | 222.8 | 3.02× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,531.8 | 35,895.8 | 3.02× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,895.3 | 1,288.2 | 3.02× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 27,067.6 | 8,947.9 | 3.03× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,825.4 | 603.3 | 3.03× faster |
| Output reuse: round | 512 × 3, float64 | 751.7 | 248.4 | 3.03× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 767.4 | 253.6 | 3.03× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.4 | 209.6 | 3.03× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 674.0 | 222.7 | 3.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,426.9 | 2,783.2 | 3.03× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 570.4 | 188.3 | 3.03× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,820.4 | 600.8 | 3.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 1,374.9 | 3.03× faster |
| integer operator.invert | 3 elements, int64 | 238.3 | 78.6 | 3.03× faster |
| Output reuse: degrees | 8 × 3, float64 | 219.6 | 72.4 | 3.03× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 663.7 | 218.7 | 3.03× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,567.3 | 35,768.1 | 3.04× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,822.9 | 600.4 | 3.04× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 579.8 | 190.8 | 3.04× faster |
| Output reuse: rint | 8 × 3, float64 | 198.3 | 65.2 | 3.04× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 594.4 | 195.1 | 3.05× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 581.1 | 190.8 | 3.05× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 27,114.6 | 8,901.0 | 3.05× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,717.6 | 1,220.3 | 3.05× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 27,145.9 | 8,906.2 | 3.05× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,529.5 | 1,813.5 | 3.05× faster |
| 3D vector negation | pre-existing rows | 240.2 | 78.8 | 3.05× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,777.5 | 910.2 | 3.05× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,725.2 | 1,220.4 | 3.05× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,778.9 | 910.3 | 3.05× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,466.9 | 2,772.7 | 3.05× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,334.5 | 437.0 | 3.05× faster |
| mod | 1,024 elements | 5,211.4 | 1,706.4 | 3.05× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 618.5 | 202.5 | 3.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,332.6 | 436.2 | 3.05× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,817.1 | 594.6 | 3.06× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,817.5 | 594.6 | 3.06× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 618.2 | 202.1 | 3.06× faster |
| integer operator.positive | 3 elements, int64 | 237.1 | 77.5 | 3.06× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 596.0 | 194.7 | 3.06× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 429.9 | 140.3 | 3.06× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,822.1 | 594.6 | 3.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 726.7 | 237.1 | 3.06× faster |
| Output reuse: radians | 8 × 3, float64 | 221.0 | 72.1 | 3.07× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 733.4 | 238.9 | 3.07× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,825.4 | 594.6 | 3.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,739.3 | 1,217.3 | 3.07× faster |
| integer equal | 3 elements, int64 | 247.9 | 80.6 | 3.07× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,828.7 | 594.6 | 3.08× faster |
| Arguments: repeat counts | 8 × 3, float64 | 555.0 | 180.4 | 3.08× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,306.3 | 1,399.8 | 3.08× faster |
| around.decimals | 3 elements | 1,492.9 | 485.2 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 721.7 | 234.5 | 3.08× faster |
| bool | scalar 1,024 | 176.4 | 57.3 | 3.08× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,831.7 | 595.0 | 3.08× faster |
| integer greater | 3 elements, int64 | 249.9 | 81.1 | 3.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,471.0 | 1,127.0 | 3.08× faster |
| integer greater equal | 3 elements, int64 | 250.2 | 81.2 | 3.08× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 772.7 | 250.8 | 3.08× faster |
| Output reuse: isinf | 8 × 3, float64 | 206.0 | 66.9 | 3.08× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 308.3 | 3.08× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,307.8 | 748.9 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 741.4 | 240.6 | 3.08× faster |
| integer less equal | 3 elements, int64 | 248.6 | 80.6 | 3.08× faster |
| 3D vector unary plus | pre-existing rows | 240.1 | 77.9 | 3.08× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,836.7 | 595.4 | 3.08× faster |
| 2D vector unary plus | pre-existing rows | 239.3 | 77.6 | 3.08× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,834.2 | 594.6 | 3.08× faster |
| full | 1,024 elements | 655.1 | 212.1 | 3.09× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,468.5 | 2,417.7 | 3.09× faster |
| integer not equal | 3 elements, int64 | 249.1 | 80.6 | 3.09× faster |
| integer operator.absolute | 3 elements, int64 | 238.1 | 77.0 | 3.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.1 | 1,375.0 | 3.09× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 638.0 | 206.4 | 3.09× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,767.6 | 1,218.4 | 3.09× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,931.4 | 947.9 | 3.09× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,466.7 | 1,120.8 | 3.09× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 638.3 | 206.4 | 3.09× faster |
| Arguments: full like dtype | 512 × 3, int64 | 966.7 | 312.5 | 3.09× faster |
| integer less | 3 elements, int64 | 249.5 | 80.6 | 3.09× faster |
| hstack | 1,024 elements | 1,115.2 | 360.4 | 3.09× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,470.2 | 2,413.5 | 3.10× faster |
| Arguments: ones dtype | 512 × 3, int64 | 812.5 | 262.5 | 3.10× faster |
| bool | scalar 3 | 178.2 | 57.5 | 3.10× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,508.9 | 809.4 | 3.10× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,808.4 | 583.3 | 3.10× faster |
| in-place right shift | 1,024 elements | 645.5 | 208.2 | 3.10× faster |
| round.decimals | 3 elements | 1,499.7 | 483.3 | 3.10× faster |
| broadcast arrays | 1,024 elements | 734.1 | 236.3 | 3.11× faster |
| 2D vector negation | pre-existing rows | 239.9 | 77.2 | 3.11× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 603.5 | 194.0 | 3.11× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,172.8 | 1,019.7 | 3.11× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,334.0 | 749.9 | 3.11× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,334.1 | 749.9 | 3.11× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 13,320.8 | 4,279.1 | 3.11× faster |
| diag | 3 elements | 656.7 | 210.8 | 3.11× faster |
| Output reuse: isnan | 8 × 3, float64 | 206.5 | 66.2 | 3.12× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,040.3 | 1,613.4 | 3.12× faster |
| Output reuse: isfinite | 8 × 3, float64 | 207.1 | 66.3 | 3.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,895.6 | 4,124.8 | 3.13× faster |
| random.rand | 3 elements | 355.3 | 113.6 | 3.13× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 685.1 | 219.1 | 3.13× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,061.0 | 1,618.0 | 3.13× faster |
| broadcast arrays | 3 elements | 738.8 | 236.1 | 3.13× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 773.8 | 247.2 | 3.13× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,771.2 | 565.8 | 3.13× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 645.2 | 206.1 | 3.13× faster |
| greater equal | 3 elements | 254.0 | 81.1 | 3.13× faster |
| Output reuse: positive | 8 × 3, float64 | 209.8 | 67.0 | 3.13× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,010.4 | 3,195.9 | 3.13× faster |
| Output reuse: floor | 8 × 3, float64 | 204.6 | 65.3 | 3.13× faster |
| greater | 3 elements | 254.1 | 81.1 | 3.13× faster |
| Output reuse: invert | 8 × 3, int64 | 200.4 | 64.0 | 3.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,682.3 | 2,770.0 | 3.13× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,233.3 | 712.5 | 3.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,680.2 | 2,768.7 | 3.14× faster |
| vstack | 1,024 elements | 1,465.1 | 467.2 | 3.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 688.5 | 219.4 | 3.14× faster |
| not equal | 3 elements | 254.0 | 80.9 | 3.14× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 27,111.3 | 8,639.0 | 3.14× faster |
| 3D vector component-wise division | pre-existing rows | 260.4 | 82.9 | 3.14× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,774.1 | 565.1 | 3.14× faster |
| Output reuse: trunc | 8 × 3, float64 | 204.8 | 65.2 | 3.14× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,937.5 | 934.9 | 3.14× faster |
| Arguments: index memoryview | 8 × 3, float64 | 950.8 | 302.4 | 3.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 775.1 | 246.4 | 3.15× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 688.2 | 218.7 | 3.15× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 776.7 | 246.7 | 3.15× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,810.4 | 575.0 | 3.15× faster |
| 2D vector component-wise division | pre-existing rows | 258.6 | 82.1 | 3.15× faster |
| equal | 3 elements | 254.7 | 80.8 | 3.15× faster |
| Output reuse: sign | 8 × 3, float64 | 213.5 | 67.7 | 3.15× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,704.6 | 1,174.1 | 3.16× faster |
| integer operator.subtract | 3 elements, int64 | 259.6 | 82.3 | 3.16× faster |
| diagonal | 32 × 32 | 423.7 | 134.2 | 3.16× faster |
| diagonal | 1 × 3 | 423.2 | 134.0 | 3.16× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,585.2 | 4,932.5 | 3.16× faster |
| operator.right shift | 3 elements | 262.8 | 83.1 | 3.16× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,942.4 | 2,194.7 | 3.16× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,714.7 | 1,174.3 | 3.16× faster |
| Output reuse: negative | 8 × 3, float64 | 206.1 | 65.1 | 3.17× faster |
| random.uniform | 1,024 elements | 5,128.9 | 1,619.4 | 3.17× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 27,097.4 | 8,555.3 | 3.17× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 27,278.0 | 8,611.0 | 3.17× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,717.9 | 1,173.3 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,234.4 | 704.4 | 3.17× faster |
| less equal | 3 elements | 255.8 | 80.6 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,958.1 | 4,082.9 | 3.17× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,609.8 | 4,917.1 | 3.17× faster |
| less | 3 elements | 256.0 | 80.6 | 3.18× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,827.7 | 41,191.8 | 3.18× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 305,151.8 | 96,035.6 | 3.18× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 27,152.6 | 8,541.6 | 3.18× faster |
| Output reuse: abs | 8 × 3, float64 | 207.4 | 65.2 | 3.18× faster |
| Output reuse: ceil | 8 × 3, float64 | 205.1 | 64.5 | 3.18× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,132.8 | 670.3 | 3.18× faster |
| Arguments: full like array fill | 8 × 3, float64 | 579.4 | 182.1 | 3.18× faster |
| sort | 3 elements, non-monotonic | 530.2 | 166.6 | 3.18× faster |
| 3D vector subtraction | pre-existing rows | 262.5 | 82.5 | 3.18× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 27,194.4 | 8,541.6 | 3.18× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 27,139.0 | 8,514.0 | 3.19× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,889.4 | 41,061.9 | 3.19× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,437.8 | 764.8 | 3.19× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 305,282.3 | 95,682.5 | 3.19× faster |
| Output reuse: logical not | 8 × 3, float64 | 210.4 | 65.9 | 3.19× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,009.9 | 1,569.9 | 3.19× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 27,347.4 | 8,569.3 | 3.19× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,012.7 | 1,570.5 | 3.19× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 27,264.0 | 8,541.7 | 3.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 670.7 | 210.0 | 3.19× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,743.4 | 1,170.6 | 3.20× faster |
| diff | 1,024 elements | 1,329.9 | 415.7 | 3.20× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 306,684.9 | 95,846.2 | 3.20× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,730.6 | 852.7 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.6 | 207.4 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 676.4 | 210.9 | 3.21× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.9 | 211.6 | 3.21× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 306,721.8 | 95,588.9 | 3.21× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,137.7 | 665.9 | 3.21× faster |
| 2D vector subtraction | pre-existing rows | 263.7 | 82.1 | 3.21× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,585.3 | 805.2 | 3.21× faster |
| integer divmod | 3 elements, int64 | 590.3 | 183.8 | 3.21× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 613.4 | 190.8 | 3.22× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 79,625.1 | 24,750.0 | 3.22× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,837.9 | 3,365.6 | 3.22× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 79,611.0 | 24,708.3 | 3.22× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 10,854.4 | 3,367.6 | 3.22× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 79,708.3 | 24,722.0 | 3.22× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 79,611.0 | 24,680.7 | 3.23× faster |
| 2D vector component-wise multiplication | pre-existing rows | 266.9 | 82.7 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,957.9 | 916.9 | 3.23× faster |
| integer operator.add | 3 elements, int64 | 265.1 | 82.2 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,958.6 | 917.0 | 3.23× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 679.0 | 210.4 | 3.23× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 626.9 | 194.3 | 3.23× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 79,652.7 | 24,680.7 | 3.23× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 623.0 | 193.0 | 3.23× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 666.2 | 206.4 | 3.23× faster |
| integer operator.bitwise or | 3 elements, int64 | 266.1 | 82.4 | 3.23× faster |
| integer operator.bitwise and | 3 elements, int64 | 265.8 | 82.3 | 3.23× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 79,778.0 | 24,694.7 | 3.23× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 11,002.6 | 3,404.7 | 3.23× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 629.1 | 194.7 | 3.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,333.5 | 4,125.1 | 3.23× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 79,666.7 | 24,638.7 | 3.23× faster |
| integer operator.multiply | 3 elements, int64 | 265.6 | 82.1 | 3.23× faster |
| operator.left shift | 3 elements | 267.5 | 82.6 | 3.24× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.0 | 209.6 | 3.24× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 10,691.7 | 3,300.0 | 3.24× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 5,333.0 | 1,645.5 | 3.24× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 21,075.6 | 6,502.1 | 3.24× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 139,805.7 | 43,125.0 | 3.24× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.5 | 209.5 | 3.24× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.2 | 209.6 | 3.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,250.0 | 4,083.5 | 3.24× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 444.5 | 137.0 | 3.24× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.0 | 667.1 | 3.25× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,733.9 | 3,304.7 | 3.25× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 140,041.7 | 43,097.3 | 3.25× faster |
| eye | 32 × 32 | 978.3 | 301.0 | 3.25× faster |
| array | 1,024 elements | 19,659.6 | 6,049.2 | 3.25× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,908.9 | 587.2 | 3.25× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 21,033.6 | 6,468.5 | 3.25× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 140,388.7 | 43,153.1 | 3.25× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 140,319.3 | 43,125.0 | 3.25× faster |
| Arguments: isclose atol | 512 × 3, float64 | 10,729.2 | 3,295.9 | 3.26× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,550.0 | 783.3 | 3.26× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,124.0 | 4,337.0 | 3.26× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 617.8 | 189.5 | 3.26× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 446.8 | 137.0 | 3.26× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 631.7 | 193.7 | 3.26× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 659.3 | 202.1 | 3.26× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 658.9 | 202.0 | 3.26× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 21,274.5 | 6,522.2 | 3.26× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,120.8 | 650.0 | 3.26× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 632.0 | 193.7 | 3.26× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 21,292.3 | 6,525.3 | 3.26× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,333.4 | 6,231.0 | 3.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,230.6 | 683.3 | 3.26× faster |
| operator.xor | 3 elements | 269.2 | 82.4 | 3.26× faster |
| 3D vector component-wise multiplication | pre-existing rows | 269.3 | 82.5 | 3.27× faster |
| in-place floor divide | 1,024 elements | 1,770.6 | 542.0 | 3.27× faster |
| cumprod | 1,024 elements | 4,369.1 | 1,337.5 | 3.27× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,212.2 | 6,181.8 | 3.27× faster |
| linalg.norm | 1,024 elements | 821.2 | 251.2 | 3.27× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,841.2 | 868.7 | 3.27× faster |
| 2D vector addition | pre-existing rows | 268.4 | 82.0 | 3.27× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 433.3 | 132.4 | 3.27× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 442.2 | 135.0 | 3.28× faster |
| copy | 3 elements | 278.1 | 84.9 | 3.28× faster |
| Output reuse: any | 512 × 3, float64 | 4,058.3 | 1,237.7 | 3.28× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,104.1 | 641.7 | 3.28× faster |
| 3D vector addition | pre-existing rows | 269.2 | 82.1 | 3.28× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,921.8 | 585.9 | 3.28× faster |
| Output reuse: fabs | 8 × 3, float64 | 221.5 | 67.5 | 3.28× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 10,631.0 | 3,238.0 | 3.28× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,356.5 | 1,934.0 | 3.29× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 987.5 | 300.0 | 3.29× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,697.9 | 1,123.0 | 3.29× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 10,827.4 | 3,285.7 | 3.30× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,333.4 | 708.0 | 3.30× faster |
| around | 1,024 elements | 810.6 | 245.8 | 3.30× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,422.4 | 734.6 | 3.30× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,397.7 | 1,938.7 | 3.30× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 667.6 | 202.3 | 3.30× faster |
| Output reuse: clip | 512 × 3, float64 | 2,176.9 | 659.4 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 832.8 | 3.30× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,412.8 | 730.1 | 3.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 669.1 | 202.5 | 3.30× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,045.1 | 1,224.0 | 3.30× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,426.3 | 734.0 | 3.31× faster |
| Output reuse: hypot | 8 × 3, float64 | 394.7 | 119.4 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 13,774.2 | 4,165.9 | 3.31× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 10,708.3 | 3,238.1 | 3.31× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,850.2 | 861.2 | 3.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,207.9 | 667.1 | 3.31× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.1 | 667.1 | 3.31× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,429.5 | 733.3 | 3.31× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,481.8 | 749.1 | 3.31× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,432.7 | 734.0 | 3.31× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,420.5 | 730.1 | 3.32× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 10,637.0 | 3,208.4 | 3.32× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,910.2 | 576.0 | 3.32× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 313.8 | 94.6 | 3.32× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,333.4 | 41,066.0 | 3.32× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 676.6 | 203.8 | 3.32× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,424.4 | 730.1 | 3.32× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 10,756.0 | 3,238.0 | 3.32× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,375.1 | 41,036.5 | 3.32× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 21,708.1 | 6,527.9 | 3.33× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,428.2 | 730.1 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,770.6 | 833.1 | 3.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 675.6 | 203.1 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,770.7 | 833.0 | 3.33× faster |
| positive | 1,024 elements | 630.4 | 189.4 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 1,965.8 | 590.5 | 3.33× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,428.0 | 6,132.7 | 3.33× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 9,356.9 | 2,807.9 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,291.1 | 687.4 | 3.33× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,499.9 | 749.9 | 3.33× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 10,726.1 | 3,214.3 | 3.34× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 21,810.6 | 6,526.1 | 3.34× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,439.1 | 729.5 | 3.34× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,689.5 | 6,185.6 | 3.34× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,285.0 | 1,580.0 | 3.34× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 10,851.1 | 3,244.0 | 3.34× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,533.3 | 1,054.2 | 3.35× faster |
| Arguments: take clip | 512 × 3, float64 | 4,441.7 | 1,325.0 | 3.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.1 | 832.8 | 3.35× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,375.1 | 708.0 | 3.35× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 45,778.6 | 13,631.8 | 3.36× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 41,944.4 | 12,486.3 | 3.36× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,442.3 | 726.9 | 3.36× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,667.3 | 496.0 | 3.36× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 22,854.1 | 6,796.9 | 3.36× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 22,901.1 | 6,807.3 | 3.36× faster |
| where | 3 elements | 511.6 | 152.0 | 3.37× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,027.7 | 1,196.2 | 3.37× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 23,046.9 | 6,843.8 | 3.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 10,767.9 | 3,196.4 | 3.37× faster |
| trace | 32 × 32 | 704.1 | 209.0 | 3.37× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 354,216.6 | 105,091.8 | 3.37× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 21,909.5 | 6,499.9 | 3.37× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,712.1 | 507.5 | 3.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,249.8 | 666.1 | 3.38× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,043.6 | 1,196.4 | 3.38× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 22,968.7 | 6,791.6 | 3.38× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 22,854.1 | 6,744.8 | 3.39× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 4,021.8 | 1,186.5 | 3.39× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,803.5 | 531.6 | 3.39× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 22,125.9 | 6,520.8 | 3.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 22,921.9 | 6,750.0 | 3.40× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,142.4 | 1,218.8 | 3.40× faster |
| round | 1,024 elements | 738.9 | 217.3 | 3.40× faster |
| frombuffer.offset | 1,024 elements | 340.6 | 100.1 | 3.40× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 23,093.7 | 6,786.5 | 3.40× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 22,958.3 | 6,744.9 | 3.40× faster |
| integer operator.equal | 3 elements, int64 | 266.2 | 78.2 | 3.40× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,905.5 | 559.7 | 3.40× faster |
| frombuffer.offset | 3 elements | 339.9 | 99.8 | 3.41× faster |
| integer operator.less | 3 elements, int64 | 266.6 | 78.2 | 3.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,937.6 | 2,916.9 | 3.41× faster |
| integer operator.greater equal | 3 elements, int64 | 267.6 | 78.5 | 3.41× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,138.9 | 1,213.5 | 3.41× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 66,750.0 | 19,555.7 | 3.41× faster |
| integer operator.greater | 3 elements, int64 | 267.9 | 78.5 | 3.41× faster |
| not equal | 1,024 elements | 650.7 | 190.6 | 3.41× faster |
| equal | 1,024 elements | 650.2 | 190.4 | 3.42× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 66,750.0 | 19,541.6 | 3.42× faster |
| greater equal | 1,024 elements | 650.4 | 190.4 | 3.42× faster |
| greater | 1,024 elements | 650.5 | 190.4 | 3.42× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 688.5 | 201.5 | 3.42× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,701.9 | 497.9 | 3.42× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 67,055.3 | 19,611.3 | 3.42× faster |
| integer operator.not equal | 3 elements, int64 | 267.3 | 78.2 | 3.42× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 66,889.0 | 19,555.7 | 3.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 791.9 | 3.42× faster |
| integer operator.less equal | 3 elements, int64 | 267.2 | 78.1 | 3.42× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 66,958.4 | 19,555.7 | 3.42× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 66,875.0 | 19,528.0 | 3.42× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 66,874.9 | 19,527.7 | 3.42× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 632.8 | 184.7 | 3.43× faster |
| less equal | 1,024 elements | 652.6 | 190.4 | 3.43× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 67,028.0 | 19,555.7 | 3.43× faster |
| less | 1,024 elements | 652.7 | 190.4 | 3.43× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,555.6 | 745.0 | 3.43× faster |
| Arguments: full like shape | 512 × 3, float64 | 958.3 | 279.1 | 3.43× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 641,350.0 | 186,656.6 | 3.44× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,097.2 | 319.2 | 3.44× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 708.5 | 3.44× faster |
| rollaxis | 16 × 64 | 389.6 | 113.1 | 3.44× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,115.0 | 1,194.4 | 3.45× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 5,000.7 | 1,450.3 | 3.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,917.0 | 2,875.0 | 3.45× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,108.8 | 611.3 | 3.45× faster |
| trace | 1 × 3 | 702.4 | 203.4 | 3.45× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,085.3 | 1,182.6 | 3.45× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,250.0 | 1,230.1 | 3.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 9,649.1 | 2,792.5 | 3.46× faster |
| rollaxis | 1 × 3 | 391.0 | 113.1 | 3.46× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 191.6 | 3.46× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,691.9 | 1,935.1 | 3.46× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,509.9 | 1,593.2 | 3.46× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 9,644.0 | 2,787.9 | 3.46× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,912.4 | 552.8 | 3.46× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 6,683.1 | 1,931.7 | 3.46× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 5,053.4 | 1,460.5 | 3.46× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,108.0 | 608.9 | 3.46× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 6,663.1 | 1,923.5 | 3.46× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,158.8 | 1,200.4 | 3.46× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 274,091.6 | 79,100.0 | 3.47× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,047.9 | 2,033.3 | 3.47× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,937.3 | 558.8 | 3.47× faster |
| clip | 1,024 elements | 1,837.7 | 530.1 | 3.47× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 281,341.8 | 81,141.6 | 3.47× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 274,266.6 | 79,083.4 | 3.47× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,511.9 | 1,589.3 | 3.47× faster |
| Output reuse: remainder | 8 × 3, float64 | 475.6 | 137.1 | 3.47× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.5 | 708.5 | 3.47× faster |
| full like | 1,024 elements | 751.1 | 216.5 | 3.47× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,214.3 | 1,214.3 | 3.47× faster |
| Arguments: allclose atol | 512 × 3, float64 | 11,720.8 | 3,377.0 | 3.47× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,529.8 | 1,593.2 | 3.47× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,527.8 | 1,591.3 | 3.47× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,042.2 | 875.0 | 3.48× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,533.7 | 1,591.3 | 3.48× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,525.8 | 1,587.3 | 3.48× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 11,768.8 | 3,379.2 | 3.48× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 9,820.4 | 2,819.4 | 3.48× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 958.3 | 275.0 | 3.48× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,561.5 | 1,595.2 | 3.49× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,130.9 | 1,184.5 | 3.49× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,678.0 | 481.1 | 3.49× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 5,095.0 | 1,460.5 | 3.49× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,462.0 | 2,425.1 | 3.49× faster |
| Contour: column slice add | 40 × 2, float64 | 570.2 | 163.3 | 3.49× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,543.7 | 1,587.3 | 3.49× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,131.2 | 610.2 | 3.49× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.5 | 666.9 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.2 | 749.9 | 3.50× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,526.1 | 2,435.3 | 3.50× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,016.6 | 3,425.0 | 3.51× faster |
| eye | 2 × 2 | 675.6 | 192.3 | 3.51× faster |
| logical xor | 1,024 elements | 943.8 | 267.9 | 3.52× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,291.6 | 2,916.9 | 3.53× faster |
| Output reuse: all | 512 × 3, float64 | 4,369.8 | 1,237.5 | 3.53× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 579,162.4 | 163,725.9 | 3.54× faster |
| Output reuse: floor divide | 8 × 3, float64 | 483.0 | 136.5 | 3.54× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,240.4 | 915.0 | 3.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 22,838.6 | 6,447.9 | 3.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 22,916.6 | 6,468.7 | 3.54× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 668.0 | 188.5 | 3.54× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 676.3 | 190.8 | 3.55× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 21,375.0 | 6,027.7 | 3.55× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 23,062.5 | 6,500.0 | 3.55× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 686.2 | 193.4 | 3.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,542.1 | 3,250.0 | 3.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,291.5 | 2,895.6 | 3.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 9,085.3 | 2,555.6 | 3.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 692.1 | 194.7 | 3.56× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 933.3 | 262.5 | 3.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 22,963.6 | 6,453.1 | 3.56× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 690.6 | 194.0 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,683.4 | 472.7 | 3.56× faster |
| Array method: min | 3 elements | 367.7 | 103.1 | 3.57× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,165,900.0 | 607,108.4 | 3.57× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 22,822.9 | 6,390.6 | 3.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.1 | 875.0 | 3.57× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,147,825.0 | 601,125.0 | 3.57× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 21,347.3 | 5,972.3 | 3.57× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,937.5 | 542.0 | 3.57× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 9,277.8 | 2,595.2 | 3.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 9,150.8 | 2,559.5 | 3.58× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,244.8 | 1,746.5 | 3.58× faster |
| Arguments: ones like shape | 512 × 3, float64 | 983.4 | 275.0 | 3.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 879.1 | 245.8 | 3.58× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 3,425.6 | 957.7 | 3.58× faster |
| Arguments: take clip | 8 × 3, float64 | 690.9 | 193.1 | 3.58× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 5,035.8 | 1,407.2 | 3.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 695.0 | 194.2 | 3.58× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,803.0 | 2,738.6 | 3.58× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 9,818.2 | 2,742.4 | 3.58× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 66,875.0 | 18,666.7 | 3.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 23,026.1 | 6,427.1 | 3.58× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 680.0 | 189.8 | 3.58× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 41,958.3 | 11,708.4 | 3.58× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 9,057.5 | 2,525.8 | 3.59× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 3,426.9 | 955.1 | 3.59× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,846.7 | 793.3 | 3.59× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,791.7 | 2,727.3 | 3.59× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,267.3 | 1,745.6 | 3.59× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 22,890.6 | 6,375.0 | 3.59× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,073.1 | 2,805.3 | 3.59× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 9,242.1 | 2,573.4 | 3.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,335.1 | 650.1 | 3.59× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 9,810.6 | 2,731.1 | 3.59× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 22,937.5 | 6,385.4 | 3.59× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,787.9 | 2,723.5 | 3.59× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 5,054.8 | 1,405.7 | 3.60× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,795.5 | 2,723.5 | 3.60× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 9,184.5 | 2,553.6 | 3.60× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,844.7 | 2,734.9 | 3.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,249.9 | 3,125.1 | 3.60× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 66,875.0 | 18,555.7 | 3.60× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 962,525.0 | 267,033.4 | 3.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,125.1 | 3,083.1 | 3.61× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 66,958.3 | 18,555.7 | 3.61× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 9,119.0 | 2,525.8 | 3.61× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 66,861.3 | 18,514.0 | 3.61× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,874.2 | 795.8 | 3.61× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,840.9 | 2,723.4 | 3.61× faster |
| in-place mod | 1,024 elements | 1,959.0 | 542.0 | 3.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 67,194.7 | 18,583.4 | 3.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,604.0 | 3,207.9 | 3.62× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 66,958.4 | 18,486.1 | 3.62× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,584.1 | 712.7 | 3.63× faster |
| isclose | 1,024 elements | 9,682.0 | 2,668.5 | 3.63× faster |
| Array method: max | 3 elements | 366.3 | 100.9 | 3.63× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,592.1 | 713.5 | 3.63× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 9,164.7 | 2,521.8 | 3.63× faster |
| repeat | 1,024 elements | 1,247.2 | 343.1 | 3.63× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 17,784.7 | 4,888.9 | 3.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 66,958.3 | 18,403.0 | 3.64× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,621.2 | 994.2 | 3.64× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,501.9 | 959.0 | 3.65× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,617.3 | 990.4 | 3.65× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 840.4 | 230.0 | 3.65× faster |
| flatnonzero | 3 elements | 581.5 | 159.1 | 3.66× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,911.1 | 522.8 | 3.66× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,871.5 | 1,059.0 | 3.66× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,260.7 | 2,806.6 | 3.66× faster |
| ones | 1,024 elements | 688.7 | 188.4 | 3.66× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,503.2 | 957.7 | 3.66× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,211.3 | 2,791.3 | 3.66× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 458.1 | 125.0 | 3.66× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 67,750.0 | 18,486.1 | 3.66× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 17,951.4 | 4,895.8 | 3.67× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 17,930.7 | 4,889.0 | 3.67× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,740.8 | 4,291.8 | 3.67× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 17,958.3 | 4,895.8 | 3.67× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,909.8 | 520.6 | 3.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 458.9 | 125.0 | 3.67× faster |
| in-place mod | 3 elements | 458.9 | 125.0 | 3.67× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,918.8 | 522.8 | 3.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 125.0 | 3.67× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,528.8 | 960.2 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 878.1 | 238.9 | 3.68× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 3,429.5 | 932.7 | 3.68× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 3,428.2 | 932.0 | 3.68× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 17,909.7 | 4,868.2 | 3.68× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 17,944.5 | 4,875.0 | 3.68× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,854.5 | 775.4 | 3.68× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 888.1 | 241.2 | 3.68× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 17,923.7 | 4,868.2 | 3.68× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,530.1 | 958.3 | 3.68× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 17,944.5 | 4,868.2 | 3.69× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,999.4 | 9,750.6 | 3.69× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,915.8 | 518.9 | 3.69× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,917.5 | 519.3 | 3.69× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 859.6 | 232.7 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 537.0 | 145.3 | 3.70× faster |
| Arguments: full array fill | 512 × 3, float64 | 2,756.2 | 745.8 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| Output reuse: positive | 512 × 3, float64 | 731.1 | 197.6 | 3.70× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,921.0 | 518.5 | 3.71× faster |
| intp | scalar 3 | 203.5 | 54.9 | 3.71× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,174.6 | 9,753.5 | 3.71× faster |
| Array method: sum | 3 elements | 371.2 | 100.0 | 3.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,854.6 | 3,458.9 | 3.72× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,792.1 | 750.2 | 3.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,875.0 | 3,458.0 | 3.72× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 892.1 | 239.6 | 3.72× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 962.5 | 258.4 | 3.72× faster |
| logical not | 1,024 elements | 619.9 | 166.3 | 3.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,020.6 | 542.0 | 3.73× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,086.3 | 1,364.0 | 3.73× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.6 | 144.4 | 3.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,645.5 | 709.0 | 3.73× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 509.6 | 136.4 | 3.74× faster |
| Arguments: identity dtype | 8 × 8, int64 | 977.1 | 261.1 | 3.74× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,104.5 | 1,364.0 | 3.74× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,498.7 | 934.6 | 3.74× faster |
| int64 | scalar 1,024 | 205.5 | 54.9 | 3.74× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,637.5 | 704.1 | 3.75× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 5,116.2 | 1,365.5 | 3.75× faster |
| intp | scalar 1,024 | 205.3 | 54.8 | 3.75× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,613.5 | 964.1 | 3.75× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 905.4 | 241.4 | 3.75× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,985.8 | 795.8 | 3.75× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,501.3 | 932.7 | 3.75× faster |
| int64 | scalar 3 | 205.7 | 54.8 | 3.75× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 5,124.3 | 1,363.3 | 3.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,542.1 | 1,207.9 | 3.76× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,613.5 | 960.9 | 3.76× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 987.5 | 262.5 | 3.76× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,836.8 | 4,472.4 | 3.76× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 16,850.9 | 4,475.7 | 3.76× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 511.7 | 135.9 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 549.0 | 145.7 | 3.77× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,934.0 | 1,309.0 | 3.77× faster |
| 3D vector addition | indexed row, tuple as left operand | 539.3 | 143.0 | 3.77× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,534.6 | 937.2 | 3.77× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,932.3 | 1,307.3 | 3.77× faster |
| identity | 32 × 32 | 1,220.9 | 323.3 | 3.78× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,937.5 | 1,307.3 | 3.78× faster |
| mean: empty rows | 10,000 elements | 6,123.3 | 1,620.8 | 3.78× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,929.2 | 1,304.2 | 3.78× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,013.8 | 4,763.8 | 3.78× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,930.5 | 1,303.8 | 3.78× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,937.5 | 1,305.5 | 3.78× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,058.3 | 1,073.0 | 3.78× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,528.2 | 932.7 | 3.78× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,048.5 | 4,770.9 | 3.78× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,939.2 | 1,305.5 | 3.78× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,934.0 | 1,303.8 | 3.78× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,069.5 | 4,770.8 | 3.79× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,935.7 | 1,302.1 | 3.79× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 18,006.8 | 4,750.0 | 3.79× faster |
| Arguments: take wrap | 8 × 3, float64 | 710.1 | 187.3 | 3.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,583.5 | 1,208.2 | 3.79× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,020.8 | 4,750.0 | 3.79× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,020.9 | 4,750.0 | 3.79× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 18,048.6 | 4,757.0 | 3.79× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 572.3 | 150.8 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,565.8 | 674.7 | 3.80× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,563.6 | 674.0 | 3.80× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,083.3 | 4,750.0 | 3.81× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,046.1 | 274.8 | 3.81× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,762.5 | 987.5 | 3.81× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,762.5 | 987.5 | 3.81× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 550.6 | 144.5 | 3.81× faster |
| 3D vector addition | indexed row, tuple as right operand | 548.4 | 143.7 | 3.82× faster |
| 2D vector addition | indexed row, tuple as left operand | 517.6 | 135.6 | 3.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.1 | 709.0 | 3.82× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,044.0 | 1,580.6 | 3.82× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 543.9 | 142.1 | 3.83× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,880.8 | 1,796.7 | 3.83× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 125.0 | 3.84× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 125.0 | 3.84× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,290.9 | 3,458.5 | 3.84× faster |
| logical and | 1,024 elements | 1,033.0 | 268.8 | 3.84× faster |
| logical or | 1,024 elements | 1,033.5 | 268.8 | 3.85× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,312.4 | 3,458.0 | 3.85× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 18,889.8 | 4,906.7 | 3.85× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 514.1 | 133.5 | 3.85× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 557.8 | 144.8 | 3.85× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 18,941.5 | 4,907.3 | 3.86× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 804.2 | 208.3 | 3.86× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 520.3 | 134.7 | 3.86× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,765.4 | 4,337.9 | 3.86× faster |
| vecdot | 3 elements | 477.9 | 123.3 | 3.88× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 429.0 | 110.7 | 3.88× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 894.6 | 230.6 | 3.88× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 867.3 | 223.3 | 3.88× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 780.8 | 201.0 | 3.88× faster |
| Arguments: interp period | 512 elements | 9,381.3 | 2,412.5 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 749.9 | 3.89× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 906.9 | 233.1 | 3.89× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 428.1 | 110.0 | 3.89× faster |
| allclose | 1,024 elements | 10,635.3 | 2,732.2 | 3.89× faster |
| Arguments: full dtype | 8 × 3, int64 | 605.8 | 155.6 | 3.89× faster |
| Output reuse: fmin | 8 × 3, float64 | 357.3 | 91.8 | 3.89× faster |
| Output reuse: prod | 512 × 3, float64 | 3,709.3 | 951.5 | 3.90× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 429.0 | 110.0 | 3.90× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,803.2 | 718.3 | 3.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 672.5 | 172.2 | 3.91× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,858.3 | 729.2 | 3.92× faster |
| Contour: add row in-place | 31 × 3, float64 | 637.7 | 162.5 | 3.92× faster |
| Arguments: searchsorted right | 8 elements | 616.1 | 157.0 | 3.93× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 939.2 | 239.2 | 3.93× faster |
| Contour: assign row | 40 × 2, float64 | 181.7 | 46.3 | 3.93× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 428.4 | 109.1 | 3.93× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,476.6 | 375.7 | 3.93× faster |
| Arguments: argsort axis | 512 × 3, float64 | 38,139.5 | 9,700.0 | 3.93× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,008.3 | 256.2 | 3.93× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 878.5 | 223.1 | 3.94× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,738.3 | 694.3 | 3.94× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,301.9 | 583.2 | 3.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 526.3 | 133.3 | 3.95× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,786.9 | 1,972.5 | 3.95× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 2,969.0 | 750.8 | 3.95× faster |
| Output reuse: fmax | 8 × 3, float64 | 358.9 | 90.7 | 3.96× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 940.2 | 237.7 | 3.96× faster |
| 2D vector addition | indexed row, tuple as right operand | 527.0 | 133.2 | 3.96× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 428.4 | 108.1 | 3.96× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 428.4 | 108.1 | 3.96× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 537.1 | 135.3 | 3.97× faster |
| Array protocol: iter | 3 int64 elements | 415.4 | 104.6 | 3.97× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 9,089.3 | 2,285.7 | 3.98× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 9,279.8 | 2,331.3 | 3.98× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,067.8 | 770.3 | 3.98× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,333.3 | 334.6 | 3.99× faster |
| interp.unordered | 3 elements | 514.4 | 129.0 | 3.99× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,927.1 | 733.5 | 3.99× faster |
| 2D vector cross product | pre-existing rows | 292.4 | 73.2 | 3.99× faster |
| Arguments: full like dtype | 8 × 3, int64 | 735.3 | 184.2 | 3.99× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,926.2 | 732.6 | 3.99× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,927.9 | 732.6 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,166.5 | 792.1 | 4.00× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 499.9 | 125.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 499.9 | 125.0 | 4.00× faster |
| in-place floor divide | 3 elements | 499.9 | 125.0 | 4.00× faster |
| Output reuse: logical not | 512 × 3, float64 | 732.0 | 183.0 | 4.00× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 125.0 | 4.00× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 3,414.1 | 853.2 | 4.00× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 9,059.5 | 2,263.9 | 4.00× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,934.0 | 732.6 | 4.00× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 949,433.4 | 236,991.6 | 4.01× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 9,255.9 | 2,309.5 | 4.01× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 9,168.7 | 2,287.7 | 4.01× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 9,212.3 | 2,297.6 | 4.01× faster |
| Contour: add row in-place | 32 × 3, float64 | 643.3 | 160.4 | 4.01× faster |
| Output reuse: maximum | 8 × 3, float64 | 360.6 | 89.9 | 4.01× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,918.4 | 727.4 | 4.01× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 3,418.6 | 851.9 | 4.01× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 187,725.0 | 46,775.0 | 4.01× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,923.6 | 728.3 | 4.01× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,920.1 | 727.4 | 4.01× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,925.4 | 728.3 | 4.02× faster |
| Output reuse: minimum | 8 × 3, float64 | 360.9 | 89.8 | 4.02× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,910,916.6 | 475,008.2 | 4.02× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 658.9 | 163.6 | 4.03× faster |
| interp | 3 elements | 515.6 | 128.0 | 4.03× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 9,144.9 | 2,269.9 | 4.03× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,434.0 | 355.9 | 4.03× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 923.5 | 229.2 | 4.03× faster |
| Output reuse: copysign | 512 × 3, float64 | 930.5 | 230.6 | 4.03× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 188,283.4 | 46,633.2 | 4.04× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 9,150.8 | 2,265.9 | 4.04× faster |
| array equal | 3 elements | 796.0 | 197.1 | 4.04× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,196.2 | 5,479.8 | 4.05× faster |
| Output reuse: take | 8 × 3, float64 | 992.9 | 245.1 | 4.05× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 187,750.0 | 46,225.0 | 4.06× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 3,410.9 | 839.1 | 4.06× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,111.3 | 273.3 | 4.07× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,833.0 | 2,416.5 | 4.07× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,540.0 | 378.5 | 4.07× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,144.0 | 15,515.7 | 4.07× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,348,433.4 | 331,266.8 | 4.07× faster |
| Output reuse: copysign | 8 × 3, float64 | 350.7 | 86.1 | 4.07× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 926.3 | 227.5 | 4.07× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 694.5 | 170.6 | 4.07× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 188,716.8 | 46,333.4 | 4.07× faster |
| stack | 1,024 elements | 1,523.2 | 374.0 | 4.07× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,938.8 | 6,120.4 | 4.07× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 3,421.8 | 839.7 | 4.07× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,229.0 | 792.1 | 4.08× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,632.9 | 1,135.5 | 4.08× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 973.0 | 238.3 | 4.08× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,863.2 | 6,822.3 | 4.08× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 759.9 | 186.0 | 4.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 974.0 | 238.4 | 4.08× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,310.7 | 565.6 | 4.09× faster |
| diff | 3 elements | 1,124.2 | 275.0 | 4.09× faster |
| ptp | 1,024 elements | 1,546.4 | 378.0 | 4.09× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,660.3 | 1,138.3 | 4.09× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 697.1 | 170.3 | 4.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,269.0 | 553.7 | 4.10× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 46,626.4 | 11,363.0 | 4.10× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,512.1 | 368.0 | 4.11× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,120.0 | 272.3 | 4.11× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 450,041.6 | 109,266.6 | 4.12× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 3,985.1 | 967.0 | 4.12× faster |
| Output reuse: divide | 8 × 3, float64 | 350.5 | 85.0 | 4.12× faster |
| array equal | 1,024 elements | 1,253.9 | 303.5 | 4.13× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,513.9 | 366.3 | 4.13× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,286.1 | 553.1 | 4.13× faster |
| Output reuse: add | 8 × 3, float64 | 352.7 | 85.1 | 4.14× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,328.1 | 9,234.4 | 4.15× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,531.2 | 368.0 | 4.16× faster |
| Contour: add row in-place | 36 × 2, float64 | 635.4 | 152.7 | 4.16× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,650.4 | 874.4 | 4.17× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 11,104.2 | 2,659.7 | 4.18× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 6,495.2 | 1,555.4 | 4.18× faster |
| Contour: add row in-place | 47 × 2, float64 | 680.8 | 162.7 | 4.18× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,270.9 | 6,515.6 | 4.19× faster |
| Contour: add row in-place | 40 × 2, float64 | 650.4 | 155.0 | 4.20× faster |
| Arguments: ones like shape | 8 × 3, float64 | 782.1 | 186.3 | 4.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,164.1 | 515.0 | 4.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,165.9 | 515.3 | 4.20× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,541.6 | 9,156.2 | 4.21× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 27,145.9 | 6,447.9 | 4.21× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 461.3 | 109.5 | 4.21× faster |
| Output reuse: subtract | 8 × 3, float64 | 358.1 | 85.0 | 4.21× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,135.5 | 6,437.5 | 4.22× faster |
| cumsum | 1,024 elements | 4,397.5 | 1,043.2 | 4.22× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 27,093.7 | 6,427.1 | 4.22× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,090.2 | 258.1 | 4.22× faster |
| argsort | 3 elements, non-monotonic | 707.4 | 167.4 | 4.23× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,588.5 | 9,130.2 | 4.23× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 11,104.2 | 2,625.0 | 4.23× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,390.0 | 1,746.5 | 4.23× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,623.1 | 1,092.4 | 4.23× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,087.5 | 256.9 | 4.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,358.9 | 320.8 | 4.24× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,656.2 | 9,125.0 | 4.24× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 405.4 | 95.6 | 4.24× faster |
| column stack | 3 elements | 1,074.1 | 253.3 | 4.24× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,116.7 | 263.3 | 4.24× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 435.4 | 102.7 | 4.24× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,015.0 | 239.3 | 4.24× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,587.5 | 1,316.7 | 4.24× faster |
| Contour: add row in-place | 48 × 2, float64 | 683.5 | 161.0 | 4.24× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,734.3 | 408.5 | 4.25× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 170,300.0 | 40,108.4 | 4.25× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 169,241.8 | 39,825.0 | 4.25× faster |
| 3D vector addition | existing row, tuple as left operand | 476.2 | 112.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 664.6 | 156.2 | 4.25× faster |
| Output reuse: multiply | 8 × 3, float64 | 360.8 | 84.8 | 4.26× faster |
| Output reuse: not equal | 512 × 3, float64 | 904.1 | 212.2 | 4.26× faster |
| ones like | 1,024 elements | 874.2 | 204.8 | 4.27× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,659.2 | 1,090.4 | 4.27× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 425,291.6 | 99,383.4 | 4.28× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 2,499.9 | 583.9 | 4.28× faster |
| argwhere | 1,024 elements | 3,699.4 | 863.6 | 4.28× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,964.6 | 40,145.8 | 4.28× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 668.6 | 156.1 | 4.28× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 6,151.6 | 1,435.5 | 4.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 437.5 | 4.29× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 408.1 | 95.2 | 4.29× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,126.5 | 262.5 | 4.29× faster |
| Arguments: full like shape | 8 × 3, float64 | 784.1 | 182.7 | 4.29× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,356.9 | 1,476.5 | 4.31× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 461.9 | 107.3 | 4.31× faster |
| interp.unordered | 1,024 elements | 51,897.7 | 12,014.1 | 4.32× faster |
| 3D vector subtraction | existing row, tuple as right operand | 469.4 | 108.6 | 4.32× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 609.9 | 140.9 | 4.33× faster |
| 2D vector subtraction | existing row, tuple as left operand | 447.5 | 103.4 | 4.33× faster |
| 3D vector subtraction | existing row, tuple as left operand | 472.6 | 109.2 | 4.33× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,578.2 | 595.0 | 4.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 500.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 618.8 | 142.7 | 4.34× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,641.6 | 608.3 | 4.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 612.8 | 141.0 | 4.35× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,348.4 | 309.8 | 4.35× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 277,091.8 | 63,658.4 | 4.35× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,104.1 | 483.3 | 4.35× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,205.5 | 506.4 | 4.36× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 830,916.8 | 190,741.6 | 4.36× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 743.5 | 170.6 | 4.36× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 829,400.0 | 190,241.6 | 4.36× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,811.9 | 2,250.1 | 4.36× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,271.4 | 291.5 | 4.36× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 6,774.8 | 1,549.8 | 4.37× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 620.4 | 141.9 | 4.37× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,131.3 | 487.5 | 4.37× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 747.3 | 170.8 | 4.37× faster |
| full | 3 elements | 492.2 | 112.5 | 4.37× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 437.6 | 100.0 | 4.38× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,064,433.4 | 243,141.6 | 4.38× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,570.2 | 586.3 | 4.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 622.4 | 141.9 | 4.39× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 269,658.4 | 61,483.4 | 4.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,461.5 | 789.1 | 4.39× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,366.5 | 311.1 | 4.39× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,023.0 | 4,554.2 | 4.40× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.8 | 493.8 | 4.40× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 475.7 | 108.2 | 4.40× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 270,450.0 | 61,425.0 | 4.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,464.9 | 786.9 | 4.40× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 614.3 | 139.5 | 4.40× faster |
| indices | 32 × 32 | 2,079.9 | 472.2 | 4.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 605.1 | 137.4 | 4.41× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,063,258.4 | 241,158.2 | 4.41× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 614.6 | 139.3 | 4.41× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,020.5 | 458.0 | 4.41× faster |
| 2D vector subtraction | existing row, tuple as right operand | 444.2 | 100.6 | 4.42× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,637.5 | 370.8 | 4.42× faster |
| 2D vector addition | existing row, tuple as left operand | 452.2 | 102.3 | 4.42× faster |
| array equiv | 1,024 elements | 1,388.7 | 314.3 | 4.42× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 452.2 | 102.3 | 4.42× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 560,380.1 | 126,526.6 | 4.43× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 471.9 | 106.5 | 4.43× faster |
| 3D vector addition | existing row, tuple as right operand | 473.1 | 106.6 | 4.44× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 878,125.0 | 197,783.4 | 4.44× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,690,141.6 | 380,616.8 | 4.44× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 618.8 | 139.3 | 4.44× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,696,366.8 | 381,833.4 | 4.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,440.7 | 774.2 | 4.44× faster |
| Contour: multiply row | 31 × 3, float64 | 696.7 | 156.7 | 4.45× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,150,758.4 | 482,608.4 | 4.46× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,160,533.4 | 484,750.0 | 4.46× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,041.5 | 458.0 | 4.46× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,585.0 | 355.4 | 4.46× faster |
| identity | 2 × 2 | 919.9 | 206.3 | 4.46× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 32,950.0 | 7,387.7 | 4.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,460.3 | 774.4 | 4.47× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 3,813.5 | 853.3 | 4.47× faster |
| Contour: multiply row | 32 × 3, float64 | 705.4 | 157.7 | 4.47× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,183.3 | 487.5 | 4.48× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 3,821.9 | 852.5 | 4.48× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,075.4 | 8,040.2 | 4.49× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 650.1 | 144.9 | 4.49× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,110.6 | 8,043.5 | 4.49× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 284,368.5 | 63,334.4 | 4.49× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 663.7 | 147.6 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 417.0 | 4.50× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 448.2 | 99.6 | 4.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,122.1 | 471.7 | 4.50× faster |
| Arguments: ones dtype | 8 × 3, int64 | 607.0 | 134.8 | 4.50× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 285,112.0 | 63,309.6 | 4.50× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 3,246.5 | 720.5 | 4.51× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 416.0 | 4.51× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,118.2 | 469.7 | 4.51× faster |
| 2D vector addition | existing row, tuple as right operand | 449.4 | 99.6 | 4.51× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 665.4 | 147.5 | 4.51× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,041.9 | 6,432.9 | 4.51× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,034.8 | 6,427.3 | 4.52× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 750.2 | 166.0 | 4.52× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,124.3 | 470.1 | 4.52× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,078.2 | 1,123.5 | 4.52× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,073.8 | 1,122.1 | 4.52× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 13,339.5 | 2,948.5 | 4.52× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,270.6 | 499.9 | 4.54× faster |
| array equiv | 3 elements | 933.3 | 205.1 | 4.55× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,883.3 | 1,731.9 | 4.55× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 287,364.8 | 63,107.5 | 4.55× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 287,625.9 | 62,988.0 | 4.57× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,550.4 | 558.5 | 4.57× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,368,183.4 | 299,508.2 | 4.57× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,370,766.8 | 299,783.2 | 4.57× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,810.4 | 395.8 | 4.57× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 54,014.0 | 11,805.4 | 4.58× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 54,083.3 | 11,805.6 | 4.58× faster |
| Output reuse: greater | 512 × 3, float64 | 904.4 | 197.3 | 4.58× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,105.9 | 241.3 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 613.0 | 133.6 | 4.59× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,070.2 | 1,105.3 | 4.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,104.6 | 458.6 | 4.59× faster |
| Output reuse: greater equal | 512 × 3, float64 | 904.2 | 197.0 | 4.59× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 54,000.0 | 11,764.0 | 4.59× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 54,027.7 | 11,764.0 | 4.59× faster |
| Output reuse: less | 512 × 3, float64 | 902.9 | 196.6 | 4.59× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 54,138.7 | 11,763.7 | 4.60× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 53,999.9 | 11,722.3 | 4.61× faster |
| Output reuse: less equal | 512 × 3, float64 | 909.0 | 197.1 | 4.61× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,542.4 | 551.2 | 4.61× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 54,264.0 | 11,764.0 | 4.61× faster |
| full like | 3 elements | 596.5 | 129.0 | 4.63× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 18,969.4 | 4,098.5 | 4.63× faster |
| Output reuse: equal | 512 × 3, float64 | 909.5 | 196.5 | 4.63× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 18,979.2 | 4,097.7 | 4.63× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,065.8 | 1,092.8 | 4.64× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 770.4 | 166.0 | 4.64× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,874.4 | 1,695.0 | 4.65× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,571.4 | 767.9 | 4.65× faster |
| Contour: multiply row | 36 × 2, float64 | 691.2 | 147.9 | 4.67× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,210.4 | 258.3 | 4.69× faster |
| Output reuse: greater | 8 × 3, float64 | 364.4 | 77.5 | 4.70× faster |
| Output reuse: greater equal | 8 × 3, float64 | 364.7 | 77.4 | 4.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 716.3 | 152.0 | 4.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,520.6 | 959.0 | 4.71× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,533.1 | 3,294.8 | 4.71× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 330,765.9 | 70,155.9 | 4.71× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,543.7 | 3,295.6 | 4.72× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 17,750.6 | 3,763.1 | 4.72× faster |
| Output reuse: not equal | 8 × 3, float64 | 364.7 | 77.3 | 4.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,541.9 | 959.0 | 4.74× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 790.9 | 166.9 | 4.74× faster |
| vector norm: ord=1, axis=0 | 8 elements | 929.2 | 195.9 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 720.4 | 151.7 | 4.75× faster |
| Contour: multiply row | 40 × 2, float64 | 709.6 | 149.4 | 4.75× faster |
| Output reuse: less | 8 × 3, float64 | 363.8 | 76.6 | 4.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 1,104.4 | 4.75× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,789.2 | 376.2 | 4.76× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,799.6 | 378.3 | 4.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,746.7 | 576.8 | 4.76× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,091.7 | 229.2 | 4.76× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 790.9 | 166.0 | 4.76× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 790.9 | 166.0 | 4.76× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 791.2 | 166.0 | 4.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,745.0 | 575.8 | 4.77× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 556.3 | 116.7 | 4.77× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.6 | 166.0 | 4.77× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,187.6 | 458.6 | 4.77× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.0 | 4.77× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,455.4 | 304.8 | 4.77× faster |
| Output reuse: left shift | 8 × 3, int64 | 417.8 | 87.5 | 4.77× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,228.1 | 3,392.9 | 4.78× faster |
| in-place right shift | 3 elements | 499.9 | 104.4 | 4.79× faster |
| vstack | 3 elements | 1,158.0 | 241.9 | 4.79× faster |
| in-place add | 3 elements | 500.0 | 104.4 | 4.79× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,000.0 | 417.0 | 4.80× faster |
| around | 3 elements | 627.3 | 130.6 | 4.80× faster |
| Contour: multiply row | 47 × 2, float64 | 739.4 | 154.0 | 4.80× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,156.2 | 1,072.9 | 4.81× faster |
| Output reuse: less equal | 8 × 3, float64 | 368.5 | 76.7 | 4.81× faster |
| Output reuse: equal | 8 × 3, float64 | 368.6 | 76.7 | 4.81× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 415.8 | 4.81× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,207.9 | 459.0 | 4.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,209.0 | 667.1 | 4.81× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,790.8 | 372.1 | 4.81× faster |
| Contour: multiply row | 48 × 2, float64 | 743.5 | 154.4 | 4.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,756.3 | 364.6 | 4.82× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 52,999.9 | 10,999.9 | 4.82× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,792.1 | 371.7 | 4.82× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 38,759.6 | 8,033.5 | 4.82× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 417.7 | 86.5 | 4.83× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 52,791.7 | 10,916.7 | 4.84× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 418.8 | 86.5 | 4.84× faster |
| Output reuse: right shift | 8 × 3, int64 | 417.0 | 86.0 | 4.85× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 6,155.4 | 1,268.9 | 4.85× faster |
| Output reuse: argmax | 8 × 3, float64 | 570.0 | 117.4 | 4.86× faster |
| Arguments: fromiter count | 512 Python integers | 6,089.5 | 1,252.0 | 4.86× faster |
| Output reuse: argmin | 8 × 3, float64 | 572.0 | 117.6 | 4.86× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 3,243.0 | 666.7 | 4.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.1 | 666.8 | 4.87× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 1,966.5 | 403.3 | 4.88× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 686.0 | 140.6 | 4.88× faster |
| moveaxis | 16 × 64 | 1,544.5 | 316.6 | 4.88× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,469.6 | 2,554.5 | 4.88× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 421.6 | 86.4 | 4.88× faster |
| Array protocol: iter | 1,024 int64 elements | 19,464.6 | 3,984.1 | 4.89× faster |
| zeros like | 1,024 elements | 781.3 | 159.9 | 4.89× faster |
| moveaxis | 1 × 3 | 1,574.8 | 322.0 | 4.89× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,998.0 | 408.3 | 4.89× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,041.5 | 417.0 | 4.90× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 417.0 | 4.90× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,609.8 | 1,757.5 | 4.90× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 91,944.4 | 18,763.7 | 4.90× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.8 | 208.3 | 4.90× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,424.6 | 289.8 | 4.92× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,236.7 | 3,913.1 | 4.92× faster |
| Output reuse: round | 8 × 3, float64 | 568.0 | 115.4 | 4.92× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 91,944.4 | 18,653.0 | 4.93× faster |
| meshgrid | two 32-element vectors | 6,433.9 | 1,303.6 | 4.94× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,617.4 | 1,742.4 | 4.95× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 47,263.6 | 9,555.7 | 4.95× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 47,277.7 | 9,555.4 | 4.95× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,272.9 | 661.5 | 4.95× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 46,194.7 | 9,333.3 | 4.95× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 46,138.7 | 9,319.4 | 4.95× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 92,041.7 | 18,583.4 | 4.95× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,054.1 | 414.6 | 4.95× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,266.3 | 659.2 | 4.96× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 58,375.0 | 11,778.0 | 4.96× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 46,194.4 | 9,319.4 | 4.96× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 46,194.6 | 9,319.3 | 4.96× faster |
| repeat | 3 elements | 574.5 | 115.8 | 4.96× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 47,347.4 | 9,541.7 | 4.96× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 91,958.3 | 18,527.7 | 4.96× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 91,902.7 | 18,514.0 | 4.96× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 46,125.0 | 9,291.7 | 4.96× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 47,305.7 | 9,527.7 | 4.97× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 46,153.0 | 9,291.7 | 4.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,625.0 | 2,541.1 | 4.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,625.0 | 2,541.0 | 4.97× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 47,333.4 | 9,514.0 | 4.98× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 47,291.6 | 9,500.0 | 4.98× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 46,125.0 | 9,263.9 | 4.98× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 47,305.4 | 9,500.0 | 4.98× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 91,930.7 | 18,458.3 | 4.98× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 46,208.3 | 9,277.7 | 4.98× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 47,319.6 | 9,500.0 | 4.98× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,698.8 | 742.3 | 4.98× faster |
| fromiter | 1,024 elements | 11,792.5 | 2,365.9 | 4.98× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 91,986.0 | 18,444.3 | 4.99× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,701.6 | 741.9 | 4.99× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 752,527.7 | 150,597.3 | 5.00× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 203,750.0 | 40,758.4 | 5.00× faster |
| zeros like: dtype=float | 512 elements | 812.5 | 162.5 | 5.00× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,509.2 | 301.7 | 5.00× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 91,944.7 | 18,375.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 458.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,292.0 | 458.0 | 5.00× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 756,166.6 | 150,833.3 | 5.01× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,352,950.0 | 269,716.8 | 5.02× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,239.5 | 5,419.0 | 5.03× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,354,275.0 | 269,208.2 | 5.03× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 750,069.4 | 149,097.0 | 5.03× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 373,180.7 | 74,166.6 | 5.03× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,058.3 | 5,766.6 | 5.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,624.9 | 916.9 | 5.04× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,522.9 | 301.7 | 5.05× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 759,708.3 | 150,458.3 | 5.05× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 754,930.3 | 149,375.0 | 5.05× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 758,861.3 | 149,972.3 | 5.06× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 204,241.8 | 40,325.0 | 5.06× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 367,514.0 | 72,541.6 | 5.07× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 757,639.0 | 149,472.3 | 5.07× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,731,358.2 | 538,850.0 | 5.07× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 372,833.3 | 73,500.0 | 5.07× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 184,403.0 | 36,347.3 | 5.07× faster |
| round | 3 elements | 575.8 | 113.5 | 5.07× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 372,652.7 | 73,402.7 | 5.08× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 204,858.4 | 40,341.8 | 5.08× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,308.9 | 257.7 | 5.08× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,532.1 | 301.7 | 5.08× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 373,055.7 | 73,444.3 | 5.08× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 409,972.0 | 80,704.6 | 5.08× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,530.8 | 301.3 | 5.08× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,735,566.6 | 538,266.6 | 5.08× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 373,278.0 | 73,403.0 | 5.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,878.1 | 565.9 | 5.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 458.4 | 5.09× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,433.5 | 281.4 | 5.09× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,058.3 | 207.7 | 5.10× faster |
| Output reuse: sum | 512 × 3, float64 | 4,079.0 | 800.2 | 5.10× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 372,500.0 | 73,055.3 | 5.10× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 760,250.0 | 148,958.4 | 5.10× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,827.0 | 553.4 | 5.11× faster |
| ptp | 3 elements | 1,380.6 | 270.2 | 5.11× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,423.1 | 1,256.9 | 5.11× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,116.0 | 1,783.8 | 5.11× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 186,680.7 | 36,514.1 | 5.11× faster |
| Contour: bound column add | 40 × 2, float64 | 339.8 | 66.5 | 5.11× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 2,541.1 | 5.12× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,041.7 | 6,262.5 | 5.12× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,493.7 | 487.3 | 5.12× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,500.0 | 292.9 | 5.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,841.5 | 554.7 | 5.12× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,445.0 | 477.2 | 5.12× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 187,236.0 | 36,541.7 | 5.12× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 187,180.7 | 36,527.6 | 5.12× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 203,500.0 | 39,691.6 | 5.13× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,751.7 | 3,072.1 | 5.13× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,666.6 | 325.0 | 5.13× faster |
| tile | 1,024 elements | 1,849.6 | 360.4 | 5.13× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 186,750.0 | 36,388.6 | 5.13× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,041.5 | 2,541.1 | 5.13× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 187,708.4 | 36,555.7 | 5.13× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 186,791.6 | 36,375.1 | 5.14× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 372,472.3 | 72,513.6 | 5.14× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 186,708.3 | 36,347.3 | 5.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,709.0 | 916.4 | 5.14× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,680.8 | 715.9 | 5.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,445.6 | 475.6 | 5.14× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,797.9 | 348.8 | 5.16× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,680.9 | 713.8 | 5.16× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 8,996.0 | 1,744.1 | 5.16× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 8,986.1 | 1,742.0 | 5.16× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,492.5 | 483.1 | 5.16× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 250.1 | 5.17× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,501.7 | 290.4 | 5.17× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 8,982.1 | 1,736.1 | 5.17× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,209.2 | 813.3 | 5.18× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,500.8 | 290.0 | 5.18× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 8,988.1 | 1,736.1 | 5.18× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,634.6 | 315.4 | 5.18× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,760.4 | 1,304.2 | 5.18× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,220.0 | 814.0 | 5.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.1 | 458.0 | 5.19× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,020.8 | 389.5 | 5.19× faster |
| Array method: any | 3 elements | 730.8 | 140.8 | 5.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 417.0 | 5.20× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,797.5 | 345.8 | 5.20× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,668.7 | 320.8 | 5.20× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 11,024.1 | 2,117.6 | 5.21× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,883.3 | 937.5 | 5.21× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,511.7 | 290.0 | 5.21× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 45,836.7 | 8,784.6 | 5.22× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 45,876.7 | 8,782.3 | 5.22× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,241.6 | 237.5 | 5.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,418.7 | 4,479.1 | 5.23× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,786.7 | 341.3 | 5.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.1 | 437.5 | 5.24× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,731.7 | 330.6 | 5.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,895.5 | 1,125.0 | 5.24× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,435.4 | 4,470.9 | 5.24× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 109,513.7 | 20,833.4 | 5.26× faster |
| integer divide | 1,024 elements, int64 | 1,549.4 | 294.7 | 5.26× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 109,139.0 | 20,750.0 | 5.26× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 109,569.3 | 20,819.7 | 5.26× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 109,444.7 | 20,764.0 | 5.27× faster |
| integer true divide | 1,024 elements, int64 | 1,553.5 | 294.7 | 5.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.9 | 292.2 | 5.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 458.0 | 5.28× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 195,726.7 | 37,084.6 | 5.28× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 13,131.3 | 2,487.5 | 5.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,166.1 | 1,166.0 | 5.29× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 387.5 | 5.29× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,445.8 | 1,029.2 | 5.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,207.9 | 417.0 | 5.29× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,651.9 | 689.2 | 5.30× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 40,845.4 | 7,704.2 | 5.30× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,439.3 | 271.5 | 5.30× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,116.2 | 964.9 | 5.30× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,102.4 | 961.3 | 5.31× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,651.5 | 687.6 | 5.31× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,131.6 | 964.2 | 5.32× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,136.1 | 776.8 | 5.32× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,665.4 | 687.8 | 5.33× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,267.1 | 800.4 | 5.33× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,113.3 | 959.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 249.9 | 5.33× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,778.7 | 333.3 | 5.34× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,649.5 | 683.6 | 5.34× faster |
| zeros like: dtype=int | 512 elements | 845.8 | 158.4 | 5.34× faster |
| Array method: all | 1,024 elements | 1,056.7 | 197.9 | 5.34× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 23,939.6 | 4,475.0 | 5.35× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,485.4 | 1,025.0 | 5.35× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,952.1 | 4,475.0 | 5.35× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 111,541.6 | 20,819.6 | 5.36× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,270.6 | 1,170.4 | 5.36× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 111,652.6 | 20,833.4 | 5.36× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 6,695.2 | 1,247.5 | 5.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,458.0 | 458.0 | 5.37× faster |
| inner | 3 elements | 478.4 | 89.0 | 5.38× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,956.6 | 363.7 | 5.38× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 111,805.4 | 20,763.7 | 5.38× faster |
| Arguments: index range | 8 × 3, float64 | 1,240.2 | 230.2 | 5.39× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 111,708.3 | 20,722.3 | 5.39× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,466.7 | 1,012.5 | 5.40× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 200,172.2 | 37,033.0 | 5.41× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,001.1 | 555.2 | 5.41× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,095.8 | 942.2 | 5.41× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,682.3 | 680.4 | 5.41× faster |
| Output reuse: nanmin | 512 × 3, float64 | 6,989.8 | 1,291.0 | 5.41× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,684.4 | 680.4 | 5.41× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,083.3 | 200.0 | 5.42× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 292.2 | 5.42× faster |
| Output reuse: nanmax | 512 × 3, float64 | 6,992.4 | 1,290.5 | 5.42× faster |
| random.randint | 1,024 elements | 8,468.0 | 1,562.4 | 5.42× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,561.0 | 287.9 | 5.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.5 | 292.0 | 5.42× faster |
| 3D vector dot product | pre-existing rows | 356.2 | 65.7 | 5.42× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,076.8 | 935.7 | 5.43× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,494.1 | 459.5 | 5.43× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,084.1 | 936.4 | 5.43× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 24,143.1 | 4,436.5 | 5.44× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 24,143.3 | 4,436.0 | 5.44× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,113.3 | 939.3 | 5.44× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,492.2 | 457.5 | 5.45× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,616.7 | 661.5 | 5.47× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 1,994.9 | 364.8 | 5.47× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 47,416.7 | 8,666.7 | 5.47× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 3,430.1 | 626.9 | 5.47× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 273,172.6 | 49,868.3 | 5.48× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 273,160.7 | 49,812.9 | 5.48× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 352,555.3 | 64,250.0 | 5.49× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 272,912.1 | 49,660.7 | 5.50× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 273,005.3 | 49,647.4 | 5.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,187.6 | 1,125.0 | 5.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.1 | 249.8 | 5.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,606.3 | 4,466.7 | 5.51× faster |
| zeros like: dtype=int | 8 elements | 700.0 | 127.1 | 5.51× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 916.5 | 166.0 | 5.52× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 24,743.8 | 4,479.2 | 5.52× faster |
| searchsorted | 3 elements | 582.9 | 105.3 | 5.54× faster |
| 2D vector dot product | pre-existing rows | 355.5 | 63.9 | 5.56× faster |
| dot | 3 elements | 358.1 | 64.4 | 5.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,504.5 | 629.5 | 5.57× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 352,475.0 | 63,308.4 | 5.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,968.7 | 4,475.0 | 5.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,792.1 | 499.9 | 5.59× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,439.5 | 972.2 | 5.60× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,528.8 | 630.1 | 5.60× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,298.5 | 13,087.0 | 5.60× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,106.3 | 4,479.1 | 5.61× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 176,236.0 | 31,402.7 | 5.61× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,678.0 | 655.0 | 5.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 793.6 | 141.3 | 5.62× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,666.4 | 652.4 | 5.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,349.7 | 773.2 | 5.63× faster |
| zeros like: dtype=bool | 8 elements | 704.1 | 125.0 | 5.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,458.5 | 791.2 | 5.64× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 176,208.3 | 31,263.7 | 5.64× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,142.7 | 202.5 | 5.64× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,611.2 | 637.9 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 250.1 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 249.8 | 5.67× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,419.9 | 602.6 | 5.68× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,581.4 | 630.9 | 5.68× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 25,472.3 | 4,486.0 | 5.68× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 37,354.1 | 6,573.0 | 5.68× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 47,472.4 | 8,347.1 | 5.69× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 352,263.7 | 61,902.6 | 5.69× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 25,486.3 | 4,472.1 | 5.70× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 819.8 | 143.7 | 5.70× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,614.8 | 633.3 | 5.71× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,854.5 | 500.1 | 5.71× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 88,513.7 | 15,500.0 | 5.71× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 343,191.6 | 60,083.4 | 5.71× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 41,986.0 | 7,347.4 | 5.71× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 88,541.7 | 15,486.3 | 5.72× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 550.7 | 96.2 | 5.72× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 343,150.0 | 59,950.0 | 5.72× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 821.8 | 143.6 | 5.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,180.5 | 554.7 | 5.73× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,311.0 | 228.5 | 5.74× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 37,364.6 | 6,505.3 | 5.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 500.0 | 5.75× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,043.0 | 529.2 | 5.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,437.5 | 249.8 | 5.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 249.8 | 5.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 834.6 | 144.9 | 5.76× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 7,321.0 | 1,270.6 | 5.76× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,210.4 | 904.1 | 5.76× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 850.7 | 147.5 | 5.77× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,875.4 | 844.9 | 5.77× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,394.6 | 241.7 | 5.77× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 6,513.2 | 1,127.9 | 5.77× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 268,662.6 | 46,412.5 | 5.79× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,401.7 | 242.1 | 5.79× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 22,763.7 | 3,930.3 | 5.79× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,875.0 | 841.7 | 5.79× faster |
| zeros like: dtype=float | 8 elements | 700.0 | 120.8 | 5.79× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,687.7 | 809.0 | 5.79× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,502.6 | 603.8 | 5.80× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 7,326.3 | 1,261.0 | 5.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,603.9 | 791.6 | 5.82× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 269,387.4 | 46,288.1 | 5.82× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,521.8 | 605.1 | 5.82× faster |
| zeros like: dtype=bool | 512 elements | 752.0 | 129.2 | 5.82× faster |
| hstack | 3 elements | 803.5 | 138.0 | 5.82× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,649.6 | 626.8 | 5.82× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,504.2 | 258.3 | 5.82× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,645.0 | 625.7 | 5.83× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,645.7 | 625.8 | 5.83× faster |
| Array method: mean | 1,024 elements | 1,437.2 | 246.6 | 5.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 500.1 | 5.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 250.1 | 5.83× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,394.2 | 924.7 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.1 | 249.9 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.9 | 250.1 | 5.83× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 273,293.0 | 46,829.5 | 5.84× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 249.8 | 5.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 22,796.9 | 3,906.2 | 5.84× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 755.1 | 129.4 | 5.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 267,293.3 | 45,787.1 | 5.84× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.9 | 249.8 | 5.84× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.1 | 249.8 | 5.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 22,755.3 | 3,895.8 | 5.84× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 267,064.4 | 45,710.7 | 5.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 22,765.6 | 3,890.6 | 5.85× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,638.1 | 621.6 | 5.85× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 350,808.4 | 59,925.0 | 5.85× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,607.8 | 46,279.5 | 5.87× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,036.2 | 858.1 | 5.87× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 22,776.0 | 3,880.2 | 5.87× faster |
| Output reuse: amax | 512 × 3, float64 | 6,479.9 | 1,103.5 | 5.87× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 172,934.7 | 29,445.6 | 5.87× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 353,291.8 | 60,100.0 | 5.88× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,160.6 | 46,115.7 | 5.88× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,662.9 | 622.7 | 5.88× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,392.9 | 236.7 | 5.89× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,272.8 | 46,074.6 | 5.89× faster |
| integer true divide | 3 elements, int64 | 518.0 | 88.0 | 5.89× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 6,494.9 | 1,103.1 | 5.89× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,325.7 | 904.5 | 5.89× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 7,362.5 | 1,250.0 | 5.89× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 21,361.0 | 3,625.0 | 5.89× faster |
| Output reuse: amin | 512 × 3, float64 | 6,479.8 | 1,099.6 | 5.89× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 21,375.0 | 3,625.0 | 5.90× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,672.9 | 622.7 | 5.90× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 272,944.0 | 46,272.3 | 5.90× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,337.1 | 904.8 | 5.90× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 7,391.7 | 1,252.1 | 5.90× faster |
| Output reuse: mean | 512 × 3, float64 | 5,123.0 | 866.5 | 5.91× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,886.7 | 657.3 | 5.91× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,402.1 | 237.1 | 5.91× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,450.0 | 245.1 | 5.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 250.1 | 5.92× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,774.6 | 806.9 | 5.92× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 873.7 | 147.5 | 5.92× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,882.4 | 654.7 | 5.93× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 300,733.4 | 50,691.8 | 5.93× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 41,958.3 | 7,069.4 | 5.94× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,104.3 | 45,656.5 | 5.94× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,915.4 | 45,604.8 | 5.94× faster |
| integer divide | 3 elements, int64 | 523.3 | 88.0 | 5.94× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,186.1 | 45,614.1 | 5.95× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,428.0 | 36,567.2 | 5.95× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,808.2 | 36,625.3 | 5.95× faster |
| in-place subtract | 3 elements | 499.9 | 84.1 | 5.95× faster |
| in-place multiply | 3 elements | 499.9 | 84.1 | 5.95× faster |
| in-place bitwise and | 3 elements | 499.9 | 84.1 | 5.95× faster |
| in-place bitwise or | 3 elements | 499.9 | 84.1 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.1 | 5.95× faster |
| in-place left shift | 3 elements | 500.1 | 84.1 | 5.95× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 29,650.0 | 4,981.3 | 5.95× faster |
| ones | 3 elements | 529.7 | 88.9 | 5.96× faster |
| unique: return index | 8 elements | 2,608.4 | 437.5 | 5.96× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,544.2 | 43,689.1 | 5.96× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,455.0 | 244.0 | 5.96× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,561.7 | 43,680.1 | 5.97× faster |
| take | 3 elements | 613.9 | 102.8 | 5.97× faster |
| Arguments: flip axis | 512 × 3, float64 | 895.8 | 150.0 | 5.97× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,437.2 | 43,780.0 | 5.97× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,674.0 | 36,438.6 | 5.97× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,585.3 | 43,782.9 | 5.97× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,250.1 | 209.1 | 5.98× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.1 | 209.1 | 5.98× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 300,691.6 | 50,291.6 | 5.98× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 302,008.4 | 50,508.4 | 5.98× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 22,763.6 | 3,805.7 | 5.98× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 66,902.6 | 11,166.7 | 5.99× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 302,175.0 | 50,425.0 | 5.99× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.1 | 208.5 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,499.9 | 250.1 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,500.1 | 250.1 | 6.00× faster |
| fabs | 1,024 elements | 1,267.4 | 211.3 | 6.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,499.9 | 249.9 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.1 | 249.9 | 6.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,499.9 | 249.8 | 6.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.1 | 249.8 | 6.00× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,691.1 | 781.1 | 6.01× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.1 | 208.2 | 6.01× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,420.2 | 36,137.7 | 6.02× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 66,944.3 | 11,125.0 | 6.02× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,908.3 | 978.8 | 6.04× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,718.5 | 781.3 | 6.04× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 7,605.4 | 1,259.0 | 6.04× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,537.5 | 254.2 | 6.05× faster |
| sum | 1,024 elements | 1,028.8 | 169.9 | 6.05× faster |
| linspace: dtype=int64 | 512 samples | 3,745.9 | 616.7 | 6.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,600.1 | 756.1 | 6.08× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 7,675.8 | 1,260.0 | 6.09× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 22,763.6 | 3,736.0 | 6.09× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 22,764.0 | 3,736.0 | 6.09× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 66,944.3 | 10,986.0 | 6.09× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,125.3 | 184.6 | 6.10× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 66,930.7 | 10,972.0 | 6.10× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,708.5 | 2,082.9 | 6.10× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 576,483.2 | 94,475.0 | 6.10× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,580.4 | 586.7 | 6.10× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,270.4 | 208.2 | 6.10× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 686,874.1 | 112,536.5 | 6.10× faster |
| meshgrid | two 3-element vectors | 5,835.5 | 954.0 | 6.12× faster |
| Arguments: flip axis | 8 × 3, float64 | 901.1 | 147.0 | 6.13× faster |
| Arguments: sort axis | 512 × 3, float64 | 53,031.2 | 8,645.9 | 6.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,791.4 | 292.0 | 6.14× faster |
| broadcast shapes | 3 elements | 756.9 | 123.3 | 6.14× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,645.1 | 756.1 | 6.14× faster |
| degrees | 1,024 elements | 1,245.2 | 202.7 | 6.14× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,685.4 | 762.5 | 6.14× faster |
| broadcast shapes | 1,024 elements | 755.5 | 122.9 | 6.15× faster |
| unique: return counts | 512 elements | 7,354.1 | 1,195.9 | 6.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,108.6 | 505.0 | 6.16× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,648.6 | 755.0 | 6.16× faster |
| radians | 1,024 elements | 1,243.8 | 202.0 | 6.16× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,652.8 | 755.5 | 6.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 250.1 | 6.17× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 352,305.3 | 57,111.0 | 6.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,126.1 | 506.7 | 6.17× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,600.0 | 745.4 | 6.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,291.0 | 209.1 | 6.17× faster |
| Output reuse: std | 512 × 3, float64 | 13,162.4 | 2,131.5 | 6.18× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 229.5 | 6.18× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 229.5 | 6.18× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,291.5 | 209.1 | 6.18× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 229.3 | 6.18× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,786.9 | 34,401.8 | 6.19× faster |
| Output reuse: stack | 8 × 3, float64 | 1,456.8 | 235.1 | 6.20× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,312.2 | 856.1 | 6.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,291.0 | 208.0 | 6.21× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,319.2 | 856.5 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 207.9 | 6.21× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,324.9 | 856.7 | 6.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,097.3 | 497.7 | 6.22× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 3,964.3 | 636.9 | 6.22× faster |
| deg2rad | 1,024 elements | 1,244.8 | 199.9 | 6.23× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,729.0 | 2,041.9 | 6.23× faster |
| rad2deg | 1,024 elements | 1,244.6 | 199.6 | 6.23× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 88,514.0 | 14,194.4 | 6.24× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,900.9 | 34,140.7 | 6.24× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,354.9 | 858.3 | 6.24× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,368.5 | 1,180.8 | 6.24× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 176,277.6 | 28,236.4 | 6.24× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 88,514.1 | 14,166.7 | 6.25× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,206.5 | 33,951.1 | 6.25× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,614.6 | 258.3 | 6.25× faster |
| isneginf | 1,024 elements | 1,144.1 | 182.9 | 6.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,041.5 | 2,083.1 | 6.26× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 229.5 | 6.26× faster |
| integer operator.matmul | 3 elements, int64 | 487.2 | 77.8 | 6.27× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,085.3 | 491.6 | 6.28× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,637.8 | 260.9 | 6.28× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,647.9 | 262.5 | 6.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.1 | 292.0 | 6.28× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,297.5 | 33,768.7 | 6.29× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,094.4 | 809.8 | 6.29× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 25,472.3 | 4,027.7 | 6.32× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.9 | 250.1 | 6.33× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,845.9 | 34,374.6 | 6.34× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,868.3 | 924.4 | 6.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,979.6 | 2,041.9 | 6.36× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.7 | 229.5 | 6.36× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 229.5 | 6.36× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,623.0 | 2,137.5 | 6.37× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 25,500.0 | 4,000.0 | 6.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,038.2 | 790.1 | 6.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 209.1 | 6.38× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,223.2 | 33,878.6 | 6.38× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 11,791.7 | 1,847.4 | 6.38× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 3,964.3 | 621.0 | 6.38× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,828.4 | 33,640.0 | 6.39× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,333.9 | 208.8 | 6.39× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,333.9 | 208.8 | 6.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,040.8 | 788.5 | 6.39× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,333.2 | 208.5 | 6.39× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,384.2 | 33,996.8 | 6.39× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,206.3 | 33,480.1 | 6.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 208.2 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,542.1 | 709.1 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.4 | 208.2 | 6.41× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,591.9 | 40,826.8 | 6.41× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,334.1 | 208.2 | 6.41× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,779.4 | 745.5 | 6.41× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,052.5 | 40,718.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.2 | 207.9 | 6.41× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 262,246.8 | 40,887.8 | 6.41× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 262,179.3 | 40,797.4 | 6.43× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 352,750.0 | 54,847.1 | 6.43× faster |
| in-place true divide | 3 elements | 540.9 | 84.1 | 6.43× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,640.5 | 254.8 | 6.44× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,457.2 | 226.3 | 6.44× faster |
| cross | 1,024 × 3 | 14,646.3 | 2,273.4 | 6.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,478.9 | 229.5 | 6.45× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,887.2 | 33,475.9 | 6.45× faster |
| Output reuse: var | 512 × 3, float64 | 12,677.0 | 1,964.6 | 6.45× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 303,925.0 | 47,083.2 | 6.46× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,870.9 | 599.6 | 6.46× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,639.0 | 253.9 | 6.46× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,011.4 | 40,257.5 | 6.46× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,206.7 | 40,119.7 | 6.46× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,265.0 | 40,122.8 | 6.46× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,304.8 | 820.9 | 6.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,583.0 | 709.1 | 6.46× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,365.6 | 40,112.8 | 6.47× faster |
| Arguments: std correction | 512 × 3, float64 | 13,535.4 | 2,091.6 | 6.47× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 303,325.0 | 46,866.6 | 6.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,619.6 | 40,263.1 | 6.47× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 47,403.0 | 7,319.3 | 6.48× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 47,430.6 | 7,319.3 | 6.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 260,840.6 | 40,251.3 | 6.48× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,625.8 | 40,202.3 | 6.48× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 260,537.7 | 40,179.8 | 6.48× faster |
| amin | 1,024 elements | 903.3 | 139.0 | 6.50× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 328,677.4 | 50,556.1 | 6.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 499.9 | 6.50× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,746.7 | 33,177.3 | 6.50× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,764.5 | 425.0 | 6.50× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,498.0 | 2,075.0 | 6.51× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,168.1 | 33,227.7 | 6.51× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,867.6 | 594.2 | 6.51× faster |
| diagflat | 32 elements | 2,471.9 | 379.6 | 6.51× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 11,805.6 | 1,812.5 | 6.51× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 11,090.3 | 1,701.3 | 6.52× faster |
| argmax | 1,024 elements | 1,281.4 | 196.6 | 6.52× faster |
| integer operator.true divide | 3 elements, int64 | 537.6 | 82.4 | 6.52× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 328,731.9 | 50,323.7 | 6.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 3,618.5 | 553.9 | 6.53× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 6,324.9 | 967.8 | 6.54× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 303,600.0 | 46,433.2 | 6.54× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,535.2 | 693.4 | 6.54× faster |
| amax | 1,024 elements | 904.5 | 138.3 | 6.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 3,421.8 | 523.1 | 6.54× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,540.8 | 693.5 | 6.55× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,232.6 | 799.2 | 6.55× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,637.5 | 250.0 | 6.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 458.0 | 6.55× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,652.1 | 252.2 | 6.55× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 11,104.2 | 1,694.3 | 6.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.5 | 375.1 | 6.55× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 6,344.0 | 967.6 | 6.56× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,238.0 | 798.4 | 6.56× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,069.5 | 467.8 | 6.56× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,252.0 | 800.3 | 6.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,068.7 | 467.3 | 6.57× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,384.1 | 972.1 | 6.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,063.6 | 466.1 | 6.57× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 193,474.5 | 29,416.3 | 6.58× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,310.3 | 807.3 | 6.58× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,657.0 | 251.9 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.1 | 209.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.1 | 209.0 | 6.58× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.1 | 209.0 | 6.58× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,965.3 | 298.6 | 6.58× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,395.8 | 971.7 | 6.58× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 304,300.0 | 46,225.0 | 6.58× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,385.7 | 970.0 | 6.58× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 208.8 | 6.58× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.1 | 208.8 | 6.58× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.1 | 208.8 | 6.58× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.1 | 208.6 | 6.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 417.0 | 6.59× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.1 | 208.5 | 6.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,374.9 | 208.2 | 6.61× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 208.2 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.1 | 208.2 | 6.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,258.1 | 795.5 | 6.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,087.6 | 466.8 | 6.61× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 177,111.0 | 26,708.3 | 6.63× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,106.3 | 1,975.0 | 6.64× faster |
| unique: return index | 512 elements | 13,391.6 | 2,014.6 | 6.65× faster |
| Arguments: split axis | 512 × 3, float64 | 3,520.8 | 529.1 | 6.65× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,113.3 | 467.8 | 6.66× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,663.9 | 2,201.5 | 6.66× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.1 | 375.1 | 6.67× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,406.9 | 958.0 | 6.69× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,378.2 | 953.2 | 6.69× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,771.0 | 413.5 | 6.70× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,391.8 | 953.7 | 6.70× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 208.2 | 6.70× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.6 | 208.2 | 6.70× faster |
| ones like | 3 elements | 708.1 | 105.5 | 6.71× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,574.0 | 681.0 | 6.72× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,575.5 | 681.2 | 6.72× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.1 | 229.5 | 6.72× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,436.0 | 957.7 | 6.72× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,138.5 | 5,524.4 | 6.72× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,620.9 | 537.6 | 6.74× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 10,657.3 | 1,580.6 | 6.74× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 3,423.7 | 507.7 | 6.74× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,941.7 | 1,912.5 | 6.77× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,050.0 | 450.4 | 6.77× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,415.8 | 209.1 | 6.77× faster |
| Arguments: var correction | 512 × 3, float64 | 13,041.7 | 1,925.0 | 6.77× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.5 | 209.1 | 6.78× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.1 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 209.1 | 6.78× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 209.1 | 6.78× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 209.1 | 6.78× faster |
| clip | 3 elements | 1,125.7 | 165.9 | 6.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 208.8 | 6.78× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 208.8 | 6.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.8 | 6.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 208.8 | 6.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 208.8 | 6.78× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.6 | 6.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,833.5 | 417.0 | 6.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.5 | 6.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 208.2 | 6.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,416.1 | 208.2 | 6.80× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.1 | 208.2 | 6.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.4 | 208.2 | 6.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 208.2 | 6.81× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 208.2 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.2 | 6.81× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 208.2 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 208.2 | 6.81× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,562.5 | 229.5 | 6.81× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 207.9 | 6.81× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 207.9 | 6.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,200.2 | 322.6 | 6.82× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,734.6 | 400.9 | 6.82× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.5 | 249.9 | 6.84× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,582.3 | 523.6 | 6.84× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,380.1 | 347.8 | 6.84× faster |
| linspace: dtype=bool | 512 samples | 3,366.6 | 491.6 | 6.85× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,146.0 | 458.4 | 6.86× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,766.7 | 694.6 | 6.86× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,752.1 | 692.2 | 6.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 209.1 | 6.88× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,356.4 | 924.5 | 6.88× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,295.4 | 188.3 | 6.88× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 209.0 | 6.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 209.0 | 6.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,437.5 | 209.0 | 6.88× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,913.7 | 714.3 | 6.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,584.0 | 375.1 | 6.89× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 208.5 | 6.89× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,303.6 | 189.1 | 6.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,209.0 | 1,624.9 | 6.90× faster |
| mean: empty rows | 576 elements | 3,444.9 | 499.4 | 6.90× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 6,551.2 | 949.6 | 6.90× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,437.5 | 208.0 | 6.91× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,317.2 | 479.9 | 6.91× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 207.9 | 6.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,166.5 | 458.0 | 6.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,229.4 | 1,333.1 | 6.92× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,960.8 | 716.1 | 6.93× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 3,847.2 | 555.3 | 6.93× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,167.3 | 168.5 | 6.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,270.5 | 1,625.0 | 6.94× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 6,571.6 | 947.4 | 6.94× faster |
| matmul | 3 elements | 505.6 | 72.9 | 6.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,895.5 | 417.0 | 6.94× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,686.2 | 673.9 | 6.95× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,172.4 | 168.3 | 6.97× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,291.1 | 1,333.2 | 6.97× faster |
| Output reuse: stack | 512 × 3, float64 | 5,986.9 | 858.9 | 6.97× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,308.8 | 187.7 | 6.97× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 209.1 | 6.97× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.0 | 209.1 | 6.97× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 209.1 | 6.97× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 209.1 | 6.97× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.1 | 209.1 | 6.97× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,229.9 | 749.7 | 6.98× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.9 | 209.1 | 6.98× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,236.7 | 750.3 | 6.98× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.6 | 209.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 208.8 | 6.98× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.8 | 6.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.9 | 209.0 | 6.98× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,109.2 | 445.3 | 6.98× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,311.0 | 187.7 | 6.98× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,236.6 | 749.7 | 6.98× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,261.8 | 753.1 | 6.99× faster |
| Output reuse: clip | 8 × 3, float64 | 1,181.9 | 169.1 | 6.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 208.6 | 6.99× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,209.0 | 458.9 | 6.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.1 | 208.5 | 6.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.6 | 6.99× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,102.5 | 443.4 | 7.00× faster |
| Arguments: index range | 512 × 3, float64 | 17,145.8 | 2,450.0 | 7.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,457.9 | 1,207.9 | 7.00× faster |
| argmin | 3 elements | 609.1 | 87.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 208.2 | 7.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 208.2 | 7.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 208.2 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.2 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 208.2 | 7.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.2 | 7.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.1 | 208.2 | 7.01× faster |
| argmax | 3 elements | 608.6 | 86.9 | 7.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 11,777.7 | 1,680.5 | 7.01× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.9 | 208.2 | 7.01× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 6,538.8 | 932.0 | 7.02× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 4,113.9 | 586.2 | 7.02× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 207.9 | 7.02× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 3,976.2 | 566.1 | 7.02× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 6,559.9 | 932.0 | 7.04× faster |
| outer | 3 elements | 1,065.4 | 150.9 | 7.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,541.0 | 1,208.0 | 7.07× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,479.4 | 209.1 | 7.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.5 | 209.1 | 7.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.1 | 458.9 | 7.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.1 | 417.0 | 7.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.1 | 417.0 | 7.09× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.4 | 208.5 | 7.10× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.5 | 208.5 | 7.10× faster |
| linspace: dtype=int64 | 8 samples | 2,958.3 | 416.7 | 7.10× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,542.1 | 1,624.9 | 7.10× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,625.0 | 1,354.4 | 7.11× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,479.4 | 208.2 | 7.11× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 208.2 | 7.11× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 11,798.7 | 1,659.7 | 7.11× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,749.0 | 666.7 | 7.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,065.4 | 429.7 | 7.13× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,481.2 | 908.3 | 7.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,117.8 | 436.9 | 7.14× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,982.1 | 417.6 | 7.14× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,231.0 | 452.4 | 7.14× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 7,697.2 | 1,076.9 | 7.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,625.0 | 1,625.0 | 7.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,692.2 | 516.0 | 7.16× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,968,916.8 | 554,041.8 | 7.16× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,521.6 | 212.4 | 7.16× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,499.9 | 209.1 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 209.1 | 7.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.1 | 209.1 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,499.9 | 209.0 | 7.18× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 9,258.0 | 1,289.7 | 7.18× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 362,676.9 | 50,517.4 | 7.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,499.9 | 208.8 | 7.18× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.1 | 208.8 | 7.18× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.1 | 208.8 | 7.18× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,168.0 | 440.8 | 7.19× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,786.1 | 387.6 | 7.19× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,499.9 | 208.6 | 7.19× faster |
| operator.matmul | 3 elements | 500.5 | 69.6 | 7.19× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 208.2 | 7.21× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.1 | 208.2 | 7.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.1 | 208.2 | 7.21× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 362,967.6 | 50,305.0 | 7.22× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 9,039.7 | 1,252.0 | 7.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,625.0 | 1,333.0 | 7.22× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,768.3 | 244.6 | 7.23× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,139.9 | 433.9 | 7.24× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,730.5 | 377.1 | 7.24× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,764.2 | 243.3 | 7.25× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,042.8 | 143.7 | 7.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,105.1 | 427.9 | 7.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,187.5 | 1,540.9 | 7.26× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,314.1 | 181.0 | 7.26× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 9,125.0 | 1,253.9 | 7.28× faster |
| squared length | 3 elements | 372.9 | 51.2 | 7.28× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,383.3 | 739.6 | 7.28× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,087.8 | 286.8 | 7.28× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,178.4 | 161.8 | 7.28× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,293.7 | 1,687.5 | 7.29× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,030.5 | 141.4 | 7.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,812.4 | 1,207.9 | 7.30× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,612.5 | 220.8 | 7.30× faster |
| expand dims | 1,024 elements | 909.5 | 124.5 | 7.31× faster |
| broadcast to | 1,024 elements | 1,376.2 | 188.3 | 7.31× faster |
| outer | 1,024 elements | 8,460.0 | 1,154.8 | 7.33× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 9,172.6 | 1,252.0 | 7.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,832.8 | 250.1 | 7.33× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 916.9 | 125.0 | 7.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 250.1 | 7.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,875.0 | 1,208.9 | 7.34× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,538.5 | 481.9 | 7.34× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,243.7 | 441.7 | 7.34× faster |
| 3D vector squared length | pre-existing rows | 376.6 | 51.3 | 7.35× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,997,258.4 | 271,725.0 | 7.35× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,088.4 | 828.1 | 7.35× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,630.8 | 221.8 | 7.35× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,132.7 | 560.9 | 7.37× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.8 | 209.1 | 7.37× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 9,279.8 | 1,258.0 | 7.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 208.8 | 7.38× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 208.8 | 7.38× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 208.5 | 7.40× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,541.7 | 208.4 | 7.40× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 9,059.5 | 1,224.2 | 7.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,816.2 | 515.6 | 7.40× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,563.0 | 481.3 | 7.40× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,642.3 | 221.8 | 7.40× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 208.2 | 7.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,270.5 | 1,520.5 | 7.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 208.0 | 7.41× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,854.5 | 250.1 | 7.42× faster |
| 2D vector squared length | pre-existing rows | 373.9 | 50.4 | 7.42× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,414.2 | 190.6 | 7.42× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 803.0 | 108.1 | 7.43× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,659.3 | 223.3 | 7.43× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,190.8 | 160.2 | 7.43× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,129.4 | 554.5 | 7.45× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 439,043.1 | 58,921.4 | 7.45× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,168.3 | 156.7 | 7.45× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 9,154.8 | 1,228.2 | 7.45× faster |
| broadcast to | 3 elements | 1,399.8 | 187.7 | 7.46× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,168.8 | 156.6 | 7.46× faster |
| Array method: all | 3 elements | 646.4 | 86.6 | 7.47× faster |
| Arguments: split axis | 8 × 3, float64 | 3,565.9 | 477.1 | 7.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,541.5 | 1,542.0 | 7.48× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,536.5 | 338.5 | 7.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 250.1 | 7.50× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 9,198.4 | 1,226.2 | 7.50× faster |
| isneginf | 3 elements | 796.1 | 106.0 | 7.51× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 8,958.4 | 1,192.6 | 7.51× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,310.8 | 174.4 | 7.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,604.5 | 1,541.1 | 7.53× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,184.4 | 555.5 | 7.53× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,798.6 | 29,834.1 | 7.53× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 8,947.9 | 1,187.5 | 7.54× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 200,530.7 | 26,610.3 | 7.54× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,302.4 | 437.8 | 7.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 11,983.3 | 1,587.5 | 7.55× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,861.8 | 29,787.2 | 7.55× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,249.5 | 430.3 | 7.55× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,527.1 | 466.7 | 7.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 66,944.3 | 8,847.3 | 7.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.5 | 209.0 | 7.58× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 67,000.0 | 8,833.3 | 7.58× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,557.2 | 1,522.7 | 7.59× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,957.5 | 257.8 | 7.59× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 11,991.7 | 1,579.2 | 7.59× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 66,888.7 | 8,805.7 | 7.60× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 208.2 | 7.61× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 208.2 | 7.61× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,714.1 | 750.7 | 7.61× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 207.9 | 7.61× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,963.5 | 257.8 | 7.62× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,441.9 | 1,894.6 | 7.62× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,765.7 | 362.7 | 7.63× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 66,944.3 | 8,777.6 | 7.63× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,761.6 | 755.1 | 7.63× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,999.5 | 655.2 | 7.63× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,585.1 | 207.6 | 7.64× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 67,000.0 | 8,764.0 | 7.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 66,944.6 | 8,750.0 | 7.65× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 67,152.7 | 8,764.0 | 7.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.5 | 250.1 | 7.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,916.7 | 250.1 | 7.66× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 67,000.0 | 8,736.3 | 7.67× faster |
| Array protocol: contains | 1,024 int64 elements | 1,129.3 | 147.0 | 7.68× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 195,527.1 | 25,457.2 | 7.68× faster |
| Array method: mean | 3 elements | 1,225.6 | 159.5 | 7.69× faster |
| split | 1,024 elements | 3,915.7 | 509.0 | 7.69× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,691.9 | 349.8 | 7.70× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,699.6 | 350.4 | 7.70× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,053.5 | 525.4 | 7.71× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 229,967.7 | 29,807.5 | 7.72× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,711.1 | 480.2 | 7.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,642.7 | 470.9 | 7.74× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 229,597.3 | 29,669.2 | 7.74× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,717.1 | 350.8 | 7.74× faster |
| array split | 1,024 elements | 3,550.0 | 457.9 | 7.75× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 23,015.6 | 2,968.7 | 7.75× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 324,505.1 | 41,750.4 | 7.77× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,413.5 | 4,426.7 | 7.77× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,816.7 | 233.3 | 7.79× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 22,838.5 | 2,932.4 | 7.79× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 22,953.1 | 2,942.6 | 7.80× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 22,974.0 | 2,942.7 | 7.81× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 6,191.0 | 791.7 | 7.82× faster |
| all | 1,024 elements | 1,432.0 | 183.1 | 7.82× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 195,478.2 | 24,991.1 | 7.82× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,054.2 | 6,397.9 | 7.82× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 23,010.4 | 2,937.5 | 7.83× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,032.4 | 131.8 | 7.83× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,499.5 | 446.3 | 7.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 249.8 | 7.84× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 396,903.3 | 50,552.8 | 7.85× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,272.9 | 416.7 | 7.85× faster |
| Arguments: unique options | 512 elements | 20,358.4 | 2,591.7 | 7.86× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,632.1 | 207.5 | 7.87× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 22,828.1 | 2,901.0 | 7.87× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.1 | 213.3 | 7.88× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 66,604.0 | 8,456.7 | 7.88× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 197,509.7 | 25,073.5 | 7.88× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 22,880.2 | 2,901.0 | 7.89× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,501.6 | 443.8 | 7.89× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 294,284.5 | 37,289.2 | 7.89× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,710.0 | 469.9 | 7.90× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 397,322.8 | 50,319.6 | 7.90× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 32,474.9 | 4,108.8 | 7.90× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 22,942.7 | 2,901.1 | 7.91× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,045.5 | 132.2 | 7.91× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 294,804.9 | 37,201.1 | 7.92× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,265.4 | 664.2 | 7.93× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 199,893.4 | 25,201.8 | 7.93× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 6,201.3 | 781.2 | 7.94× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,524.8 | 192.1 | 7.94× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 200,994.4 | 25,318.0 | 7.94× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,617.7 | 203.4 | 7.95× faster |
| linspace | 1,024 elements | 2,940.3 | 369.7 | 7.95× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,278.5 | 663.1 | 7.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,777.8 | 473.5 | 7.98× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,269.0 | 659.6 | 7.99× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,626.0 | 203.3 | 8.00× faster |
| coplanar: integer points | 10,000 elements | 88,997.8 | 11,128.9 | 8.00× faster |
| Output reuse: radians | 512 × 3, float64 | 1,679.6 | 209.8 | 8.01× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,437.3 | 429.0 | 8.01× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,666.5 | 207.9 | 8.02× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,539.6 | 192.1 | 8.02× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 298,763.3 | 37,261.5 | 8.02× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,423,500.0 | 551,483.4 | 8.02× faster |
| sum | 16,384 values, packed bool | 4,734.2 | 590.0 | 8.02× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,289.0 | 657.9 | 8.04× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,303.2 | 162.1 | 8.04× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 3,237.9 | 402.7 | 8.04× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,652.4 | 205.4 | 8.04× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,107.4 | 137.4 | 8.06× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 3,246.5 | 402.7 | 8.06× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 299,083.3 | 37,042.9 | 8.07× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,722.0 | 708.1 | 8.08× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,690.0 | 703.1 | 8.09× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 6,162.8 | 761.4 | 8.09× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 202,050.1 | 24,936.7 | 8.10× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 6,170.5 | 761.4 | 8.10× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,112.1 | 137.2 | 8.11× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,555.3 | 438.2 | 8.11× faster |
| cumsum | 3 elements | 853.1 | 105.1 | 8.12× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,575.4 | 440.5 | 8.12× faster |
| isposinf | 1,024 elements | 1,460.2 | 179.7 | 8.13× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,738.4 | 337.0 | 8.13× faster |
| 3D vector squared distance | pre-existing rows | 609.5 | 75.0 | 8.13× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,949.5 | 485.7 | 8.13× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,202.5 | 18,702.8 | 8.14× faster |
| Array method: any | 1,024 elements | 1,131.7 | 139.0 | 8.14× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,571.4 | 438.5 | 8.15× faster |
| squared distance | 3 elements | 610.1 | 74.9 | 8.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.0 | 250.1 | 8.16× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,738.3 | 335.4 | 8.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,041.9 | 250.1 | 8.17× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,148.3 | 385.0 | 8.18× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,286.6 | 157.2 | 8.18× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,264.2 | 18,606.6 | 8.18× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,376.7 | 412.1 | 8.19× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,229,583.4 | 271,941.8 | 8.20× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,614.7 | 439.5 | 8.22× faster |
| stack | 3 elements | 1,206.1 | 146.6 | 8.23× faster |
| random.uniform | 3 elements | 1,119.0 | 135.8 | 8.24× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,060.4 | 250.0 | 8.24× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,513.2 | 304.8 | 8.24× faster |
| linspace: endpoint=False | 512 samples | 2,612.5 | 316.7 | 8.25× faster |
| expand dims | 3 elements | 912.0 | 109.6 | 8.32× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,115.3 | 494.3 | 8.33× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,466.5 | 416.2 | 8.33× faster |
| Arguments: interp period | 8 elements | 5,252.9 | 629.4 | 8.35× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,576.5 | 188.8 | 8.35× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,607.1 | 192.4 | 8.35× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,572.7 | 188.2 | 8.36× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,610.7 | 192.4 | 8.37× faster |
| 2D vector squared distance | pre-existing rows | 609.3 | 72.7 | 8.38× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 279,179.6 | 33,300.4 | 8.38× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 278,579.5 | 33,197.9 | 8.39× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,112.6 | 490.0 | 8.39× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,083.4 | 3,225.0 | 8.40× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,395.9 | 404.2 | 8.40× faster |
| prod | 3 elements | 853.5 | 101.6 | 8.40× faster |
| linspace: dtype=bool | 8 samples | 2,741.7 | 325.0 | 8.44× faster |
| logical and: int64 / float scalar | 576 elements | 1,014.4 | 120.2 | 8.44× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,358.4 | 3,241.7 | 8.44× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,683.6 | 199.1 | 8.46× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,220.8 | 262.5 | 8.46× faster |
| unique: axis=0, return counts | 512 × 2 | 123,789.6 | 14,616.6 | 8.47× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,063.7 | 479.7 | 8.47× faster |
| zeros like | 3 elements | 626.4 | 73.9 | 8.48× faster |
| mean | 1,024 elements | 1,596.9 | 188.2 | 8.48× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,125.0 | 3,195.8 | 8.49× faster |
| indices | 2 × 2 | 1,524.9 | 179.5 | 8.50× faster |
| linspace: retstep=True | 512 samples | 2,833.3 | 333.4 | 8.50× faster |
| diagflat | 3 elements | 2,185.5 | 257.1 | 8.50× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,169.5 | 490.2 | 8.51× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 283,295.3 | 33,295.2 | 8.51× faster |
| logical and: int64 / float scalar first | 576 elements | 1,020.6 | 119.9 | 8.51× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,216.6 | 2,950.0 | 8.55× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 283,268.8 | 33,129.8 | 8.55× faster |
| split | 3 elements | 3,418.7 | 399.6 | 8.56× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,934.0 | 4,432.7 | 8.56× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,462.5 | 170.8 | 8.56× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,475.0 | 2,975.0 | 8.56× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,720.7 | 433.3 | 8.59× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,031.2 | 3,491.6 | 8.60× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 10,601.3 | 1,232.1 | 8.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,790.9 | 208.2 | 8.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,792.1 | 208.2 | 8.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,179.8 | 485.2 | 8.61× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,412.5 | 3,175.0 | 8.63× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 73,275.2 | 8,463.5 | 8.66× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 8,937.5 | 1,031.3 | 8.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,879.6 | 447.3 | 8.67× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,643.8 | 2,954.1 | 8.68× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 7,125.0 | 818.7 | 8.70× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,033.4 | 2,987.5 | 8.71× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,581.3 | 2,360.4 | 8.72× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,608.3 | 3,504.1 | 8.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,131.0 | 472.5 | 8.74× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,397.5 | 159.5 | 8.76× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 8,947.9 | 1,020.8 | 8.77× faster |
| logical and: int64 / int scalar | 576 elements | 1,087.7 | 124.1 | 8.77× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 10,595.1 | 1,208.3 | 8.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.5 | 209.1 | 8.77× faster |
| logical and: int64 / int scalar first | 576 elements | 1,088.5 | 123.9 | 8.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,437.5 | 959.0 | 8.80× faster |
| argmin | 1,024 elements | 1,280.5 | 145.4 | 8.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 207.9 | 8.82× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,105.1 | 238.6 | 8.82× faster |
| Output reuse: any | 8 × 3, float64 | 1,114.5 | 126.3 | 8.83× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,024.7 | 229.3 | 8.83× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 172,874.2 | 19,560.8 | 8.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.5 | 249.8 | 8.84× faster |
| Output reuse: all | 8 × 3, float64 | 1,119.7 | 126.5 | 8.85× faster |
| array split | 3 elements | 3,076.6 | 347.2 | 8.86× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 172,568.1 | 19,407.8 | 8.89× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,920.5 | 215.9 | 8.89× faster |
| Output reuse: prod | 8 × 3, float64 | 1,075.9 | 120.9 | 8.90× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 172,904.4 | 19,421.0 | 8.90× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 1,918.1 | 215.2 | 8.91× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,672.9 | 636.5 | 8.91× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,889.6 | 436.0 | 8.92× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,568.3 | 399.5 | 8.93× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 173,268.6 | 19,392.0 | 8.94× faster |
| determinant | 3 × 3 | 1,451.6 | 162.3 | 8.94× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,687.3 | 635.8 | 8.94× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,682.1 | 634.0 | 8.96× faster |
| linalg.det | 3 × 3 | 1,455.8 | 162.1 | 8.98× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 208.6 | 8.99× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 6,180.6 | 687.5 | 8.99× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 6,194.4 | 687.5 | 9.01× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,333.3 | 258.3 | 9.03× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,688.1 | 629.6 | 9.03× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,061.7 | 449.5 | 9.04× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,270.5 | 583.0 | 9.04× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,126.5 | 456.4 | 9.04× faster |
| unique: axis=0, return index | 512 × 2 | 131,616.6 | 14,554.2 | 9.04× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 169,168.5 | 18,697.9 | 9.05× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,167.5 | 238.6 | 9.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,417.0 | 375.1 | 9.11× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,026.3 | 550.2 | 9.14× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,042.2 | 332.9 | 9.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,185.4 | 238.6 | 9.16× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,292.0 | 250.1 | 9.17× faster |
| cumprod | 3 elements | 786.4 | 85.8 | 9.17× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,587.3 | 172.9 | 9.18× faster |
| Output reuse: sum | 8 × 3, float64 | 1,117.4 | 121.6 | 9.19× faster |
| amin | 3 elements | 801.1 | 86.9 | 9.22× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,233.3 | 133.4 | 9.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,479.0 | 916.9 | 9.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,875.0 | 958.1 | 9.26× faster |
| linspace: dtype=float64 | 512 samples | 2,975.0 | 320.8 | 9.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,104.3 | 332.9 | 9.32× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,139.6 | 229.1 | 9.34× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 139,014.6 | 14,887.5 | 9.34× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,012.2 | 428.8 | 9.36× faster |
| distance | 3 elements | 940.8 | 100.4 | 9.37× faster |
| 3D vector distance | pre-existing rows | 942.7 | 100.5 | 9.38× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 183,055.0 | 19,494.6 | 9.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,958.1 | 208.5 | 9.39× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,928.7 | 311.8 | 9.39× faster |
| amax | 3 elements | 801.6 | 85.1 | 9.42× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,002.1 | 3,500.0 | 9.43× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,487.5 | 262.5 | 9.48× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 3,998.3 | 421.9 | 9.48× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,025.6 | 108.1 | 9.49× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,145.4 | 542.0 | 9.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,375.1 | 250.1 | 9.50× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 196,335.3 | 20,616.1 | 9.52× faster |
| roll | 1,024 elements | 3,500.6 | 366.8 | 9.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 375.1 | 9.55× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 195,265.8 | 20,405.2 | 9.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,792.0 | 917.1 | 9.59× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,114.7 | 220.4 | 9.59× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 208.2 | 9.61× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,357.2 | 557.5 | 9.61× faster |
| 2D vector distance | pre-existing rows | 933.1 | 97.0 | 9.62× faster |
| interp.periodic | 3 elements | 5,312.6 | 551.4 | 9.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,208.5 | 332.9 | 9.64× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,396.9 | 557.9 | 9.67× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,409.7 | 557.7 | 9.70× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,418.5 | 558.2 | 9.71× faster |
| linspace: endpoint=False | 8 samples | 2,197.9 | 225.0 | 9.77× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 224,257.8 | 22,899.7 | 9.79× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 224,650.5 | 22,921.4 | 9.80× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,739.9 | 177.5 | 9.80× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 458.9 | 9.81× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,713.7 | 174.2 | 9.84× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.1 | 270.4 | 9.86× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,747.4 | 177.1 | 9.87× faster |
| sum | 3 elements | 829.5 | 83.9 | 9.89× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,917.4 | 294.9 | 9.89× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,960.9 | 500.8 | 9.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,208.6 | 1,125.0 | 9.96× faster |
| linspace: retstep=True | 8 samples | 2,408.4 | 241.7 | 9.96× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.0 | 458.9 | 9.99× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 292.1 | 9.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,917.1 | 292.0 | 9.99× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 59,309.3 | 5,925.3 | 10.01× faster |
| isposinf | 3 elements | 1,024.0 | 102.1 | 10.03× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 27,166.7 | 2,708.3 | 10.03× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,729.5 | 270.4 | 10.09× faster |
| Arguments: unique equal nan | 8 elements | 4,229.3 | 416.2 | 10.16× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,541.1 | 250.1 | 10.16× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 7,378.5 | 725.2 | 10.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,542.0 | 249.8 | 10.18× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,108.3 | 698.3 | 10.18× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,922.1 | 1,462.9 | 10.20× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 27,236.1 | 2,666.6 | 10.21× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 7,435.8 | 727.3 | 10.22× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,562.4 | 542.0 | 10.26× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,145.5 | 209.0 | 10.27× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,666.5 | 162.1 | 10.28× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,677.8 | 453.3 | 10.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,625.0 | 1,125.0 | 10.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,584.0 | 250.1 | 10.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.5 | 249.9 | 10.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,208.0 | 1,084.1 | 10.34× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.1 | 229.6 | 10.35× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,167.0 | 209.1 | 10.36× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,100.2 | 588.4 | 10.37× faster |
| Output reuse: logical and | 8 × 3, float64 | 889.4 | 85.7 | 10.37× faster |
| Output reuse: amax | 8 × 3, float64 | 1,175.0 | 113.0 | 10.40× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 4,777.2 | 459.4 | 10.40× faster |
| Output reuse: amin | 8 × 3, float64 | 1,182.6 | 113.3 | 10.43× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,866.4 | 561.7 | 10.44× faster |
| Output reuse: logical xor | 8 × 3, float64 | 889.4 | 84.9 | 10.48× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,062.4 | 292.0 | 10.49× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,624.9 | 250.1 | 10.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,624.9 | 250.1 | 10.50× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 6,924.2 | 659.1 | 10.51× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,189.5 | 493.2 | 10.52× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 312.5 | 10.54× faster |
| Output reuse: logical or | 8 × 3, float64 | 889.8 | 84.4 | 10.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,645.5 | 250.1 | 10.58× faster |
| nanmin | 1,024 elements, finite/NaN | 1,698.1 | 160.3 | 10.59× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,262.9 | 494.6 | 10.64× faster |
| nanmax | 1,024 elements, finite/NaN | 1,707.4 | 160.3 | 10.65× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 7,674.8 | 719.0 | 10.67× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 190,505.7 | 17,836.8 | 10.68× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,435.2 | 508.9 | 10.68× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,404.1 | 225.0 | 10.68× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,944.6 | 556.1 | 10.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,583.4 | 1,083.1 | 10.69× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 190,169.5 | 17,776.5 | 10.70× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 100,350.1 | 9,380.4 | 10.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,125.1 | 292.1 | 10.70× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 7,662.7 | 716.0 | 10.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.1 | 292.0 | 10.70× faster |
| argwhere | 3 elements | 1,260.2 | 117.5 | 10.73× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,318.6 | 588.9 | 10.73× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,147.9 | 200.0 | 10.74× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,834.0 | 542.0 | 10.76× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 79,819.7 | 7,347.4 | 10.86× faster |
| Output reuse: isneginf | 8 × 3, float64 | 749.3 | 68.5 | 10.93× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,470.4 | 134.1 | 10.97× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,521.0 | 229.5 | 10.99× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,432.0 | 494.3 | 10.99× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 250.1 | 11.00× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 79,805.7 | 7,236.3 | 11.03× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,578.6 | 233.2 | 11.06× faster |
| tile | 3 elements | 1,617.8 | 146.1 | 11.07× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 6,886.3 | 621.2 | 11.09× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,182.3 | 828.1 | 11.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,249.9 | 292.0 | 11.13× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,094.6 | 188.1 | 11.13× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,791.9 | 250.1 | 11.16× faster |
| linspace: dtype=float64 | 8 samples | 2,566.6 | 229.2 | 11.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.5 | 375.1 | 11.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.5 | 207.9 | 11.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,354.5 | 209.1 | 11.26× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,605.5 | 142.5 | 11.27× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,237.5 | 641.7 | 11.28× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,088.1 | 539.6 | 11.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.1 | 209.0 | 11.37× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 208.8 | 11.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,333.7 | 292.0 | 11.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.1 | 207.9 | 11.42× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,537.8 | 921.0 | 11.44× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,854.6 | 510.7 | 11.46× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 250.1 | 11.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 250.1 | 11.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 250.1 | 11.50× faster |
| Arguments: size axis | 512 × 3, float64 | 1,258.3 | 108.4 | 11.61× faster |
| linalg.norm | 3 elements | 671.2 | 57.7 | 11.62× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 244,715.2 | 21,024.3 | 11.64× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 245,604.6 | 21,090.4 | 11.65× faster |
| 2D vector length (norm) | pre-existing rows | 660.6 | 56.7 | 11.65× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,292.4 | 540.0 | 11.65× faster |
| 3D vector length (norm) | pre-existing rows | 672.2 | 57.7 | 11.66× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,919.4 | 507.0 | 11.68× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,416.1 | 292.0 | 11.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 207.9 | 11.72× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,166.6 | 776.0 | 11.81× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 8,990.1 | 759.9 | 11.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,985.4 | 1,266.6 | 11.83× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 245,318.8 | 20,727.1 | 11.84× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,768.8 | 233.4 | 11.86× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,221.7 | 12,824.8 | 11.87× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 247,569.2 | 20,792.3 | 11.91× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,047.5 | 12,735.3 | 11.94× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 8,980.1 | 748.0 | 12.00× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 249,102.4 | 20,713.6 | 12.03× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,334.7 | 12,646.9 | 12.05× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,171.7 | 12,625.5 | 12.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,520.5 | 292.0 | 12.06× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,067.8 | 12,609.9 | 12.06× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 250,486.7 | 20,770.3 | 12.06× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 151,890.7 | 12,578.0 | 12.08× faster |
| any | 3 elements | 1,104.4 | 91.4 | 12.09× faster |
| var | 1,024 elements | 5,264.7 | 435.4 | 12.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,521.1 | 208.5 | 12.09× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 2,947.9 | 243.8 | 12.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,540.9 | 208.8 | 12.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,041.5 | 249.8 | 12.17× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,990.8 | 163.4 | 12.18× faster |
| Arguments: size axis | 8 × 3, float64 | 1,257.8 | 103.1 | 12.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,541.6 | 208.2 | 12.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,542.0 | 208.2 | 12.21× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,184.6 | 96.8 | 12.24× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,562.5 | 209.1 | 12.26× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,562.5 | 209.0 | 12.26× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,562.4 | 208.5 | 12.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,562.4 | 208.0 | 12.32× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.5 | 209.1 | 12.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,584.0 | 208.8 | 12.37× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,425.0 | 195.8 | 12.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,583.0 | 208.5 | 12.39× faster |
| Arguments: unique options | 8 elements | 7,416.8 | 595.7 | 12.45× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,579.1 | 608.3 | 12.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 334.0 | 12.48× faster |
| roll | 3 elements | 3,267.0 | 259.1 | 12.61× faster |
| std | 1,024 elements | 5,520.8 | 437.2 | 12.63× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,083.6 | 85.7 | 12.64× faster |
| unique: return counts | 8 elements | 4,329.1 | 341.7 | 12.67× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,084.8 | 85.5 | 12.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,353.9 | 416.1 | 12.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,229.5 | 250.1 | 12.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 250.1 | 13.16× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 362,416.6 | 27,433.4 | 13.21× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,372.4 | 859.1 | 13.24× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 364,116.8 | 27,500.0 | 13.24× faster |
| linspace | 3 elements | 2,264.3 | 169.8 | 13.34× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 40,194.3 | 3,013.7 | 13.34× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 40,097.4 | 3,000.0 | 13.37× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 367,425.0 | 27,450.0 | 13.39× faster |
| random.randint | 3 elements | 2,220.4 | 165.7 | 13.40× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,439.2 | 777.9 | 13.42× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 135,491.6 | 9,975.0 | 13.58× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 374,483.4 | 27,450.0 | 13.64× faster |
| mean | 3 elements | 1,384.8 | 101.2 | 13.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,729.0 | 416.1 | 13.77× faster |
| nansum | 1,024 elements, finite/NaN | 4,157.4 | 301.2 | 13.80× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,279.2 | 237.5 | 13.81× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 323,656.5 | 23,217.0 | 13.94× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 293,982.0 | 21,060.6 | 13.96× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 297,407.9 | 21,277.7 | 13.98× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 323,921.7 | 23,172.4 | 13.98× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 293,119.1 | 20,958.1 | 13.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,499.9 | 250.1 | 14.00× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 296,584.7 | 21,147.3 | 14.02× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 404,733.4 | 28,800.0 | 14.05× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,252.6 | 11,594.4 | 14.08× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,585.4 | 11,591.2 | 14.11× faster |
| Output reuse: isposinf | 8 × 3, float64 | 969.5 | 68.5 | 14.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,625.2 | 395.6 | 14.22× faster |
| all | 3 elements | 1,042.6 | 72.2 | 14.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,042.0 | 417.0 | 14.49× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,042.0 | 416.1 | 14.52× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 308,571.5 | 21,239.2 | 14.53× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,041.9 | 209.1 | 14.55× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 307,937.5 | 21,114.3 | 14.58× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 338,575.0 | 23,186.6 | 14.60× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 338,879.3 | 23,123.3 | 14.66× faster |
| normalize | 3 elements | 1,064.5 | 72.6 | 14.66× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,345.8 | 3,491.7 | 14.71× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 313,051.0 | 21,050.6 | 14.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,583.5 | 375.1 | 14.89× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 313,602.5 | 20,986.2 | 14.94× faster |
| 3D vector normalization | pre-existing rows | 1,089.1 | 72.4 | 15.04× faster |
| nanmin | 3 elements, finite/NaN | 1,578.8 | 104.7 | 15.08× faster |
| 2D vector normalization | pre-existing rows | 1,080.5 | 71.4 | 15.14× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 310,029.3 | 20,408.1 | 15.19× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 311,317.3 | 20,474.4 | 15.21× faster |
| nanmax | 3 elements, finite/NaN | 1,593.5 | 104.7 | 15.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,375.1 | 416.1 | 15.32× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 19,766.8 | 1,283.4 | 15.40× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,711.1 | 172.9 | 15.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,270.6 | 334.1 | 15.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,979.6 | 374.9 | 15.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,354.4 | 334.1 | 16.03× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,021.0 | 375.1 | 16.05× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,465.4 | 91.3 | 16.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,353.9 | 332.9 | 16.08× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 337,991.5 | 20,914.2 | 16.16× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 56,225.0 | 3,475.0 | 16.18× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 339,749.9 | 20,985.1 | 16.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,082.9 | 374.9 | 16.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,083.0 | 374.9 | 16.23× faster |
| linspace: subnormal scalar endpoints | 8 samples | 2,858.3 | 175.0 | 16.33× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,710.0 | 165.6 | 16.36× faster |
| any | 1,024 elements | 1,502.7 | 90.9 | 16.53× faster |
| sum | 128 values, packed bool | 1,276.7 | 76.3 | 16.74× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,064.0 | 300.8 | 16.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,334.2 | 375.1 | 16.89× faster |
| Arguments: var correction | 8 × 3, float64 | 4,958.5 | 292.7 | 16.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,374.9 | 374.9 | 17.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,687.6 | 334.0 | 17.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,708.0 | 334.1 | 17.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,708.5 | 333.9 | 17.10× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,176.0 | 243.6 | 17.14× faster |
| Output reuse: var | 8 × 3, float64 | 4,967.8 | 289.4 | 17.17× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 367,587.8 | 20,904.9 | 17.58× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 369,015.8 | 20,979.5 | 17.59× faster |
| Output reuse: mean | 8 × 3, float64 | 2,024.0 | 114.2 | 17.73× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,906.4 | 274.4 | 17.88× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 22,760.4 | 1,270.8 | 17.91× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,389.3 | 300.8 | 17.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,625.0 | 312.6 | 18.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,752.1 | 375.0 | 18.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 332.9 | 18.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 332.9 | 18.02× faster |
| Output reuse: std | 8 × 3, float64 | 5,267.4 | 291.4 | 18.08× faster |
| Arguments: std correction | 8 × 3, float64 | 5,291.6 | 292.4 | 18.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,291.1 | 292.0 | 18.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,292.0 | 292.0 | 18.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,042.2 | 332.9 | 18.15× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 22,791.6 | 1,250.0 | 18.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,083.0 | 333.5 | 18.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,083.2 | 333.5 | 18.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,084.1 | 333.2 | 18.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,333.6 | 292.0 | 18.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,416.5 | 292.0 | 18.55× faster |
| Array protocol: contains | 3 int64 elements | 943.2 | 50.4 | 18.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,270.9 | 333.1 | 18.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,541.1 | 292.1 | 18.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,542.0 | 292.0 | 18.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,374.9 | 332.9 | 19.15× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,256.7 | 274.0 | 19.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,416.5 | 333.9 | 19.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,625.0 | 292.0 | 19.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,021.0 | 312.5 | 19.27× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 27,944.4 | 1,450.0 | 19.27× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,645.4 | 292.0 | 19.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,645.6 | 292.0 | 19.34× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,666.9 | 292.0 | 19.41× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,729.5 | 292.2 | 19.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,750.0 | 292.0 | 19.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,791.0 | 292.0 | 19.83× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,197.9 | 658.3 | 20.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,333.9 | 312.6 | 20.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,979.4 | 292.0 | 20.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,020.5 | 292.0 | 20.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,021.0 | 292.0 | 20.62× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,502.9 | 121.3 | 20.64× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 27,583.2 | 1,283.4 | 21.49× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,334.0 | 292.0 | 21.69× faster |
| nansum | 3 elements, finite/NaN | 2,157.7 | 97.9 | 22.04× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 66,944.4 | 2,986.3 | 22.42× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 66,916.7 | 2,958.3 | 22.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,262.7 | 92.9 | 24.35× faster |
| unique | 3 elements | 3,666.2 | 143.1 | 25.62× faster |
| random.seed | seed value | 1,518.1 | 58.5 | 25.93× faster |
| coplanar: integer points | 576 elements | 18,291.4 | 679.4 | 26.92× faster |
| Arguments: allclose atol | 8 × 3, float64 | 8,324.1 | 302.3 | 27.54× faster |
| unique: axis=0, return counts | 8 × 2 | 14,362.5 | 518.7 | 27.69× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 8,340.7 | 300.5 | 27.75× faster |
| unique: axis=0, return index | 8 × 2 | 12,873.0 | 454.2 | 28.34× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 9,310.9 | 327.1 | 28.47× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,199.3 | 147.5 | 28.47× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,662.5 | 612.5 | 28.84× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,381.1 | 516.1 | 29.80× faster |
| allclose | 3 elements | 8,417.1 | 263.3 | 31.96× faster |
| var | 3 elements | 4,485.7 | 140.0 | 32.04× faster |
| Arguments: isclose atol | 8 × 3, float64 | 7,508.2 | 222.9 | 33.68× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 7,490.5 | 221.9 | 33.76× faster |
| std | 3 elements | 4,773.4 | 140.6 | 33.94× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 8,392.0 | 245.9 | 34.12× faster |
| isclose | 3 elements | 7,487.9 | 197.4 | 37.93× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 61,951.0 | 1,299.0 | 47.69× faster |
| Array protocol: repr | 3 int64 elements | 9,804.3 | 79.4 | 123.52× faster |
| 3D vector cross product | pre-existing rows | 9,306.9 | 70.9 | 131.33× faster |
| cross | 3 elements | 9,416.1 | 70.9 | 132.79× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 25,246.5 | 138.6 | 182.09× faster |
| coplanar | 4 points | 11,808.4 | 64.3 | 183.73× faster |
| coplanar | 1,024 points | 711,534.6 | 1,090.2 | 652.66× faster |
| get vector math | Python setting | — | 40.8 | — |
| set vector math | Python setting | — | 36.2 | — |
| vector math | Python setting | — | 755.1 | — |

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
